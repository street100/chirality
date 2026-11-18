# The bounds census (diagnostics/L6, E314): every str-sub and bslice call in lib/ and prog/, the
# roots that reach it, and a classification by what proves its three bounds
# (start: 0 <= i, order: i <= j, end: j <= len s).
#
#   python3 -I tools/bounds-census/census.py <tree> [--tsv out.tsv] [--verdicts v.tsv]
#
# <tree> holds lib/ and prog/ (a `git archive` of the tree under audit). The
# table's first line names the git tree ids of the lib/ and prog/ it read,
# computed from the files. Sites the tool leaves unproven are joined to
# verdicts.tsv, keyed on file, enclosing def, site text and ordinal among equal
# texts in that def. Exit 0: every site classed, every verdict used. Exit 1: a
# site with no verdict (UNREAD) or a verdict no site used. Exit 2: the
# invariant fixpoint did not settle within ROUND_BOUND rounds.
# Every set is walked in sorted order, so the output does not depend on
# PYTHONHASHSEED. E314, docs/elements/specs/E314-guard-audit-SPEC.md.
#
# C1  proven from structure alone: literals, lengths, let bindings, the
#     ranges of band/min/max/bget, known lengths (pack-u32, string literals).
# C2  proven once the site's path guards (case/cond arms), disequalities, and
#     inferred caller invariants and callee postconditions are admitted.
#     `and`, `or` and `if` are strict prelude functions, so an argument of one
#     is NOT guarded by its sibling (probe: probe/strict-and.prog, exit 139).
# R   not proven by this tool: read by hand, then C1, C2 or C3 in verdicts.tsv.
#
# Soundness posture: a proof here is over the rationals with integer
# tightening; invariants are a Houdini greatest fixpoint over every call site
# the tree holds, and a def used as a value anywhere gets none.
import sys, os, re, itertools, time
from fractions import Fraction
from collections import Counter
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from sexp import strip_and_parse, show, head

EXTS = ('.chiral', '.prog', '.manifest', '.port')
SITE_HEADS = ('str-sub', 'bslice')
INT_RE = re.compile(r'^-?\d+$')
DEPTH = 2            # levels of callers given invariants (design :96)
ROUND_BOUND = 200    # a fixpoint that has not settled by here is refused, exit 2

class Lin:
    __slots__ = ('c', 'k')
    def __init__(self, c=None, k=0):
        self.c = {v: Fraction(x) for v, x in (c or {}).items() if x != 0}
        self.k = Fraction(k)
    def __add__(self, o):
        c = dict(self.c)
        for v, x in o.c.items(): c[v] = c.get(v, 0) + x
        return Lin(c, self.k + o.k)
    def scale(self, s): return Lin({v: x * s for v, x in self.c.items()}, self.k * s)
    def __sub__(self, o): return self + o.scale(-1)
    def key(self): return (tuple(sorted(self.c.items())), self.k)
    def vars(self): return set(self.c)
    def __repr__(self):
        return '[' + ' + '.join(f'{x}*{v}' for v, x in sorted(self.c.items())) + f' + {self.k}]'

def const(k): return Lin({}, k)
def var(v): return Lin({v: 1}, 0)

def str_lit_len(s):
    n, i = 0, 0
    b = s.encode('utf-8')
    if '\\' not in s: return len(b)
    while i < len(s):
        i += 2 if (s[i] == '\\' and i + 1 < len(s)) else 1
        n += 1
    return n

OPAQUE = {}   # symbol -> (expr, env)
UID = [0]
GLOBALS = {}  # file -> {name: expr} for top-level constants (literals)

def fresh(name):
    UID[0] += 1
    return ('SYM', f'v:{name}#{UID[0]}')

class Ctx:
    __slots__ = ('env', 'facts', 'diseq', 'params', 'defname', 'under_strict', 'nested_lam', 'file')
    def __init__(self, env, params, defname, file):
        self.env = env; self.facts = []; self.diseq = []
        self.params = tuple(params); self.defname = defname
        self.under_strict = False; self.nested_lam = False; self.file = file
    def child(self):
        c = Ctx.__new__(Ctx)
        c.env = self.env; c.facts = self.facts; c.diseq = self.diseq
        c.params = self.params; c.defname = self.defname
        c.under_strict = self.under_strict; c.nested_lam = self.nested_lam; c.file = self.file
        return c

def lookup(name, env, file):
    if name in env:
        b = env[name]
        if b is None: return ('PARAM', 'v:' + name)
        if b[0] == 'SYM': return ('PARAM', b[1])
        return ('BOUND', b)
    g = GLOBALS.get(file, {})
    if name in g: return ('BOUND', (g[name], {}))
    return ('FREE', 'v:' + name)

def opaque(e, env, file):
    s = 'opaque:' + canon(e, env, file)
    OPAQUE.setdefault(s, (e, env, file))
    return var(s)

def lin_of(e, env, file, depth=0):
    if depth > 40: return opaque(e, env, file)
    if e[0] == 'atom':
        a = e[1]
        if INT_RE.match(a): return const(int(a))
        kind, v = lookup(a, env, file)
        if kind == 'BOUND': return lin_of(v[0], v[1], file, depth + 1)
        return var(v)
    if e[0] == 'str': return opaque(e, env, file)
    h = head(e); k = e[1]
    if h == '+' and len(k) == 3: return lin_of(k[1], env, file, depth+1) + lin_of(k[2], env, file, depth+1)
    if h == '-' and len(k) == 3: return lin_of(k[1], env, file, depth+1) - lin_of(k[2], env, file, depth+1)
    if h == '*' and len(k) == 3:
        a, b = lin_of(k[1], env, file, depth+1), lin_of(k[2], env, file, depth+1)
        if not a.c: return b.scale(a.k)
        if not b.c: return a.scale(b.k)
    if h == 'the' and len(k) == 3: return lin_of(k[2], env, file, depth+1)
    if h in ('str-len', 'blen') and len(k) == 2: return len_of(k[1], env, file, depth+1)
    return opaque(e, env, file)

def canon(e, env, file, depth=0):
    if depth > 20: return show(e, 200)
    if e[0] == 'atom':
        kind, v = lookup(e[1], env, file)
        if kind == 'BOUND': return canon(v[0], v[1], file, depth + 1)
        return v[2:] if kind != 'FREE' else e[1]
    if e[0] == 'str': return show(e, 200)
    return '(' + ' '.join(canon(x, env, file, depth + 1) for x in e[1]) + ')'

def len_of(x, env, file, depth=0):
    if depth > 40: return var('len:' + show(x, 80))
    if x[0] == 'str': return const(str_lit_len(x[1]))
    if x[0] == 'atom':
        kind, v = lookup(x[1], env, file)
        if kind == 'BOUND': return len_of(v[0], v[1], file, depth + 1)
        return var('len:' + v[2:])
    h = head(x); k = x[1]
    if h in ('str->bytes', 'bytes->str') and len(k) == 2: return len_of(k[1], env, file, depth+1)
    if h in ('str-cat', 'bcat') and len(k) == 3: return len_of(k[1], env, file, depth+1) + len_of(k[2], env, file, depth+1)
    if h == 'the' and len(k) == 3: return len_of(k[2], env, file, depth+1)
    if h == 'pack-u32': return const(4)
    if h == 'pack-u16': return const(2)
    if h in SITE_HEADS and len(k) == 4:
        return lin_of(k[3], env, file, depth+1) - lin_of(k[2], env, file, depth+1)
    return var('len:' + canon(x, env, file))

# ------------------------------------------------------------------ prover
def fm_infeasible(cons):
    seen = set(); work = []
    for c in cons:
        kk = c.key()
        if kk not in seen: seen.add(kk); work.append(c)
    cons = work
    for _ in range(40):
        for c in cons:
            if not c.c and c.k < 0: return True
        vs = set()
        for c in cons: vs |= c.vars()
        if not vs: return False
        best, bp = None, None
        for v in sorted(vs):
            pos = sum(1 for c in cons if c.c.get(v, 0) > 0)
            neg = sum(1 for c in cons if c.c.get(v, 0) < 0)
            cost = pos * neg - pos - neg
            if best is None or cost < bp: best, bp = v, cost
        v = best
        P = [c for c in cons if c.c.get(v, 0) > 0]
        N = [c for c in cons if c.c.get(v, 0) < 0]
        new = [c for c in cons if c.c.get(v, 0) == 0]
        for p in P:
            for n in N:
                a, b = p.c[v], -n.c[v]
                r = p.scale(b) + n.scale(a)
                r.c.pop(v, None)
                # integer tightening on a single-variable or constant row is
                # unsound to skip; keep rationals, it only weakens proofs
                new.append(r)
        seen = set(); cons = []
        for c in new:
            kk = c.key()
            if kk not in seen: seen.add(kk); cons.append(c)
        if len(cons) > 3000: return False
    return False

BUILTIN_POST = {}

def post_facts(sym, posts):
    """Facts about an opaque call term."""
    e, env, file = OPAQUE[sym]
    R = var(sym)
    h = head(e)
    if h is None: return [], []
    k = e[1]
    L = lambda x: lin_of(x, env, file)
    out, cond = [], []
    if h == 'band' and len(k) == 3:
        for a, b in ((k[1], k[2]), (k[2], k[1])):
            if a[0] == 'atom' and INT_RE.match(a[1]) and int(a[1]) >= 0:
                out += [R, const(int(a[1])) - R]
    if h == 'bget': out += [R, const(255) - R]
    if h == 'min' and len(k) == 3:
        out += [L(k[1]) - R, L(k[2]) - R]
        cond.append(('DISJ', [R - L(k[1]), R - L(k[2])]))
    if h == 'max' and len(k) == 3:
        out += [R - L(k[1]), R - L(k[2])]
        cond.append(('DISJ', [L(k[1]) - R, L(k[2]) - R]))
    if h == '%' and len(k) == 3 and k[2][0] == 'atom' and INT_RE.match(k[2][1]) and int(k[2][1]) > 0:
        out += [const(int(k[2][1]) - 1) - R]
    if h == '/' and len(k) == 3 and k[2][0] == 'atom' and INT_RE.match(k[2][1]) and int(k[2][1]) > 0:
        pass
    if h in ('str-find', 'str-find-from') and len(k) >= 3:
        out.append(R + const(1))
        concl = [len_of(k[1], env, file) - len_of(k[2], env, file) - R]
        if h == 'str-find-from' and len(k) == 4: concl.append(R - L(k[3]))
        cond.append((R, concl))
    if h in posts:
        for d, atoms in posts[h]:
            if file in d[2]:   # the def is visible from this file
                ps = d[1]
                if len(ps) != len(k) - 1: continue
                for a in atoms:
                    g = subst(a, ps, k[1:], env, file, R)
                    if g is not None: out.append(g)
                break
    return out, cond

def subst(l, ps, args, env, file, R=None):
    r = const(l.k)
    m = dict(zip(ps, args))
    for v, x in l.c.items():
        if v == 'R' and R is not None: r = r + R.scale(x)
        elif v.startswith('v:') and v[2:] in m: r = r + lin_of(m[v[2:]], env, file).scale(x)
        elif v.startswith('len:') and v[4:] in m: r = r + len_of(m[v[4:]], env, file).scale(x)
        else: return None
    return r

MEMO = {}
class Posts(dict):
    """A postcondition index carrying a content key, so the memo never reads
    an answer computed under another round's postconditions."""
    ckey = ()
def posts_key(posts):
    if not posts: return ()
    return posts.ckey
def implied(goal, facts, diseq=(), posts=None, split=2):
    key = (goal.key(), frozenset(f.key() for f in facts), tuple(d.key() for d in diseq), posts_key(posts))
    r = MEMO.get(key)
    if r is None:
        r = MEMO[key] = _implied(goal, facts, diseq, posts, split)
    return r

def _implied(goal, facts, diseq=(), posts=None, split=2):
    base = list(facts)
    conds = []
    # close over opaque symbols' post facts
    done = set(); frontier = set(goal.vars())
    for f in facts: frontier |= f.vars()
    for d in diseq: frontier |= d.vars()
    while frontier:
        v = min(frontier); frontier.discard(v)
        if v in done: continue
        done.add(v)
        if v.startswith('len:'): base.append(var(v))
        if v.startswith('opaque:') and v in OPAQUE:
            o, c = post_facts(v, posts or {})
            base += o; conds += c
            for x in o: frontier |= x.vars() - done
            for p, cs in c:
                for x in cs: frontier |= x.vars() - done
    # conditional facts whose premise is provable; disjunctions split
    disj = []
    for p, cs in conds:
        if isinstance(p, str): disj.append(cs); continue
        if prove(p, base, list(diseq)[:split]): base += cs
    return prove(goal, base, list(diseq)[:split], disj[:3])

def prove(goal, facts, diseq, disj=()):
    if disj:
        d0, rest = disj[0], disj[1:]
        return all(prove(goal, facts + [x], diseq, rest) for x in d0)
    return prove0(goal, facts, diseq)

def prove0(goal, facts, diseq):
    rel = set(goal.vars()); keep = []; pool = list(facts); changed = True
    while changed:
        changed = False; rest = []
        for f in pool:
            if f.vars() & rel or not f.vars():
                keep.append(f); rel |= f.vars(); changed = True
            else: rest.append(f)
        pool = rest
    neg = goal.scale(-1) + const(-1)
    if fm_infeasible(keep + [neg]): return True
    ds = [d for d in diseq if d.vars() & rel]
    if not ds: return False
    d = ds[0]; rest = [x for x in diseq if x is not d]
    return prove0(goal, facts + [d - const(1)], rest) and prove0(goal, facts + [d.scale(-1) - const(1)], rest)

# ------------------------------------------------------------------ guards
def cond_facts(e, pol, env, file, depth=0):
    """(facts, diseqs) holding when e evaluates to pol."""
    if depth > 20 or e[0] == 'str': return [], []
    if e[0] == 'atom':
        if e[1] == 'true': return ([], []) if pol else ([const(-1)], [])
        if e[1] == 'false': return ([const(-1)], []) if pol else ([], [])
        kind, v = lookup(e[1], env, file)
        if kind == 'BOUND': return cond_facts(v[0], pol, v[1], file, depth + 1)
        return [], []
    h = head(e); k = e[1]
    L = lambda x: lin_of(x, env, file)
    if h == '<i' and len(k) == 3:
        return ([L(k[2]) - L(k[1]) - const(1)] if pol else [L(k[1]) - L(k[2])]), []
    if h == '<=i' and len(k) == 3:
        return ([L(k[2]) - L(k[1])] if pol else [L(k[1]) - L(k[2]) - const(1)]), []
    if h == '=i' and len(k) == 3:
        return ([L(k[1]) - L(k[2]), L(k[2]) - L(k[1])], []) if pol else ([], [L(k[1]) - L(k[2])])
    if h == 'not' and len(k) == 2: return cond_facts(k[1], not pol, env, file, depth + 1)
    if h == 'and' and len(k) == 3 and pol:
        a, b = cond_facts(k[1], True, env, file, depth+1), cond_facts(k[2], True, env, file, depth+1)
        return a[0] + b[0], a[1] + b[1]
    if h == 'or' and len(k) == 3 and not pol:
        a, b = cond_facts(k[1], False, env, file, depth+1), cond_facts(k[2], False, env, file, depth+1)
        return a[0] + b[0], a[1] + b[1]
    if h == 'str-starts-with' and len(k) == 3 and pol:
        return [len_of(k[2], env, file) - len_of(k[1], env, file)], []
    if h == 'str-eq' and len(k) == 3:
        a, b = len_of(k[1], env, file), len_of(k[2], env, file)
        if pol: return [a - b, b - a], []
        if k[2][0] == 'str' and k[2][1] == '': return [a - const(1)], []
        if k[1][0] == 'str' and k[1][1] == '': return [b - const(1)], []
        return [], []
    if h == 'str-contains' and len(k) == 3 and pol:
        return [len_of(k[1], env, file) - len_of(k[2], env, file)], []
    return [], []

# ------------------------------------------------------------------ the tree
class Tree:
    def __init__(self, root):
        self.files = {}
        for d in ('lib', 'prog'):
            for dp, dn, fns in os.walk(os.path.join(root, d)):
                dn.sort()
                for f in sorted(fns):
                    if f.endswith(EXTS):
                        p = os.path.join(dp, f)
                        self.files[os.path.relpath(p, root)] = strip_and_parse(open(p, encoding='utf-8', errors='replace').read())
        self.imports = {}
        for f, forms in self.files.items():
            self.imports[f] = [fm[1][1][1] for fm in forms if head(fm) == 'import' and len(fm[1]) == 2 and fm[1][1][0] == 'str']
        self._cl = {}
    def resolve(self, key):
        for d in ('lib/', 'prog/'):
            for ext in ('.chiral', '.port', '.manifest'):
                if d + key + ext in self.files: return d + key + ext
        return None
    def closure(self, f):
        if f in self._cl: return self._cl[f]
        seen, stack = set(), [f]
        while stack:
            x = stack.pop()
            if x in seen: continue
            seen.add(x)
            for k in self.imports.get(x, []):
                r = self.resolve(k)
                if r: stack.append(r)
        self._cl[f] = frozenset(seen)
        return self._cl[f]

def def_parts(fm):
    if head(fm) != 'def' or len(fm[1]) < 3 or fm[1][1][0] != 'atom': return None
    name = fm[1][1][1]; val = fm[1][-1]
    if head(val) == 'lam' and len(val[1]) >= 3 and val[1][1][0] == 'list':
        return name, [p[1] for p in val[1][1][1] if p[0] == 'atom'], val[1][2], True
    return name, [], val, False

def pattern_binders(pat):
    out = []
    if pat[0] == 'list':
        for x in pat[1][1:]:
            if x[0] == 'atom' and x[1] != '_': out.append(x[1])
            elif x[0] == 'list': out += pattern_binders(x)
    return out

class Analysis:
    def __init__(self, tree):
        self.t = tree
        self.sites = []; self.calls = {}; self.tails = {}; self.value_uses = set()
        self.defs = {}; self.defs_by_name = {}
        for f, forms in tree.files.items():
            g = GLOBALS.setdefault(f, {})
            for fm in forms:
                dp = def_parts(fm)
                if not dp: continue
                if dp[3]:
                    self.defs[(f, dp[0])] = dp[1]
                    self.defs_by_name.setdefault(dp[0], []).append(f)
                elif dp[2][0] in ('str',) or (dp[2][0] == 'atom' and INT_RE.match(dp[2][1])):
                    g[dp[0]] = dp[2]
        # globals visible through imports
        for f in tree.files:
            merged = {}
            for x in sorted(tree.closure(f)):
                for n, v in list(GLOBALS.get(x, {}).items()):
                    merged.setdefault(n, v)
            GLOBALS[f] = merged
        for f, forms in tree.files.items():
            for fm in forms:
                dp = def_parts(fm)
                if head(fm) in ('import', 'extern', 'declare', 'data', 'module'): continue
                if not dp or not dp[3]:
                    # a top-level constant or any other form: walked with no params
                    ctx = Ctx({}, [], dp[0] if dp else None, f)
                    self.walk(dp[2] if dp else fm, ctx, False)
                    continue
                name, ps, body, _ = dp
                ctx = Ctx({p: None for p in ps}, ps, name, f)
                self.walk(body, ctx, True)

    def add_facts(self, ctx, fd):
        c = ctx.child()
        c.facts = ctx.facts + fd[0]; c.diseq = ctx.diseq + fd[1]
        return c

    def walk(self, e, ctx, tail):
        f = ctx.file
        if e[0] == 'atom':
            if e[1] in self.defs_by_name and e[1] not in ctx.env: self.value_uses.add(e[1])
            if tail and not ctx.nested_lam: self.tails.setdefault((f, ctx.defname), []).append((ctx, e))
            return
        if e[0] != 'list' or not e[1]:
            if tail and not ctx.nested_lam: self.tails.setdefault((f, ctx.defname), []).append((ctx, e))
            return
        h = head(e); k = e[1]
        if h == 'let' and len(k) >= 3:
            bs = k[1]
            if bs[0] == 'list' and len(bs[1]) == 2 and bs[1][0][0] == 'atom': pairs = [bs[1]]
            else: pairs = [p[1] for p in bs[1] if p[0] == 'list' and len(p[1]) == 2] if bs[0] == 'list' else []
            c = ctx.child()
            for pr in pairs:
                if pr[0][0] != 'atom': continue
                self.walk(pr[1], c, False)
                env = dict(c.env); env[pr[0][1]] = (pr[1], c.env); c = c.child(); c.env = env
            for i, b in enumerate(k[2:]): self.walk(b, c, tail and i == len(k) - 3)
            return
        if h == 'lam' and len(k) >= 3 and k[1][0] == 'list':
            c = ctx.child(); c.nested_lam = True; env = dict(c.env)
            for p in k[1][1]:
                if p[0] == 'atom': env[p[1]] = fresh(p[1])
            c.env = env
            for b in k[2:]: self.walk(b, c, False)
            return
        if h == 'case' and len(k) >= 2:
            scrut = k[1]
            self.walk(scrut, ctx, False)
            for arm in k[2:]:
                if arm[0] != 'list' or len(arm[1]) < 2: continue
                pat = arm[1][0]
                if pat[0] == 'atom' and pat[1] in ('true', 'false'):
                    c = self.add_facts(ctx, cond_facts(scrut, pat[1] == 'true', ctx.env, f))
                elif pat[0] == 'atom':
                    c = ctx.child()
                else:
                    c = ctx.child(); env = dict(c.env)
                    for b in pattern_binders(pat): env[b] = fresh(b)
                    c.env = env
                body = arm[1][1:]
                for i, b in enumerate(body): self.walk(b, c, tail and i == len(body) - 1)
            return
        if h == 'cond':
            negs = ([], [])
            for cl in k[1:]:
                if cl[0] != 'list' or len(cl[1]) < 2: continue
                test = cl[1][0]
                c = self.add_facts(ctx, negs)
                if not (test[0] == 'atom' and test[1] == 'else'):
                    self.walk(test, c, False)
                    c = self.add_facts(c, cond_facts(test, True, ctx.env, f))
                    nf = cond_facts(test, False, ctx.env, f)
                    negs = (negs[0] + nf[0], negs[1] + nf[1])
                body = cl[1][1:]
                for i, b in enumerate(body): self.walk(b, c, tail and i == len(body) - 1)
            return
        if h == 'the' and len(k) == 3:
            self.walk(k[2], ctx, tail); return
        if h == 'do':
            for i, b in enumerate(k[1:]): self.walk(b, ctx, tail and i == len(k) - 2)
            return
        if tail and not ctx.nested_lam: self.tails.setdefault((f, ctx.defname), []).append((ctx, e))
        if h in ('if', 'and', 'or'):
            c = ctx.child(); c.under_strict = True
            for x in k[1:]: self.walk(x, c, False)
            self.calls.setdefault(h, []).append((f, ctx, k[1:]))
            return
        if h in SITE_HEADS and len(k) == 4:
            self.sites.append(dict(file=f, line=e[2], name=h, defname=ctx.defname, expr=e, ctx=ctx, text=show(e, 160)))
        if h is not None:
            self.calls.setdefault(h, []).append((f, ctx, k[1:]))
        else:
            self.walk(k[0], ctx, False)
        for x in k[1:]: self.walk(x, ctx, False)

    def obligations(self, s):
        ctx = s['ctx']; k = s['expr'][1]; f = ctx.file
        I, J = lin_of(k[2], ctx.env, f), lin_of(k[3], ctx.env, f)
        N = len_of(k[1], ctx.env, f)
        return [('start', I), ('order', J - I), ('end', N - J)]

    def callers(self, d):
        if not hasattr(self, '_callers'): self._callers = {}
        if d in self._callers: return self._callers[d]
        f, name = d; out = []
        for (cf, cctx, args) in self.calls.get(name, []):
            if name in cctx.env: continue
            cl = self.t.closure(cf)
            if f in cl:
                definers = [x for x in self.defs_by_name.get(name, []) if x in cl]
                if f in definers: out.append((cf, cctx, args))   # ambiguous names count for every definer
        self._callers[d] = out
        return out

    def inv_candidates(self, ps):
        P = [var('v:' + p) for p in ps]; Ls = [var('len:' + p) for p in ps]
        out = [a for a in P]
        for a, b in itertools.permutations(range(len(ps)), 2):
            out += [P[b] - P[a], P[b] - P[a] - const(1), Ls[b] - P[a], P[a] - Ls[b], Ls[b] - Ls[a]]
        if len(ps) <= 5:
            for a, b, c in itertools.permutations(range(len(ps)), 3):
                out.append(Ls[c] - P[a] - P[b])
        return out

    def post_candidates(self, ps):
        R = var('R'); P = [var('v:' + p) for p in ps]; Ls = [var('len:' + p) for p in ps]
        out = [R + const(1), R]
        for i in range(len(ps)):
            out += [R - P[i], P[i] - R, Ls[i] - R, Ls[i] - R - const(1)]
        return out

    def ctx_facts(self, ctx, inv):
        facts = list(ctx.facts)
        d = (ctx.file, ctx.defname)
        if not ctx.nested_lam and d in inv: facts += inv[d]
        return facts

    def relevant_params(self, inv_t):
        tnames = {d[1] for d in inv_t}
        rel = {d: set() for d in inv_t}
        def pv(lins, ps):
            out = set()
            for l in lins:
                for v in l.vars():
                    for pre in ('v:', 'len:'):
                        if v.startswith(pre) and v[len(pre):] in ps: out.add(v[len(pre):])
            return out
        for st in self.sites:
            d = (st['file'], st['defname'])
            if d in rel:
                ctx = st['ctx']
                rel[d] |= pv([g for _, g in self.obligations(st)] + ctx.facts + ctx.diseq, self.defs[d])
        for name in tnames:
            for (cf, cctx, args) in self.calls.get(name, []):
                d = (cf, cctx.defname)
                if d in rel:
                    ps = self.defs[d]
                    rel[d] |= pv([lin_of(a, cctx.env, cf) for a in args] + [len_of(a, cctx.env, cf) for a in args] + cctx.facts + cctx.diseq, ps)
        return rel

    def fixpoint(self, inv_t, post_t, rounds=ROUND_BOUND):
        inv, post = {}, {}
        rel = self.relevant_params(inv_t)
        for d in inv_t:
            ps = [p for p in self.defs[d] if p in rel[d]]
            inv[d] = [] if (not ps or d[1] in self.value_uses or not self.callers(d)) else self.inv_candidates(ps)
        for d in post_t:
            post[d] = self.post_candidates(self.defs[d]) if self.tails.get(d) else []
        def posts_index():
            idx = Posts()
            for d, atoms in post.items():
                idx.setdefault(d[1], []).append(((d[0], tuple(self.defs[d]), self.vis(d)), atoms))
            idx.ckey = tuple((d, tuple(a.key() for a in atoms)) for d, atoms in post.items())
            return idx
        settled = False
        for rnd in range(rounds):
            changed = False
            pidx = posts_index()
            for d in inv_t:
                if not inv[d]: continue
                ps = self.defs[d]; keep = []
                for a in inv[d]:
                    ok = True
                    for (cf, cctx, args) in self.callers(d):
                        if len(args) != len(ps) or cctx.under_strict and False: ok = False; break
                        g = subst(a, ps, args, cctx.env, cf)
                        if g is None or not implied(g, self.ctx_facts(cctx, inv), cctx.diseq, pidx): ok = False; break
                    if ok: keep.append(a)
                if len(keep) != len(inv[d]): changed = True
                inv[d] = keep
            for d in post_t:
                if not post[d]: continue
                ps = self.defs[d]; keep = []
                for a in post[d]:
                    ok = True
                    for (tctx, te) in self.tails.get(d, []):
                        R = lin_of(te, tctx.env, tctx.file)
                        g = subst(a, ps, [('atom', p, 0) for p in ps], tctx.env, tctx.file, R)
                        if g is None or not implied(g, self.ctx_facts(tctx, inv), tctx.diseq, pidx): ok = False; break
                    if ok: keep.append(a)
                if len(keep) != len(post[d]): changed = True
                post[d] = keep
            if not changed: settled = True; break
        if not settled:
            print(f'fixpoint did not settle in {rounds} rounds', file=sys.stderr)
            sys.exit(2)
        self.rounds = rnd + 1
        return inv, posts_index()

    def vis(self, d):
        if not hasattr(self, '_vis'): self._vis = {}
        if d not in self._vis:
            self._vis[d] = frozenset(f for f in self.t.files if d[0] in self.t.closure(f))
        return self._vis[d]

def opaque_heads(lin):
    out = set()
    for v in lin.vars():
        if v.startswith('opaque:') and v in OPAQUE:
            h = head(OPAQUE[v][0])
            if h: out.add(h)
    return out

def main():
    T0 = time.time()
    t = Tree(sys.argv[1]); an = Analysis(t)
    imported = set()
    for f, ks in t.imports.items():
        for k in ks:
            r = t.resolve(k)
            if r: imported.add(r)
    roots = sorted([f for f in t.files if f.endswith('.prog')] +
                   [f for f in t.files if f.startswith('prog/') and f.endswith('.chiral') and f not in imported])
    comp = t.closure('prog/compiler.prog')
    reach = {}
    for r in roots:
        for x in t.closure(r): reach.setdefault(x, set()).add(r)
    print('walked', len(an.sites), 'sites', round(time.time() - T0, 1), 's', file=sys.stderr)
    # pass 1: local
    for s in an.sites:
        ctx = s['ctx']; s['how'] = {}
        for nm, g in an.obligations(s):
            if implied(g, [], [], {}): s['how'][nm] = 'C1'
            elif implied(g, ctx.facts, ctx.diseq, {}): s['how'][nm] = 'C2'
            else: s['how'][nm] = None
    # demand: defs holding unproven sites (invariants), opaque calls in their goals (posts)
    inv_t, post_t = set(), set()
    for s in an.sites:
        if None not in s['how'].values(): continue
        if s['defname']: inv_t.add((s['file'], s['defname']))
        for nm, g in an.obligations(s):
            for h in opaque_heads(g):
                for df in an.defs_by_name.get(h, []):
                    if df in t.closure(s['file']): post_t.add((df, h))
    for _ in range(2):   # posts need their defs' invariants and callees' posts
        for d in list(post_t):
            inv_t.add(d)
            for (tctx, te) in an.tails.get(d, []):
                h = head(te)
                for df in an.defs_by_name.get(h or '', []):
                    if df in t.closure(d[0]): post_t.add((df, h))
    for _ in range(DEPTH):   # levels of callers
        for d in list(inv_t):
            for (cf, cctx, args) in an.callers(d):
                if cctx.defname and (cf, cctx.defname) in an.defs: inv_t.add((cf, cctx.defname))
    inv_t = sorted(x for x in inv_t if x in an.defs); post_t = sorted(x for x in post_t if x in an.defs)
    inv, pidx = an.fixpoint(inv_t, post_t)
    print('fixpoint', round(time.time() - T0, 1), 's', file=sys.stderr)
    for s in an.sites:
        if None not in s['how'].values(): continue
        ctx = s['ctx']
        for nm, g in an.obligations(s):
            if s['how'][nm] is None and implied(g, an.ctx_facts(ctx, inv), ctx.diseq, pidx):
                s['how'][nm] = 'C2i'
    rows = []
    ordc = Counter()
    for s in an.sites:
        v = list(s['how'].values())
        cls = 'C1' if all(x == 'C1' for x in v) else ('C2' if None not in v else 'R')
        f = s['file']; rs = reach.get(f, set())
        nonsample = [r for r in rs if not r.startswith(('prog/samples/', 'prog/scriba/samples/'))]
        progs = [r for r in nonsample if not (os.path.basename(r).startswith('gate-') or 'subject' in r)]
        if f in comp: where = 'compiler'
        elif progs: where = 'program'
        elif nonsample: where = 'gate'
        elif rs: where = 'sample'
        else: where = 'unreached'
        dn = s['defname'] or '-'
        text = clean(s['text'])
        k = (f, dn, text); ordc[k] += 1
        how = ','.join(f'{nm}={x}' for nm, x in s['how'].items())
        rows.append(dict(cls=cls, where=where, file=f, line=s['line'], name=s['name'], defname=dn,
                         ord=ordc[k], how=how, text=text))
    rows.sort(key=lambda r: (r['file'], r['line'], r['defname'], r['ord'], r['text']))
    status = merge(rows, VERDICTS)
    lib_t, prog_t = git_tree(os.path.join(sys.argv[1], 'lib')), git_tree(os.path.join(sys.argv[1], 'prog'))
    out = sys.stdout
    if '--tsv' in sys.argv: out = open(sys.argv[sys.argv.index('--tsv') + 1], 'w')
    out.write(f'# bounds census over lib {lib_t} prog {prog_t}; depth {DEPTH}; fixpoint rounds {an.rounds}; '
              'columns: class sub repair where name file line def ord source reason text\n')
    for r in rows:
        out.write('\t'.join(str(r[c]) for c in ('cls', 'sub', 'repair', 'where', 'name', 'file', 'line',
                                                 'defname', 'ord', 'src', 'reason', 'text')) + '\n')
    if out is not sys.stdout: out.close()
    E = sys.stderr
    print('targets inv', len(inv_t), 'post', len(post_t), file=E)
    print('fixpoint rounds', an.rounds, file=E)
    print('sites', len(rows), sorted(Counter(r['name'] for r in rows).items()), file=E)
    print('class', sorted(Counter(r['cls'] for r in rows).items()), file=E)
    print('class x where', sorted(Counter((r['cls'], r['where']) for r in rows).items()), file=E)
    print('class x source', sorted(Counter((r['cls'], r['src']) for r in rows).items()), file=E)
    print('C3 sub', sorted(Counter(r['sub'] for r in rows if r['cls'] == 'C3').items()), file=E)
    print('C3 repair', sorted(Counter(r['repair'] for r in rows if r['cls'] == 'C3').items()), file=E)
    print('roots', len(roots), 'compiler closure files', len(comp), file=E)
    print('lib', lib_t, 'prog', prog_t, file=E)
    for r in rows:
        if r['cls'] == 'UNREAD':
            print('UNREAD', f"{r['file']}:{r['line']}", r['defname'], r['ord'], r['text'], file=E)
    for v in status:
        print('UNUSED verdict', v['file'], v['defname'], v['ord'], v['text'], file=E)
    bad = sum(1 for r in rows if r['cls'] == 'UNREAD') + len(status)
    print('unread', sum(1 for r in rows if r['cls'] == 'UNREAD'), 'unused', len(status), file=E)
    sys.exit(1 if bad else 0)

VERDICTS = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'verdicts.tsv')

def clean(t):
    return t.replace('\\', '\\\\').replace('\t', '\\t').replace('\n', '\\n')

def merge(rows, path):
    """Join each site the tool leaves unproven to its hand verdict. A verdict is
    keyed on file, enclosing def, site text and ordinal among equal texts in
    that def; the line is a display column, so a repair above a site moves no
    verdict. Returns the verdicts no site used."""
    if '--verdicts' in sys.argv: path = sys.argv[sys.argv.index('--verdicts') + 1]
    V = {}
    for l in open(path, encoding='utf-8'):
        if l.startswith('#') or not l.strip(): continue
        f, dn, o, cls, sub, rep, why, text = l.rstrip('\n').split('\t')
        k = (f, dn, int(o), text)
        if k in V: sys.exit(f'duplicate verdict {k}')
        V[k] = dict(file=f, defname=dn, ord=int(o), text=text, cls=cls, sub=sub, repair=rep, reason=why, used=0)
    for r in rows:
        r.update(sub='-', repair='-', reason='-', src='tool')
        if r['cls'] == 'C2': r['sub'] = 'caller-proved' if 'C2i' in r['how'] else 'path-guard'
        if r['cls'] != 'R': continue
        v = V.get((r['file'], r['defname'], r['ord'], r['text']))
        if v is None:
            r.update(cls='UNREAD', src='none'); continue
        v['used'] += 1
        r.update(cls=v['cls'], sub=v['sub'], repair=v['repair'], reason=v['reason'], src='hand')
    return [v for v in V.values() if not v['used']]

def git_tree(d):
    """git's tree id of directory d, computed without git: what
    `git rev-parse <rev>:lib` prints when d holds exactly that tree."""
    import hashlib, stat
    ents = []
    for n in os.listdir(d):
        p = os.path.join(d, n); st = os.lstat(p)
        if stat.S_ISDIR(st.st_mode):
            h = git_tree(p)
            if h is None: continue
            ents.append((n + '/', b'40000 ' + n.encode() + b'\0' + bytes.fromhex(h)))
        else:
            if stat.S_ISLNK(st.st_mode): mode, data = b'120000', os.readlink(p).encode()
            else:
                mode = b'100755' if st.st_mode & 0o100 else b'100644'
                data = open(p, 'rb').read()
            bh = hashlib.sha1(b'blob %d\0' % len(data) + data).digest()
            ents.append((n, mode + b' ' + n.encode() + b'\0' + bh))
    if not ents: return None
    body = b''.join(e for _, e in sorted(ents, key=lambda x: x[0].encode()))
    return hashlib.sha1(b'tree %d\0' % len(body) + body).hexdigest()

if __name__ == '__main__':
    main()
