# REQUIRES: x86

## vc6 link.exe resolves a mix of "any" and "largest" copies of a comdat by the
## leader's own selection: a "largest" copy always replaces an "any" leader,
## even a bigger one, while a "largest" leader is only replaced by a bigger
## copy. The copy that wins keeps its own selection. Elsewhere, lld-link merges
## the two as "largest".

# RUN: rm -rf %t && split-file %s %t && cd %t
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj any3.s -o any3.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj largest2.s -o largest2.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj largest1.s -o largest1.obj
# RUN: llvm-mc -triple=x86_64-windows-msvc -filetype=obj any3.s -o any3.x64.obj
# RUN: llvm-mc -triple=x86_64-windows-msvc -filetype=obj largest2.s -o largest2.x64.obj

## A "largest" copy replaces a bigger "any" leader. With /opt:noref, the old
## copy and its associative section are dropped as well.
# RUN: lld-link /dll /noentry /nodefaultlib /safeseh:no /include:_vt /out:a.dll any3.obj largest2.obj
# RUN: llvm-objdump -s -j .rdata a.dll | FileCheck --check-prefix=LARGEST2 %s
# RUN: lld-link /dll /noentry /nodefaultlib /safeseh:no /include:_vt /opt:noref /out:a.dll any3.obj largest2.obj
# RUN: llvm-objdump -s -j .rdata a.dll | FileCheck --check-prefix=LARGEST2 %s
# LARGEST2:      Contents of section .rdata:
# LARGEST2-NEXT: 10001000 bbbbbbbb bbbbbbbb ........
# LARGEST2-EMPTY:

## A "largest" leader is only replaced by a bigger copy, here an "any" one,
## which a later "largest" copy then replaces even though it is smaller.
# RUN: lld-link /dll /noentry /nodefaultlib /safeseh:no /include:_vt /out:a.dll largest2.obj any3.obj largest1.obj
# RUN: llvm-objdump -s -j .rdata a.dll | FileCheck --check-prefix=LARGEST1 %s
# LARGEST1:      Contents of section .rdata:
# LARGEST1-NEXT: 10001000 cccccccc ....
# LARGEST1-EMPTY:

## Other machines keep the bigger copy.
# RUN: lld-link /dll /noentry /nodefaultlib /include:_vt /out:a.dll any3.x64.obj largest2.x64.obj
# RUN: llvm-objdump -s -j .rdata a.dll | FileCheck --check-prefix=ANY3 %s
# ANY3:      Contents of section .rdata:
# ANY3-NEXT: 180001000 aaaaaaaa aaaaaaaa aaaaaaaa eeeeeeee ................
# ANY3-EMPTY:

#--- any3.s
        .section .rdata,"dr",discard,_vt
        .globl _vt
_vt:
        .long 0xaaaaaaaa, 0xaaaaaaaa, 0xaaaaaaaa
        .section .rdata$a,"dr",associative,_vt
        .long 0xeeeeeeee

#--- largest2.s
        .section .rdata,"dr",largest,_vt
        .globl _vt
_vt:
        .long 0xbbbbbbbb, 0xbbbbbbbb

#--- largest1.s
        .section .rdata,"dr",largest,_vt
        .globl _vt
_vt:
        .long 0xcccccccc
