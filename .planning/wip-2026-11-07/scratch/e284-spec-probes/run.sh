#!/usr/bin/env bash
# run.sh LABEL LIBDIR
set -u
D=/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/e284-spec-probes
R=/workspace/chirality
export CHIRALITY_NO_CACHE=1
source $R/bin/chirality-resolve.sh
L=$2; cd $D
chirality_blob_file "$L:$R/prog" probe.prog > $1.pblob 2>$1.err || { echo "$1 resolve-fail"; exit; }
chirality_blob_file "$L:$R/prog" subject.prog > $1.sblob 2>>$1.err
( ulimit -s unlimited; $R/bin/chirality-bin < $1.pblob > $1.elf 2>>$1.err ); rc=$?
echo "$1 build rc=$rc elf=$(stat -c %s $1.elf)"
if [ -s $1.elf ]; then chmod +x $1.elf; ( ulimit -s unlimited; ./$1.elf < $1.sblob > $1.out 2>>$1.err ); echo "$1 run rc=$?"; awk -f judge.awk $1.out; fi
head -c 300 $1.err; echo
