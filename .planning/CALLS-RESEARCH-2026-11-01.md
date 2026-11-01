# Outside precedent for the three open author calls

Research capture, 2026-11-01. Quick and inline, at the author's request. Nothing here
is pinned: the `research` skill still owes `FD` rows for anything a ruling leans on.
Nothing was run. Each source line says how far it was read.

## Call 1, what "any effect" covers (`records/author-calls.md:745`)

| system | what it does | shape |
|---|---|---|
| Scala 3 capture checking, experimental | `A => B` is `A ->{cap} B`, and `{cap}` "covers every other capture set", local capabilities included. A capture set holds "only capabilities that are visible at the point where the set is defined", so `var loophole: () => Unit` outside the scope refuses a closure over `f` | (d): top means everything visible from where it is written |
| Koka, papers | no top. `runST: (forall<h> () -> <st<h>\|e> a) -> e a`, and the row's pin says `io` has no heap argument. A closure over local state writes `st<h>` | (a) |
| Flix, docs | a region variable sits in the effect set, `\ r`, and an escape reports "The region variable 'rc' escapes its scope". An unannotated function is pure, so the default is the opposite of ours. Closures over a region are not discussed | no bare top to compare |
| OxCaml and Yarrow, Yarrow's introduction only | locality is a mode on the allocation or closure, apart from effects. The row removes a separate seat for regions, since `docs/decisions/decision-effect-facets.md:82` freezes the seat count | a third route, closed here |

**Correction to what this session told the author.** It said (d) has the same flaw
that removed an option at `:747`. That was too strong. `:747`'s option changes how a
form parses according to a binding. (d) can be stated as one rule, "top is everything
this arrow's scope can name", and that is Scala's rule. The row's "two meanings by
position" is one reading of it.

**Where it leaves the call.** Precedent splits, so it does not settle this. (a) still
has the stronger local reason: `docs/decisions/decision-effect-facets.md:34` calls the
row the record of crossings, and a region touch crosses nothing. (d)'s inside-scope
half stays unrun here. A closure refused under (a) is refused where it is written,
and under (d) at the seal.

## Call 2, a row as an argument (`:747`)

Nobody surveyed has this fork, because they infer the row at the call.

- Flix: the docs read show a call's effect following from its arguments, and no call-site spelling.
- Koka: the same angle brackets write type application and rows, and `<st<h>|e>` reads the same wherever it sits. It still infers at the call.
- Effekt and Unison: nothing found on an explicit call-site form. Absence from one search is weak.

No second word for an argument position turned up. That supports (d) weakly. The real
argument stays the tree's own test at `docs/definitions/design-principles.md:115`.

## Call 3, per-object freeing (`:749`)

**Tofte et al. 2004, the region retrospective, GC sections read.** The nearest evidence
and it cuts both ways.

- For programs optimised for regions, "it was best not to add garbage collection, both from the point of view of time and space".
- Programs not optimised "often contained space leaks that made memory usage linear in the running time". A collector took care of those.
- "What strategy to use ... is not a clear cut and depends on the program."
- A 58,000-line program's leaks were fixed by rewriting about 10 lines, found with the region profiler, called "the tool required to locate space leaks".
- Collection needed tags and to-spaces. Region waste reached 23% in the combination.
- "The garbage collector made it possible to bootstrap the ML Kit using the ML Kit itself." Chirality already self-compiles at 450 MB with nothing reclaimed.

**Go's arena experiment, proposal page read.** On hold indefinitely since 2023-01-17 for
"serious API concerns". Per the thread as summarised, arenas spread through APIs and
packages like `encoding/json` would need arena-aware versions. Go came at this from the
collector side, so it speaks to scopes crossing library boundaries.

**Servers, search summaries only.** A PLDI 2008 region paper tested Apache among six
packages and describes a hierarchy of connection over request. Ertl notes most things
in a web server do not survive the request. A long-lived server still has a scope to name.

**llama.cpp, a search summary of a header comment.** The graph allocator reserves from a
worst-case graph so later runs avoid reallocating. Behaviour evidence only.

**What it means here.** The first resident process in view is the native model, and its
state is fixed-size buffers (`.planning/NATIVE-MODEL-SHAPE.md` §1), with per-request work
such as `json-parse` having an obvious scope. That fits regions. What fails under (a) is
a long-lived program with no natural scope, where peak grows with running time.

**What (a) now owes, which the row does not say.** A way to find the leak. The
retrospective's fix was cheap only because a profiler pointed at the lines.

## The author's question on call 1: should effects be required the way types are?

Asked 2026-11-01: must effects be handled like types, so `=>` becomes something defined
per use? Tested below. It splits into three claims with different answers.

**What the tree does today.** An effect must already be stated, at one bit: a crossing at
a `->` seat is refused, `lib/typing/diag.chiral:470`. What a type can't do and top can is
forget. `(Buf s)` always shows `s`, and `(=> I64 I64)` lets a closure drop it.

| claim | status | evidence |
|---|---|---|
| touching a region must be named | this is option (a), and it refuses (d), which writes the entry for you | Koka's `st<h>`; Haskell, where `stToIO :: ST RealWorld a -> IO a` keeps `IO` from covering `ST s` |
| a crossing must hold a defined capability | settled, unbuilt: `docs/decisions/decision-effect-facets.md:41-49`, row `enforcement/N29` at `docs/arcs/enforcement-arc.md:583`, 42 `=>` externs in `lib/` by grep | |
| every `=>` names its effects, top removed | new, and reverses the ruling at `records/author-calls.md:539` | below |

**Removing bare `=>` alone fixes nothing,** since `(row top)` asks the same question. Only
removing top does, and for regions that lands on (a)'s rule.

**For the third claim.** Koka, Flix and Unison have named, declared effects (`effect`,
`eff`, `ability`). All three infer rows, and none of those read makes a programmer write
one per arrow. Flix's docs say "full type inference".

**Against it.** Hejlsberg on `throws Exception`: it "just completely defeats the feature".
On lists across subsystems: "It just balloons out of control". Swift SE-0413 keeps bare
`throws` as `any Error` and the better default, because "errors are usually propagated or
rendered, but not exhaustively handled". Hack gives an unannotated function `defaults`.
Those reasons transfer in part: Java has no row variables, and Swift's and Java's versioning
cost is outside clients, which one tree has less of. Here the kernel holds no unifier, so
a row variable is written at every call. Grep counts 225 `(=> ` in `lib/` and 638 in `prog/`,
with higher-order call sites unmeasured. Row inference as an untrusted producer could write
them (`decision-effect-facets.md:109`), and it is unbuilt.

**What it would buy beyond the first two.** Once crossings need a held capability, a bare
`=>` carries no authority of its own, so the row at that arrow is information for a reader
and a bound where one is written. This is the session's reasoning, from the design. `N29`
is unbuilt and none of it was measured.

**A gap the question found.** `enforcement/N25` Shape B has `(rent (label Str) …)`, and a
grep of `N25`, the enforcement arc and the effect-facets note finds no rule that a label
must be declared. As far as those read, `(row prnt)` is a row. A label should resolve to a
defined capability. Owed to `N25`'s re-audit.

## Sources

- Hejlsberg, The Trouble with Checked Exceptions: https://www.artima.com/articles/the-trouble-with-checked-exceptions
- Swift SE-0413: https://github.com/swiftlang/swift-evolution/blob/main/proposals/0413-typed-throws.md
- Haskell `Control.Monad.ST`: https://hackage-content.haskell.org/package/base-4.22.0.0/docs/Control-Monad-ST.html
- Flix effects: https://doc.flix.dev/effects.html
- Unison abilities: https://www.unison-lang.org/docs/fundamentals/abilities/using-abilities-pt2
- Hack contexts: https://docs.hhvm.com/hack/contexts-and-capabilities/introduction
- Scala capture checking: https://scala-lang.org/api/docs/experimental/capture-checking/basics.html
- Koka effects paper: https://www.microsoft.com/en-us/research/wp-content/uploads/2016/02/koka-effects-2013.pdf (search summary)
- Flix regions: https://doc.flix.dev/regions.html
- Flix effect polymorphism: https://doc.flix.dev/effect-polymorphism.html
- Yarrow, arXiv 2607.15876: https://arxiv.org/pdf/2607.15876 (introduction)
- Tofte et al. 2004: https://elsman.com/mlkit/pdf/retro.pdf (tree pin candidates `REGIONRETRO`, `RRRETRO`, not compared)
- Go arena proposal: https://github.com/golang/go/issues/51317
- Region safety, PLDI 2008: https://pdos.csail.mit.edu/~xi/papers/region-pldi08.pdf (search summary)
- Ertl, EuroForth 2014: https://www.complang.tuwien.ac.at/anton/euroforth/ef14/papers/ertl.pdf (search summary)
- ggml allocator header: https://git.peisongxiao.com/CS348Project/llama.cpp/src/tag/b3189/ggml-alloc.h (search summary)
