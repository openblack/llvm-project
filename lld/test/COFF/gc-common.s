# REQUIRES: x86

# Like vc6 link.exe, /opt:ref keeps a common only if something live refers to
# it: one only a discarded COMDAT uses, or one nothing uses, takes no space
# (.bss is merged into .data).

# RUN: llvm-mc -triple=i686-windows-msvc %s -filetype=obj -o %t.obj
# RUN: lld-link -entry:main -subsystem:console -safeseh:no -opt:ref \
# RUN:   -out:%t.ref.exe %t.obj
# RUN: llvm-readobj -S %t.ref.exe | FileCheck --check-prefix=REF %s
# RUN: lld-link -entry:main -subsystem:console -safeseh:no -opt:noref \
# RUN:   -out:%t.noref.exe %t.obj
# RUN: llvm-readobj -S %t.noref.exe | FileCheck --check-prefix=NOREF %s

# REF:      Name: .data
# REF-NEXT: VirtualSize: 0x4

# NOREF:      Name: .data
# NOREF-NEXT: VirtualSize: 0xC

        .text
        .globl  _main
_main:
        movl    _used_common, %eax
        retl

        .section .text,"xr",one_only,_dead_function
        .globl  _dead_function
_dead_function:
        movl    _dead_only_common, %eax
        retl

        .comm   _used_common, 4
        .comm   _dead_only_common, 4
        .comm   _never_referenced, 4
