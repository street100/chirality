# ASYNC-L1: the await seam. The lesson

For the author, 2026-11-07. The plan is `.planning/ASYNC-L1-PLAN.md`. Every
snippet here compiled and ran under the tracked compiler at `9bb5f96c`, and
the phase at the end printed `susp: 10 passed, 0 failed`
(`records/concurrency.md` CN-07). The finished files are the answer key under
`.planning/lessons/async-L1/`, laid out at the paths they will take in the
tree. Write them yourself first; open the key when a checkpoint disagrees
with you, and to compare at the end.

You will write four files and three fixtures:

| file | what |
|---|---|
| `lib/runtime/susp.chiral` | the seam: `Woke`, `Susp`, `Step`, `discharge`, `susp-kind` |
| `prog/samples/susp_reader.prog` | a program against the seam, exit 42 |
| `prog/samples/susp_fork.prog` | a fork into two positions, exit 42 |
| `tools/test/samples/susp/P1.chiral`, `P2`, `P3` | the three refusals |
| `prog/gate-susp.chiral` | the native judge |
| `tools/test/susp.sh` | the phase that builds the rows and hands them to the judge |

Nothing you write names a scheduler, a poll or a clock. That is the whole
point: the seam is the frozen base, and a scheduler is a later conformer.

## 1. The module

Create `lib/runtime/susp.chiral`. Three data types and two functions.

```
(import "prelude/prelude")
(import "ports/ports")        ; Sock
(import "runtime/poll")       ; Cond: c-in, c-hup, c-err

; what resumes a read: the readiness and the handle that woke, returned
(data Woke () (woke (cond Cond) (1 s Sock)))

; the held position. Every `k` field is quantity 1.
(data Susp ()
  (susp-read (1 s Sock) (1 k (=> (1 w Woke) Step)))
  (susp-time (at I64)   (1 k (=> I64 Step))))

; what a continuation returns
(data Step ()
  (s-done (n I64))
  (s-next (1 s Susp))
  (s-fork (1 a Susp) (1 b Susp)))
```

Read the shape before going on.

- One constructor per wait kind, and each continuation's domain is exactly
  what that kind resumes with. A read continuation cannot be handed a clock
  reading, and a time continuation cannot be handed a socket, because neither
  is a type error to catch: it is unconstructible.
- The handle a read waits on is inside the suspension at quantity 1, and it
  comes back inside `Woke` at quantity 1. Nothing outside the suspension can
  poll a socket that the continuation has already closed.
- `Susp` and `Step` refer to each other. Every `data` form in one file is one
  group (`lib/module/loader.chiral:1406-1411`), so no forward declaration is
  written. Do not write `(declare Step (type 0))`: that makes `Step` a global
  whose value is a type, and the lowering refuses it with `(type 0) has no
  runtime carrier`.
- `(1 k …)` is what makes the position a position. A quantity-1 field means
  the thing holding it is linear (E242), so a `Susp` cannot be dropped or
  duplicated, and the continuation inside it runs exactly once.

Now the two functions:

```
; wake one suspension with what it asked for. The only place a `Woke` is built.
(def discharge (=> (1 s Susp) Cond I64 Step)
  (lam (s cond now)
    (case s
      ((susp-read sk k) (k (woke cond sk)))
      ((susp-time at k) (k now)))))

; the wait kind, for a conformer sorting its table; the suspension comes back
(data KindR () (kind-read (1 s Susp)) (kind-time (at I64) (1 s Susp)))
(def susp-kind (-> (1 s Susp) KindR)
  (lam (s)
    (case s
      ((susp-read sk k) (kind-read (susp-read sk k)))
      ((susp-time at k) (kind-time at (susp-time at k))))))
```

`discharge` is `=>` because the continuation it applies is `=>`. `susp-kind`
is `->`: it takes the suspension apart and puts it back, and the kernel checks
that every linear piece went back in. `KindR` is the idiom you will use all
day: a function that consumes a linear value and wants to tell you something
returns a data type that carries the value back beside the answer. There is no
other way to say it, and section 4 shows why.

**Checkpoint.** `chirality check lib/runtime/susp.chiral` prints `OK`.

**An honest limit to notice now.** `woke` is an ordinary constructor, so a
conformer could build a `Woke` without observing anything. The module cannot
hide a constructor: the language has no private constructors, and a pure def
cannot mint an opaque atom. The seam makes a wrong wake unconstructible by
kind, not a forged wake. Write that down somewhere you will find it when the
scheduler lesson asks what a conformer is trusted with.

## 2. The three refusals, before anything runs

Create `tools/test/samples/susp/`. Each fixture imports the four modules
above. The phase appends an entry, so none defines `compile-main`.

**P1, a suspension dropped.**

```
(def forget (=> (1 s Susp) I64)
  (lam (s) (case (discharge s (c-in) 0)
    ((s-done n) n) ((s-next s2) 7) ((s-fork a b) 8))))
```

Refused: `load: field binder usage mismatch`. The `s-next` arm binds `s2`, a
quantity-1 field, and uses it zero times. Try to repair it. You will find you
cannot return an `I64` from that arm without discharging `s2`, and discharging
it hands you another `Step`, so you are writing a loop. That loop is a
conformer. The type pushed you into writing one.

**P2, a continuation run twice.** This fixture must have exactly one fault, so
every other arm consumes what it holds. Write a `sink` first:

```
(data Done () (done (n I64)))
(declare sink (=> (1 s Susp) Done))
(def sink
  (lam (s) (case (discharge s (c-in) 0)
    ((s-done n) (done n))
    ((s-next s2) (sink s2))
    ((s-fork a b) (case (sink a) ((done x) (case (sink b) ((done y) (done (+ x y))))))))))
(def sink-step (=> (1 st Step) Done)
  (lam (st) (case st
    ((s-done n) (done n))
    ((s-next s2) (sink s2))
    ((s-fork a b) (case (sink a) ((done x) (case (sink b) ((done y) (done (+ x y))))))))))
(def twice (=> (1 s Susp) Done)
  (lam (s) (case s
    ((susp-time at k) (case (sink-step (k at)) ((done n) (case (sink-step (k (+ at 1))) ((done m) (done (+ n m)))))))
    ((susp-read sk k) (sink-step (k (woke (c-in) sk)))))))
```

Refused: `load: field binder usage mismatch`, for `k` in the `susp-time` arm,
used twice. The first version of this fixture in the key's history dropped `k`
in the `susp-read` arm instead, and the mutant that removes the quantity
survived it, because the fixture was refused for the wrong reason. A refusal
fixture earns its row only when the mutant that admits its fault turns it
green.

**P3, a linear domain written bare.**

```
(data Bad () (bad (1 k (=> Sock Step))))
(def mk (=> (1 b Sock) Bad)
  (lam (b) (bad (the (=> Sock Step) (lam (s)
    (case (sock-close s) (unit (case (sock-close b) (unit (s-done 0))))))))))
```

Refused: `function parameter of a linear type at quantity omega -- a linear
parameter must be declared (1 x T)`. The loader, not the kernel, and the only
one of the three with a sentence attached. The other two say which rule and
nothing about which binder; that gap is the diagnostics arc's, not yours.

**Checkpoint.** Resolve each fixture with the shell resolver, append an entry,
and compile:

```
. bin/chirality-resolve.sh

chirality_blob_file "lib:prog" tools/test/samples/susp/P1.chiral > /tmp/P1.blob

printf '(def compile-main (=> I64 I64) (lam (n) 0))\n' >> /tmp/P1.blob

(ulimit -s unlimited; bin/chirality-bin < /tmp/P1.blob > /dev/null)
```

Each exits 1 with the line above on stderr.

## 3. The reader

Create `prog/samples/susp_reader.prog`: read one byte when the socket is
ready, then wait for a time, then finish with 42.

```
(data Done () (done (n I64)))

(def after (-> I64 (=> I64 Step))
  (lam (len) (lam (t) (s-done (+ (+ 31 len) t)))))

(def reader (=> (1 b Sock) Susp)
  (lam (b)
    (susp-read b (the (=> (1 w Woke) Step) (lam (w)
      (case w ((woke c b2)
        (case c
          ((c-in) (case (sock-recv b2 1)
            ((recv-r bs b3) (case (sock-close b3) (unit (s-next (susp-time 10 (after (blen bs)))))))
            ((recv-closed b3) (case (sock-close b3) (unit (s-done 1))))
            ((recv-err m) (s-done 2))))
          (_ (case (sock-close b2) (unit (s-done 3))))))))))))
```

Two things in `reader` are not style. Both are measured lowering rules
(`records/concurrency.md` CN-05, CN-06), and you should see each refusal
once:

- Remove the `the` around the lambda. It still type-checks, and the compile
  refuses at the application site with `extern does not lower: higher-order
  application`. Closure conversion reads a stored lambda's arrow off the
  ascription, not off the field type the loader checked it against
  (`records/lenses/problems.md` PRB-137). Put it back.
- Replace `(after (blen bs))` with the lambda `after` returns, written inline.
  It refuses with `extern does not lower: lambda stays upper`: a lambda
  literal inside a stored lambda is not admitted to the closure sum
  (PRB-138). A continuation that builds the next one returns it from a def.
  Put it back.

Now the driver and the entry:

```
(declare run (=> (1 s Susp) Done))
(def run
  (lam (s)
    (case (susp-kind s)
      ((kind-read s2) (case (discharge s2 (c-in) 0)
        ((s-done n) (done n)) ((s-next s3) (run s3))
        ((s-fork a b) (case (run a) ((done x) (run b))))))
      ((kind-time at s2) (case (discharge s2 (c-in) at)
        ((s-done n) (done n)) ((s-next s3) (run s3))
        ((s-fork a b) (case (run a) ((done x) (run b)))))))))

(def compile-main (=> I64 I64)
  (lam (n)
    (case (socketpair unit)
      ((sp-err m) 1)
      ((sp-ok a b) (case (sock-send a (str->bytes "x"))
        ((send-r a2) (case (sock-close a2) (unit (case (run (reader b)) ((done n) n)))))
        ((send-err e) (case (sock-close b) (unit 2))))))))
```

`run` is a conformer in miniature with no wait in it: it hands a read `c-in`
and a time wait its own `at`. The real one waits first. Notice `Done`. Write
`(+ 1 (run (reader b)))` instead and the kernel refuses with `field binder
usage mismatch` on `b`: the argument of `+` is checked at quantity ω, so
everything consumed inside it is scaled to ω (CN-03). A linear consumer's
result reaches an unrestricted position only through a data wrapper you case
on, or as a quantity-1 argument. That is the one ergonomic wall in this
lesson, and `records/author-calls.md:753` is where you decide whether the
kernel relaxes it.

**Checkpoint.** `chirality run prog/samples/susp_reader.prog --entry
compile-main` exits 42. Then change `(after (blen bs))`'s arithmetic and
confirm the exit code follows: the time continuation really did receive the
`at` the driver gave it.

## 4. The fork

Create `prog/samples/susp_fork.prog`. Two socketpairs; the first read
continuation returns `s-fork` holding a read on the second socket and a time
wait, and the driver discharges both and adds their results. The key has it.
What to notice while writing it:

- `first` takes both readers, `(1 a Sock) (1 b Sock)`, and its continuation
  captures `b`. A stored continuation at quantity 1 may capture a linear
  handle; the field's quantity is what licenses the capture (CN-02). Mutant
  M4 below removes that quantity, and this program is what goes red.
- Every error arm has to close whichever sockets it still holds, and there
  are four of them in the entry. Count the parentheses; the first version in
  the key's history had one too many on `first`'s last line.

**Checkpoint.** Exits 42.

## 5. The judge

Copy `prog/gate-linear-record.chiral`'s shape; it is the pattern every native
judge follows. Rename its `glr-` prefix to `gs-`, its entry to
`gate-susp-main`, and replace the rows. The key's `prog/gate-susp.chiral` is
the finished form; read its header first, it is the contract with the phase.
What is yours to write:

Rows. A refuse row compiles a fixture blob as a child and searches its stderr
for a needle. An elf row runs a built sample and expects `ran exit 42`.

```
(cons (gs-refuse pre cc ls "P1" "a suspension dropped in a case arm is refused" gs-usage
        "every `k` field of Susp is quantity 1, so a position handed to an arm must be used there")
(cons (gs-refuse pre cc ls "P2" "a continuation applied to two wakes is refused" gs-usage
        "the continuation is a quantity-1 field: one wake, one run")
(cons (gs-refuse pre cc ls "P3" "a continuation type with a bare Sock domain is refused" gs-omega
        "a linear parameter of a stored arrow must be declared (1 x T)")
(cons (gs-elf pre ls "R1" "susp_reader: read on readiness, then a time wait, exits 42" "...")
(cons (gs-elf pre ls "R2" "susp_fork: a fork into a read and a time wait, both discharged, exits 42" "...")
```

The third argument of every row is its law, `pv-meaning`: the sentence you
wrote down before running anything that says why the observation must be
what it is. If you cannot write that sentence the row is not a row yet.

The `pre` argument is the one departure from the linear-record judge. Its
mutants edit the compiler and the fixtures import prelude alone, so one set of
blobs serves every mutant. Yours edit the module the fixtures import, so the
phase rebuilds every row over each mutant's scratch `lib/` and hands them in
under the mutant's label, `M1fx P1 …`, `M1elf R1 …`. `gs-rows` takes the
prefix, and a mutant row calls it with the mutant's label.

Mutants, each pinned on its whole red set. Yours will be measured, not
copied: run the phase with `(else "?")` as every pin, read the red sets it
prints, and then pin them. These are the measured ones, and why each set is
what it is:

| mutant | edit to `lib/runtime/susp.chiral` | red set | why that set and no other |
|---|---|---|---|
| M1 | `discharge` wakes a time wait with `0` instead of `now` | R1 R2 | both samples put the clock reading into their exit code |
| M2 | `discharge` wakes a read with `c-hup` whatever was observed | R1 | the reader branches on the condition; the fork sample never does. Exercise: make it, and re-pin |
| M3 | the time continuation's field loses its `1` | P2 | P2's only fault is applying that continuation twice, and it is now admitted |
| M4 | the read continuation's field loses its `1` | R2 | not P1, which `Susp`'s own `(1 s Sock)` still refuses; not P2, which applies a time continuation; R2, because a continuation stored at ω may no longer capture the second socket, and the kernel says `linear binder usage mismatch` on `first`'s `b` |

M4 is the one to sit with. The mutant removes the drop and double-use
protection from the read continuation, and what catches it is not a drop
fixture but the capture rule: a continuation that can run any number of
times cannot own a handle. That is the invariant the seam actually rests on,
and this is the mutant that proves the type carries it.

## 6. The phase

Copy `tools/test/linear-record.sh` to `tools/test/susp.sh` and change four
things: `FX` points at `samples/susp`, `MOD` is `runtime/susp.chiral`, a
`rows LIB PREFIX` function builds the three fixture blobs and the two sample
ELFs over a given `lib/` and prints their lines under a prefix, and `mutant`
calls `rows` over its scratch `lib/` after the edit. The four edits:

```
mutant M1 '((susp-time at k) (k now))' '((susp-time at k) (k 0))'
mutant M2 '((susp-read sk k) (k (woke cond sk)))' '((susp-read sk k) (k (woke (c-hup) sk)))'
mutant M3 '(susp-time (at I64)   (1 k (=> I64 Step)))' '(susp-time (at I64)   (k (=> I64 Step)))'
mutant M4 '(susp-read (1 s Sock) (1 k (=> (1 w Woke) Step)))' '(susp-read (1 s Sock) (k (=> (1 w Woke) Step)))'
```

`edit` refuses a needle that matches other than exactly once, so the spacing
in M3's needle is the module's own. The judge is built last with the promoted
binary, and every deadline is the judge's through `gj-run`; no `timeout` in
the shell.

**Checkpoint.** `bash tools/test/susp.sh` prints ten `ok` lines and
`susp: 10 passed, 0 failed`, in about seven seconds. One stray line,
`load: linear binder usage mismatch`, prints above the rows: that is M4's
rebuild of the fork sample refusing, on stderr, which the phase does not
capture. It is the kill, seen early.

## 7. Adopting it

Until this step the work is a lesson. After it, it is the tree's.

1. Add the phase line to `tools/test/run-tests.sh`, beside Phase 45's, at the
   next free number. The last registered on 2026-11-07 was 60, so
   `run_phase 61 "the await seam (lib/runtime/susp)" susp.sh`; check
   before you take it, another phase may have landed.
2. Run the suite. The sample sweep in Phase 2 and Phase 7 pick up the two
   `.prog` files on their own.
3. The ledger: a row under `Built: GATED, UNPROVEN` or `ENFORCED` in
   `docs/definitions/status-ledger.md`, with the mutant count and the one part
   no mutant reaches (M2 leaves R2 alone; `woke` is forgeable).
4. The record: a `CN` row in `records/concurrency.md` beside CN-07, with the
   phase number and the commit.
5. The roster: once `records/author-calls.md:752` is ruled, a row in
   `docs/arcs/concurrency-arc.md` for the seam, then `element-design` on it.
   The design will mostly be this document's section 1 with the forgeable
   `woke` named as a limit.

## Done

- `lib/runtime/susp.chiral` imported by two samples and the judge.
- The judge in a dispatched phase, four mutants killed on pinned red sets.
- A ledger row and a record row.
- Nothing in the module names a scheduler, a poll or a clock.

## What you learned, by the thing that taught it

- The kernel's usage accounting, from P1, P2 and the `Done` wrapper.
- Why a linear field licenses a capture, from M4.
- Why a refusal fixture has exactly one fault, from P2's first version.
- Two lowering rules you will carry into every continuation you write, from
  the reader.
- The judge pattern: a row is an observation beside a law, and a mutant is
  pinned on its whole red set.
