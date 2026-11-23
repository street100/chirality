#!/usr/bin/env bash
# chirality-elf.sh -- is this file the ELF the compiler writes? (sourceable)
#
#   chirality_elf_check FILE
#     prints nothing and returns 0 when FILE carries what the compiler's one ELF
#     writer always writes; else prints the cause on one line and returns 1.
#
# A compile's verdict is its output, never its exit status alone. An empty
# executable runs as an empty shell script and exits 0, so a 0-byte compiler
# "accepts" everything; a truncated write exits 0 too (checker-core/CK72).
#
# What is checked is what `elf-file` (lib/lowering/x64/elf.chiral) guarantees
# for every program, and nothing it does not:
#   - at least 120 bytes: the 64-byte Ehdr and the one 56-byte Phdr;
#   - bytes 0-6: 7f 45 4c 46 (the magic), 02 (ELFCLASS64), 01 (ELFDATA2LSB),
#     01 (EV_CURRENT), the constant `e-ident`;
#   - p_filesz (offset 96, u64 LE) equal to the file's size: the one PT_LOAD
#     covers the whole file (p_offset 0, filesz = 120 + code), so a short or
#     padded write disagrees with its own header.
# Read with od, byte by byte, so the host's endianness never enters.

chirality_elf_check() {
  local f="$1" n b x fs=0 i=0
  [ -f "$f" ] || { echo "no output file"; return 1; }
  n="$(wc -c <"$f")"; n=$((n))
  [ "$n" -gt 0 ] || { echo "empty output (0 bytes)"; return 1; }
  [ "$n" -ge 120 ] || { echo "output is $n bytes, under the 120 of an ELF header and program header"; return 1; }
  b="$(od -An -tx1 -N7 "$f" | tr -d ' \n')"
  [ "$b" = "7f454c46020101" ] || { echo "output is not an ELF64 LSB image (first bytes $b)"; return 1; }
  for x in $(od -An -tu1 -j96 -N8 "$f"); do fs=$((fs + (x << (8 * i)))); i=$((i + 1)); done
  [ "$fs" -eq "$n" ] || { echo "output is $n bytes, its header's p_filesz says $fs"; return 1; }
  return 0
}

#   chirality_compile_said RC ELF ERR
#     for a caller that reads a compile's stderr as its verdict, empty meaning
#     admitted: prints ERR, then one line starting "no compile evidence: " when
#     the evidence for either verdict is missing, a nonzero RC with nothing in
#     ERR, or RC 0 without a well-formed ELF. So an empty result means RC 0 and
#     an ELF, never only a silent compiler. Removes ELF.
chirality_compile_said() {
  local rc="$1" elf="$2" err="$3" why
  cat "$err"
  if [ "$rc" -ne 0 ]; then
    [ -s "$err" ] || echo "no compile evidence: exit $rc, no message"
  elif ! why="$(chirality_elf_check "$elf")"; then
    echo "no compile evidence: exit 0, no ELF: $why"
  fi
  rm -f "$elf"
}
