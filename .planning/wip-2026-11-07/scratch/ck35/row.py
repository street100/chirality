p='/workspace/chirality/records/author-calls.md'
L=open(p).read().split('\n')
old=L[755]
assert old.startswith('| `unreviewed` | **Whether a `(type 0)` binder is unrestricted by default'), old[:80]
name='**Whether a `(type 0)` binder is unrestricted by default with a linear-capable form opt-in, or linear-capable by default with unrestricted opt-in as Rust\'s `Copy` does it**'
assert name in old
body_old=old.split(name+' · ',1)[1]
body_old, ref_old = body_old.rsplit(' | ',1)
ref_old=ref_old.rstrip(' |')
new=('| `dissolved` | '+name+' · **Dissolved 2026-11-07 by derivation under `.planning/protocol/reconcile.md`: [[decisions/decision-universe-quantity-default]], `draft` until its check run.** '
 '(a) survives: `(type 0)` is the unrestricted universe, and a variable that may stand for a linear type is written `(type1 0)`. '
 '**Seven options.** (b), linear-capable by default with `(typew 0)`, is out by P4 at its stated condition (`PRINCIPLES.md:139-141`): its mark lands on 87 of 93 signatures and 14 of 15 data types and buys no safety, since both arms refuse the same programs once written. Its one written reason, Rust\'s `Copy`, is unpinned, and it would make the universe the one quantity site that writes ω, where the binder, the let and the arrow `:538` ruled leave ω unwritten. '
 'Inference from the body is out by P2 (`PRINCIPLES.md:61-62`) and cannot type the externs `halt` and `exit`. Inference for a `def` with a written form for an `extern` is out by regularity and by GHC\'s practice, `AUGGHCLIN:65-66` (FD-65). No default is out by P4. A split default between signatures and `data` is out by regularity. An opt-in check is out by P1 and E164 (`docs/elements/ledger.md:312`). '
 'G2, the quantity on the binder, and quantity polymorphism each leave the default question as it is. '
 '**Measured 2026-11-07 at `cf5d0522`** by `git grep -l -E \'\\(type [0-9]+\\)\' HEAD -- lib prog` and a reader over `git show HEAD:<file>`: 129 type binders, 93 signatures, 87 binding the variable or a data type over it at ω, 15 parametric data types with 14 holding a parameter at ω, and 22 `halt` and `exit` sites at 8 linear data types (`git grep -n -E \'\\((halt|exit) [A-Za-z(]\' HEAD -- lib prog`). Every figure matches the design. '
 'For a def that never mentions linearity, (b) reads it linear-safe in its body and (a) reads it unrestricted and keeps it safe at its callers, so neither default leaves a hole. '
 '**In plain words.** A type variable is about to say whether it may stand for a file handle or another use-once value. One spelling stays the plain `(type 0)`. If plain means copyable values only, two functions in the tree change, `halt` and `exit`, written `(type1 0)`, and nothing else does. If plain means a value that may be use-once, 87 of the 93 generic functions and 14 of the 15 generic data types, lists, options and pairs among them, must be re-marked `(typew 0)` though none of them ever holds a handle, and the mark protects nothing, because both choices refuse the same programs. Every other unmarked quantity in the language already means copyable. '
 '**Recommended:** plain `(type 0)` is copyable, and the linear-capable variable is `(type1 0)`. The veto is yours, the spelling included, since `:538` ruled the arrow alone. '
 '· *The row as it stood before the reconcile:* '+body_old+' | '+ref_old+'; [[decisions/decision-universe-quantity-default]] |')
L[755]=new
open(p,'w').write('\n'.join(L))
print(new[:300]); print('...'); print(new[-400:])
