#!/usr/bin/env python3
"""CK35 census: polymorphic defs and data types in lib/ and prog/, and which
the tree instantiates at a linear type. Static, over the surface s-expressions."""
import os, re, sys, collections

ROOT = sys.argv[1]
EXTS = ('.chiral', '.prog', '.port', '.manifest')

def tokenize(src):
    i, n = 0, len(src)
    while i < n:
        c = src[i]
        if c == ';':
            while i < n and src[i] != '\n': i += 1
        elif c in ' \t\r\n': i += 1
        elif c in '()': yield c; i += 1
        elif c == '"':
            j = i + 1
            while j < n and src[j] != '"':
                j += 2 if src[j] == '\\' else 1
            yield ('STR', src[i:j+1]); i = j + 1
        else:
            j = i
            while j < n and src[j] not in ' \t\r\n();"': j += 1
            yield src[i:j]; i = j

def parse(src):
    stack = [[]]
    for t in tokenize(src):
        if t == '(': stack.append([])
        elif t == ')':
            if len(stack) == 1: continue
            x = stack.pop(); stack[-1].append(x)
        else: stack[-1].append(t)
    while len(stack) > 1:
        x = stack.pop(); stack[-1].append(x)
    return stack[0]

files = []
for d in ('lib', 'prog', 'tools/test/samples'):
    for dp, dn, fn in os.walk(os.path.join(ROOT, d)):
        for f in fn:
            if f.endswith(EXTS): files.append(os.path.join(dp, f))
files.sort()

forms = []  # (file, form)
for f in files:
    with open(f, encoding='utf-8', errors='replace') as h:
        for form in parse(h.read()):
            if isinstance(form, list) and form: forms.append((os.path.relpath(f, ROOT), form))

ARROWS = {'->', '=>', '->1', '=>1'}
def is_universe(t): return isinstance(t, list) and len(t) == 2 and t[0] == 'type'
def is_qbinder(x): return isinstance(x, list) and len(x) == 3 and x[0] in ('0', '1', 'w', 'ω', '2') and isinstance(x[1], str)

def arrow_items(ty):
    """flatten a curried arrow into its argument items, the final result last"""
    out = []
    while isinstance(ty, list) and ty and ty[0] in ARROWS:
        items = ty[1:]
        if items and isinstance(items[0], list) and items[0] and items[0][0] == 'row':
            items = items[1:]
        if not items: break
        out.extend(items[:-1]); ty = items[-1]
    return out, ty

# ---- linear types --------------------------------------------------------
latoms, ldatas, datas, sigs = set(), set(), {}, {}
for f, form in forms:
    h = form[0]
    if h == 'porttype' and len(form) >= 2 and isinstance(form[1], str):
        (latoms if len(form) == 2 else ldatas).add(form[1])
    elif h == 'data' and len(form) >= 3 and isinstance(form[1], str):
        params = [p[0] for p in form[2] if isinstance(p, list) and p and isinstance(p[0], str) and len(p) == 2 and is_universe(p[1])] if isinstance(form[2], list) else []
        ctors = [c for c in form[3:] if isinstance(c, list) and c]
        q1 = any(is_qbinder(fl) and fl[0] == '1' for c in ctors for fl in c[1:])
        datas[form[1]] = dict(file=f, params=params, ctors=ctors, q1=q1)
        if q1: ldatas.add(form[1])
    elif h in ('def', 'declare', 'extern') and len(form) >= 3 and isinstance(form[1], str):
        ty = form[2] if (h != 'def' or len(form) == 4) else None
        if ty is not None:
            sigs.setdefault(form[1], (f, h, ty))
LIN = latoms | ldatas
imports = collections.defaultdict(list); defs_in = collections.defaultdict(set); lin_in = collections.defaultdict(set)
for f, form in forms:
    if form[0] == 'import' and len(form) == 2 and isinstance(form[1], tuple): imports[f].append(form[1][1][1:-1])
    if form[0] in ('porttype',) and isinstance(form[1], str):
        lin_in[f].add(form[1])
    if form[0] == 'data' and isinstance(form[1], str) and form[1] in ldatas and datas.get(form[1]) and any(is_qbinder(fl) and fl[0]=='1' for c in form[3:] if isinstance(c,list) for fl in c[1:]):
        lin_in[f].add(form[1])
def resolve(m):
    for d in ('lib', 'prog', 'tools/test/samples'):
        for e in EXTS:
            q = os.path.join(d, m + e)
            if os.path.exists(os.path.join(ROOT, q)): return q
    return None
_cl = {}
def closure(f):
    if f in _cl: return _cl[f]
    seen, st = set(), [f]
    while st:
        x = st.pop()
        if x in seen or x is None: continue
        seen.add(x); st.extend(resolve(m) for m in imports.get(x, []))
    _cl[f] = seen; return seen
def vis_lin(f):
    s = set()
    for g in closure(f): s |= lin_in[g]
    return s
CUR = [None]

def mentions(t, names):
    if isinstance(t, str): return t in names
    return any(mentions(x, names) for x in t)

def linear_head(t):
    L = vis_lin(CUR[0]) if CUR[0] else LIN
    if isinstance(t, str): return t if t in L else None
    if isinstance(t, list) and t and isinstance(t[0], str) and t[0] in L: return t[0]
    if isinstance(t, list) and t and t[0] in ('->1', '=>1'): return t[0]
    return None

# ---- polymorphic signatures --------------------------------------------
poly = {}  # name -> dict(file, kind, tpos [positions], tvars, binders)
for name, (f, h, ty) in sigs.items():
    items, res = arrow_items(ty)
    tpos = [i for i, x in enumerate(items) if is_qbinder(x) and is_universe(x[2])]
    if tpos:
        poly[name] = dict(file=f, kind=h, tpos=tpos, tvars=[items[i][1] for i in tpos], items=items, res=res)

# ---- walk every body and type for applications --------------------------
direct = collections.defaultdict(list)   # callee -> [(file, def, argtext)]
forward = collections.defaultdict(set)   # callee -> {(caller, caller_tvar_pos)}
tcon_lin = collections.defaultdict(list) # data -> [(file, def, text)]
def show(x): return x if isinstance(x, str) else '(' + ' '.join(show(y) for y in x) + ')'

def walk(t, f, owner, tvars_of_owner):
    if not isinstance(t, list) or not t: return
    hd = t[0]
    if isinstance(hd, str) and hd in poly:
        args = t[1:]
        for k, i in enumerate(poly[hd]['tpos']):
            if i < len(args):
                a = args[i]
                if linear_head(a): direct[hd].append((f, owner, show(a)))
                elif isinstance(a, str) and a in tvars_of_owner:
                    forward[hd].add((owner, tvars_of_owner[a]))
                elif isinstance(a, list) and mentions(a, vis_lin(f)):
                    direct[hd].append((f, owner, show(a) + ' [contains]'))
    if isinstance(hd, str) and hd in datas and datas[hd]['params']:
        if any(linear_head(a) for a in t[1:]):
            tcon_lin[hd].append((f, owner, show(t)))
    for x in t: walk(x, f, owner, tvars_of_owner)

for f, form in forms:
    h = form[0]; CUR[0] = f
    if h in ('def', 'declare', 'extern') and len(form) >= 3 and isinstance(form[1], str):
        name = form[1]
        tv = {}
        if name in poly:
            p = poly[name]
            tv = {v: k for k, v in enumerate(p['tvars'])}
            # lam params name the variables in the body too
            body = form[-1]
            if isinstance(body, list) and body and body[0] == 'lam' and isinstance(body[1], list):
                for k, i in enumerate(p['tpos']):
                    if i < len(body[1]) and isinstance(body[1][i], str): tv[body[1][i]] = k
        for x in form[2:]: walk(x, f, name, tv)
    elif h == 'data':
        for x in form[2:]: walk(x, f, form[1], {})
    else:
        for x in form[1:]: walk(x, f, '<top:%s>' % h, {})

# ---- transitive closure: a forwarded variable is instantiated linear when its owner is
reached = set(direct)
changed = True
while changed:
    changed = False
    for callee, srcs in forward.items():
        if callee not in reached and any(owner in reached for owner, _ in srcs):
            reached.add(callee); changed = True

# ---- arm-2 cost: binders at a non-1 quantity whose type is exactly a type variable
omega_var = {}
for name, p in poly.items():
    bad = []
    tvs = set(p['tvars'])
    for i, x in enumerate(p['items']):
        if i in p['tpos']: continue
        if is_qbinder(x):
            if x[0] != '1' and isinstance(x[2], str) and x[2] in tvs: bad.append(show(x))
        elif isinstance(x, str) and x in tvs: bad.append('(w _ %s)' % x)
    if bad: omega_var[name] = bad
param_data = {n: d for n, d in datas.items() if d['params']}
data_omega_field = {}
for n, d in param_data.items():
    ps = set(d['params'])
    bad = [show(fl) for c in d['ctors'] for fl in c[1:]
           if isinstance(fl, list) and ((len(fl) == 2 and mentions(fl[1], ps)) or (is_qbinder(fl) and fl[0] != '1' and mentions(fl[2], ps)))]
    if bad: data_omega_field[n] = bad

print('files', len(files), 'forms', len(forms))
print('latoms', sorted(latoms)); print('ldatas', len(ldatas), sorted(ldatas))
print('polymorphic signatures', len(poly), ' by kind', collections.Counter(p['kind'] for p in poly.values()))
print('parametric data', len(param_data), sorted(param_data))
print()
print('== DIRECT instantiation at a linear type:', len(direct), 'callees,', sum(len(v) for v in direct.values()), 'sites')
for k in sorted(direct):
    print('  ', k, poly[k]['file'], len(direct[k]), 'sites')
    for s in direct[k][:6]: print('       ', s)
print('== reached transitively (forwarded variable):', sorted(reached - set(direct)))
print('== forward edges into reached:', {k: sorted(v) for k, v in forward.items() if k in reached})
print()
print('== parametric data written at a linear type:', len(tcon_lin), 'types,', sum(len(v) for v in tcon_lin.values()), 'sites')
for k in sorted(tcon_lin):
    print('  ', k, len(tcon_lin[k]), 'sites')
    for s in tcon_lin[k][:8]: print('       ', s)
print()
print('== arm-2 cost: polymorphic sigs with a non-1 binder of bare variable type:', len(omega_var), 'of', len(poly))
for k in sorted(omega_var)[:400]: print('  ', k, poly[k]['file'], omega_var[k])
print('== arm-2 cost: parametric data with a non-1 field mentioning a param:', len(data_omega_field), 'of', len(param_data))
for k in sorted(data_omega_field): print('  ', k, datas[k]['file'], data_omega_field[k][:4])

print('== halt/exit sites in full')
for k in ('halt', 'exit'):
    for s in direct.get(k, []): print('  ', k, s)
wide = {}
for name, p in poly.items():
    tvs = set(p['tvars']); bad = []
    for i, x in enumerate(p['items']):
        if i in p['tpos']: continue
        if is_qbinder(x):
            if x[0] != '1' and mentions(x[2], tvs): bad.append(show(x))
        elif mentions(x, tvs): bad.append('(w _ %s)' % show(x))
    if bad: wide[name] = bad
print('== arm-2 wide: non-1 binder whose type mentions a type variable:', len(wide), 'of', len(poly))
print('   files:', collections.Counter(poly[k]['file'].split('/')[0] + '/' + poly[k]['file'].split('/')[1] for k in wide))
print('== all poly by file:', collections.Counter(p['file'] for p in poly.values()).most_common())
print('== poly with a q1 binder of a variable type:', sorted(n for n,p in poly.items() if any(is_qbinder(x) and x[0]=='1' and isinstance(x[2],str) and x[2] in p['tvars'] for x in p['items'])))
print('== tvar binder quantities:', collections.Counter(p['items'][i][0] for p in poly.values() for i in p['tpos']))
print('== tvar universes:', collections.Counter(show(p['items'][i][2]) for p in poly.values() for i in p['tpos']))
def holds_var(t, tvs):
    """the type would be linear under qualifier-following data: a bare var, or a tcon whose args hold one (arrows excluded)"""
    if isinstance(t, str): return t in tvs
    if isinstance(t, list) and t and isinstance(t[0], str) and t[0] not in ARROWS and t[0] != 'refine':
        return any(holds_var(a, tvs) for a in t[1:])
    return False
mid = {}
for name, p in poly.items():
    tvs = set(p['tvars']); bad = []
    for i, x in enumerate(p['items']):
        if i in p['tpos']: continue
        ty, q = (x[2], x[0]) if is_qbinder(x) else (x, 'w')
        if q != '1' and holds_var(ty, tvs): bad.append(show(x))
    if bad: mid[name] = bad
print('== arm-2 mid: non-1 binder at a var or a tcon holding one:', len(mid), 'of', len(poly))
print('   not in mid:', sorted(set(poly) - set(mid)))
nb = 0; tot = 0
for name, p in poly.items():
    for v in p['tvars']:
        tot += 1
        for i, x in enumerate(p['items']):
            if i in p['tpos']: continue
            ty, q = (x[2], x[0]) if is_qbinder(x) else (x, 'w')
            if q != '1' and holds_var(ty, {v}): nb += 1; break
print('== arm-2 per type binder: %d of %d type binders are held by a non-1 binder' % (nb, tot))
print('== poly names that are declare+def pairs counted once; kinds:', collections.Counter(p['kind'] for n,p in poly.items() if n in mid))
print('== files holding the 80:', len(set(poly[k]['file'] for k in mid)))
pairs = set()
for f, form in forms:
    if form[0] in ('def','declare','extern') and len(form) >= 3 and isinstance(form[1], str) and (form[0] != 'def' or len(form) == 4):
        items, _ = arrow_items(form[2])
        if any(is_qbinder(x) and is_universe(x[2]) for x in items): pairs.add((f, form[1]))
names = collections.Counter(n for f, n in pairs)
print('== (file,name) polymorphic sigs:', len(pairs), ' names in >1 file:', {n: c for n, c in names.items() if c > 1})
seen = {}
for f, form in forms:
    if form[0] in ('def','declare','extern') and len(form) >= 3 and isinstance(form[1], str) and (form[0] != 'def' or len(form) == 4):
        items, _ = arrow_items(form[2])
        tp = [i for i, x in enumerate(items) if is_qbinder(x) and is_universe(x[2])]
        if tp and (f, form[1]) not in seen:
            tvs = {items[i][1] for i in tp}
            hit = any(((x[0] if is_qbinder(x) else 'w') != '1') and holds_var(x[2] if is_qbinder(x) else x, tvs) for i, x in enumerate(items) if i not in tp)
            nbin = sum(1 for i in tp if any(((x[0] if is_qbinder(x) else 'w') != '1') and holds_var(x[2] if is_qbinder(x) else x, {items[i][1]}) for j, x in enumerate(items) if j not in tp))
            seen[(f, form[1])] = (hit, len(tp), nbin)
print('== per (file,name): arm-2 sigs %d of %d; type binders %d of %d' % (sum(h for h,_,_ in seen.values()), len(seen), sum(b for _,_,b in seen.values()), sum(t for _,t,_ in seen.values())))
print('   not hit:', sorted(k for k,v in seen.items() if not v[0]))
