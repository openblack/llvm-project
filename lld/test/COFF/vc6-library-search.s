# REQUIRES: x86
# RUN: rm -rf %t.dir && split-file %s %t.dir && cd %t.dir
# RUN: lld-link /machine:x86 /def:k.def /out:k.lib
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj main.s -o main.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj f1.s -o f1.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj g.s -o g.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj h.s -o h.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj dmain.s -o dmain.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj da.s -o da.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj db.s -o db.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj dc.s -o dc.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj dd.s -o dd.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj de.s -o de.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj emain.s -o emain.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj ex2.s -o ex2.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj edup1.s -o edup1.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj efrom1.s -o efrom1.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj edup2.s -o edup2.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj efrom2.s -o efrom2.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj fmain.s -o fmain.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj fl1.s -o fl1.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj fm1.s -o fm1.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj fd1.s -o fd1.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj fd2.s -o fd2.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj gmain.s -o gmain.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj gstart.s -o gstart.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj gl2.s -o gl2.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj ginc.s -o ginc.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj hmain.s -o hmain.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj ho2.s -o ho2.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj hcrt0.s -o hcrt0.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj hl2.s -o hl2.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj hl3.s -o hl3.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj hl4.s -o hl4.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj hl5.s -o hl5.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj imain.s -o imain.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj ia.s -o ia.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj ib.s -o ib.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj jb.s -o jb.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj is.s -o is.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj it.s -o it.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj ya.s -o ya.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj lmain.s -o lmain.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj ll0.s -o ll0.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj ld1.s -o ld1.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj le1.s -o le1.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj mmain.s -o mmain.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj mo2.s -o mo2.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj mstart.s -o mstart.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj ml2.s -o ml2.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj ml3.s -o ml3.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj nmain.s -o nmain.obj
# RUN: llvm-mc -triple=x86_64-windows-msvc -filetype=obj x64main.s -o x64main.obj
# RUN: llvm-mc -triple=x86_64-windows-msvc -filetype=obj x64f1.s -o x64f1.obj
# RUN: llvm-mc -triple=x86_64-windows-msvc -filetype=obj x64g.s -o x64g.obj
# RUN: llvm-mc -triple=x86_64-windows-msvc -filetype=obj x64h.s -o x64h.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj pmain.s -o pmain.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj pl1.s -o pl1.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj pl2.s -o pl2.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj pl3.s -o pl3.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj pl4.s -o pl4.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj pl5.s -o pl5.obj
# RUN: llvm-mc -triple=i686-windows-msvc -filetype=obj pl6.s -o pl6.obj

## On i386, archive members are loaded in vc6 link.exe's order, which decides
## where their code goes: objects first, then rounds of searches of the
## libraries in command-line order, each searching a library for the
## unresolved symbols in the order they were first referenced and appending
## what it loads, import thunks included. A symbol that only an earlier
## library defines waits for the next round. Each i386 layout below is the
## one link.exe 6.00.8447 produces.

# RUN: llvm-lib /out:s1.lib f1.obj
# RUN: llvm-lib /out:s2.lib g.obj h.obj

# RUN: lld-link /subsystem:console /safeseh:no /entry:main /out:a.exe \
# RUN:   /map:a.map main.obj s1.lib k.lib s2.lib
# RUN: FileCheck --check-prefix=A %s < a.map
# A:      Publics by Value
# A-EMPTY:
# A-NEXT: 0001:{{[0-9a-f]+}} _main {{[0-9a-f]+}} main.obj
# A-NEXT: 0001:{{[0-9a-f]+}} _f1 {{[0-9a-f]+}} s1:f1.obj
# A-NEXT: 0001:{{[0-9a-f]+}} _GetTickCount@0 {{[0-9a-f]+}} k:kernel32.dll
# A-NEXT: 0001:{{[0-9a-f]+}} _g {{[0-9a-f]+}} s2:g.obj
# A-NEXT: 0001:{{[0-9a-f]+}} _h {{[0-9a-f]+}} s2:h.obj
# A-NEXT: 0001:{{[0-9a-f]+}} _Beep@8 {{[0-9a-f]+}} k:kernel32.dll
# A-NEXT: 0001:{{[0-9a-f]+}} _Sleep@4 {{[0-9a-f]+}} k:kernel32.dll
# A-NEXT: 0002:

# RUN: lld-link /subsystem:console /safeseh:no /entry:main /out:b.exe \
# RUN:   /map:b.map main.obj s2.lib s1.lib k.lib
# RUN: FileCheck --check-prefix=B %s < b.map
# B:      Publics by Value
# B-EMPTY:
# B-NEXT: 0001:{{[0-9a-f]+}} _main {{[0-9a-f]+}} main.obj
# B-NEXT: 0001:{{[0-9a-f]+}} _g {{[0-9a-f]+}} s2:g.obj
# B-NEXT: 0001:{{[0-9a-f]+}} _f1 {{[0-9a-f]+}} s1:f1.obj
# B-NEXT: 0001:{{[0-9a-f]+}} _Beep@8 {{[0-9a-f]+}} k:kernel32.dll
# B-NEXT: 0001:{{[0-9a-f]+}} _GetTickCount@0 {{[0-9a-f]+}} k:kernel32.dll
# B-NEXT: 0001:{{[0-9a-f]+}} _h {{[0-9a-f]+}} s2:h.obj
# B-NEXT: 0001:{{[0-9a-f]+}} _Sleep@4 {{[0-9a-f]+}} k:kernel32.dll
# B-NEXT: 0002:

## The objects come first wherever they are on the command line.
# RUN: lld-link /subsystem:console /safeseh:no /entry:main /out:c.exe \
# RUN:   /map:c.map s2.lib k.lib main.obj s1.lib
# RUN: FileCheck --check-prefix=C %s < c.map
# C:      Publics by Value
# C-EMPTY:
# C-NEXT: 0001:{{[0-9a-f]+}} _main {{[0-9a-f]+}} main.obj
# C-NEXT: 0001:{{[0-9a-f]+}} _g {{[0-9a-f]+}} s2:g.obj
# C-NEXT: 0001:{{[0-9a-f]+}} _Beep@8 {{[0-9a-f]+}} k:kernel32.dll
# C-NEXT: 0001:{{[0-9a-f]+}} _f1 {{[0-9a-f]+}} s1:f1.obj
# C-NEXT: 0001:{{[0-9a-f]+}} _h {{[0-9a-f]+}} s2:h.obj
# C-NEXT: 0001:{{[0-9a-f]+}} _GetTickCount@0 {{[0-9a-f]+}} k:kernel32.dll
# C-NEXT: 0001:{{[0-9a-f]+}} _Sleep@4 {{[0-9a-f]+}} k:kernel32.dll
# C-NEXT: 0002:

## A library is searched in reference order, not member or name order, and
## what a member it loads references is searched for in it before moving on.
# RUN: llvm-lib /out:d.lib de.obj dd.obj dc.obj db.obj da.obj
# RUN: lld-link /subsystem:console /safeseh:no /entry:dmain /out:d.exe \
# RUN:   /map:d.map dmain.obj d.lib
# RUN: FileCheck --check-prefix=D %s < d.map
# D:      Publics by Value
# D-EMPTY:
# D-NEXT: 0001:{{[0-9a-f]+}} _dmain {{[0-9a-f]+}} dmain.obj
# D-NEXT: 0001:{{[0-9a-f]+}} _a {{[0-9a-f]+}} d:da.obj
# D-NEXT: 0001:{{[0-9a-f]+}} _c {{[0-9a-f]+}} d:dc.obj
# D-NEXT: 0001:{{[0-9a-f]+}} _e {{[0-9a-f]+}} d:de.obj
# D-NEXT: 0001:{{[0-9a-f]+}} _b {{[0-9a-f]+}} d:db.obj
# D-NEXT: 0001:{{[0-9a-f]+}} _d {{[0-9a-f]+}} d:dd.obj
# D-EMPTY:

## A symbol that two libraries define comes from the one being searched when
## it is wanted, not from the one read first.
# RUN: llvm-lib /out:e1.lib edup1.obj efrom1.obj
# RUN: llvm-lib /out:e2.lib ex2.obj edup2.obj efrom2.obj
# RUN: lld-link /subsystem:console /safeseh:no /entry:emain /out:e.exe \
# RUN:   /map:e.map emain.obj e1.lib e2.lib
# RUN: FileCheck --check-prefix=E %s < e.map
# E:      Publics by Value
# E-EMPTY:
# E-NEXT: 0001:{{[0-9a-f]+}} _emain {{[0-9a-f]+}} emain.obj
# E-NEXT: 0001:{{[0-9a-f]+}} _x2 {{[0-9a-f]+}} e2:ex2.obj
# E-NEXT: 0001:{{[0-9a-f]+}} _dup {{[0-9a-f]+}} e2:edup2.obj
# E-NEXT: 0001:{{[0-9a-f]+}} _fromL2 {{[0-9a-f]+}} e2:efrom2.obj
# E-EMPTY:

## A /defaultlib named by a loaded member goes at the end of the library list
## and is searched in the same round.
# RUN: llvm-lib /out:fl.lib fl1.obj
# RUN: llvm-lib /out:fm.lib fm1.obj
# RUN: llvm-lib /out:fd.lib fd1.obj fd2.obj
# RUN: lld-link /subsystem:console /safeseh:no /entry:fmain /out:f.exe \
# RUN:   /map:f.map fmain.obj fl.lib fm.lib
# RUN: FileCheck --check-prefix=F %s < f.map
# F:      Publics by Value
# F-EMPTY:
# F-NEXT: 0001:{{[0-9a-f]+}} _fmain {{[0-9a-f]+}} fmain.obj
# F-NEXT: 0001:{{[0-9a-f]+}} _l1 {{[0-9a-f]+}} fl:fl1.obj
# F-NEXT: 0001:{{[0-9a-f]+}} _m1 {{[0-9a-f]+}} fm:fm1.obj
# F-NEXT: 0001:{{[0-9a-f]+}} _d1 {{[0-9a-f]+}} fd:fd1.obj
# F-NEXT: 0001:{{[0-9a-f]+}} _d2 {{[0-9a-f]+}} fd:fd2.obj
# F-EMPTY:

## A /defaultlib given on the command line is searched after the command
## line's libraries and before those that objects name.
# RUN: llvm-lib /out:ll.lib ll0.obj
# RUN: llvm-lib /out:ld.lib ld1.obj
# RUN: llvm-lib /out:le.lib le1.obj
# RUN: lld-link /subsystem:console /safeseh:no /entry:lmain /out:l.exe \
# RUN:   /map:l.map /defaultlib:le.lib lmain.obj ll.lib
# RUN: FileCheck --check-prefix=L %s < l.map
# L:      Publics by Value
# L-EMPTY:
# L-NEXT: 0001:{{[0-9a-f]+}} _lmain {{[0-9a-f]+}} lmain.obj
# L-NEXT: 0001:{{[0-9a-f]+}} _le1 {{[0-9a-f]+}} le:le1.obj
# L-NEXT: 0001:{{[0-9a-f]+}} _ld1 {{[0-9a-f]+}} ld:ld1.obj
# L-EMPTY:

## /include and /entry symbols are referenced before any object's.
# RUN: llvm-lib /out:g.lib gstart.obj gl2.obj ginc.obj
# RUN: lld-link /subsystem:console /safeseh:no /entry:start /include:_inc \
# RUN:   /out:g.exe /map:g.map gmain.obj g.lib
# RUN: FileCheck --check-prefix=G %s < g.map
# G:      Publics by Value
# G-EMPTY:
# G-NEXT: 0001:{{[0-9a-f]+}} _gmain {{[0-9a-f]+}} gmain.obj
# G-NEXT: 0001:{{[0-9a-f]+}} _inc {{[0-9a-f]+}} g:ginc.obj
# G-NEXT: 0001:{{[0-9a-f]+}} _start {{[0-9a-f]+}} g:gstart.obj
# G-NEXT: 0001:{{[0-9a-f]+}} _gl2 {{[0-9a-f]+}} g:gl2.obj
# G-EMPTY:

## An entry point inferred from WinMain is referenced after the objects'
## symbols, before those of the members loaded.
# RUN: llvm-lib /out:h.lib hcrt0.obj hl2.obj hl3.obj hl4.obj hl5.obj
# RUN: lld-link /subsystem:windows /safeseh:no /out:h.exe /map:h.map \
# RUN:   hmain.obj ho2.obj h.lib
# RUN: FileCheck --check-prefix=H %s < h.map
# H:      Publics by Value
# H-EMPTY:
# H-NEXT: 0001:{{[0-9a-f]+}} _WinMain@16 {{[0-9a-f]+}} hmain.obj
# H-NEXT: 0001:{{[0-9a-f]+}} _o2f {{[0-9a-f]+}} ho2.obj
# H-NEXT: 0001:{{[0-9a-f]+}} _hl2 {{[0-9a-f]+}} h:hl2.obj
# H-NEXT: 0001:{{[0-9a-f]+}} _hl3 {{[0-9a-f]+}} h:hl3.obj
# H-NEXT: 0001:{{[0-9a-f]+}} _WinMainCRTStartup {{[0-9a-f]+}} h:hcrt0.obj
# H-NEXT: 0001:{{[0-9a-f]+}} _hl5 {{[0-9a-f]+}} h:hl5.obj
# H-NEXT: 0001:{{[0-9a-f]+}} _hl4 {{[0-9a-f]+}} h:hl4.obj
# H-EMPTY:

## So is an entry point named by an object's /entry, even one read before
## other objects.
# RUN: llvm-lib /out:m.lib mstart.obj ml2.obj ml3.obj
# RUN: lld-link /subsystem:console /safeseh:no /out:m.exe /map:m.map \
# RUN:   mmain.obj mo2.obj m.lib
# RUN: FileCheck --check-prefix=M %s < m.map
# M:      Publics by Value
# M-EMPTY:
# M-NEXT: 0001:{{[0-9a-f]+}} _mmain {{[0-9a-f]+}} mmain.obj
# M-NEXT: 0001:{{[0-9a-f]+}} _mo2 {{[0-9a-f]+}} mo2.obj
# M-NEXT: 0001:{{[0-9a-f]+}} _ml2 {{[0-9a-f]+}} m:ml2.obj
# M-NEXT: 0001:{{[0-9a-f]+}} _ml3 {{[0-9a-f]+}} m:ml3.obj
# M-NEXT: 0001:{{[0-9a-f]+}} _mstart {{[0-9a-f]+}} m:mstart.obj
# M-EMPTY:

## A library is searched again only if objects have added names to the symbol
## table since its last search, and one that joins the list counts as searched
## when the search was last at the end of the list. So ik.lib, which b's member
## names the second time round, is never searched for s: s was unresolved
## before it joined and nothing has added a name since.
# RUN: llvm-lib /out:il1.lib ib.obj
# RUN: llvm-lib /out:il2.lib ia.obj
# RUN: llvm-lib /out:ik.lib is.obj it.obj
# RUN: lld-link /subsystem:console /safeseh:no /entry:imain /force:unresolved \
# RUN:   /out:i.exe /map:i.map imain.obj il1.lib il2.lib 2>&1 \
# RUN:   | FileCheck --check-prefix=I-WARN %s
# RUN: FileCheck --check-prefix=I %s < i.map
# I-WARN: undefined symbol: _s
# I:      Publics by Value
# I-EMPTY:
# I-NEXT: 0000:00000000 _s {{.*}} <absolute>
# I-NEXT: 0001:{{[0-9a-f]+}} _imain {{[0-9a-f]+}} imain.obj
# I-NEXT: 0001:{{[0-9a-f]+}} _a {{[0-9a-f]+}} il2:ia.obj
# I-NEXT: 0001:{{[0-9a-f]+}} _b {{[0-9a-f]+}} il1:ib.obj
# I-EMPTY:

## If b's member also references t, a new name, ik.lib is searched, and for s
## as well.
# RUN: llvm-lib /out:jl1.lib jb.obj
# RUN: lld-link /subsystem:console /safeseh:no /entry:imain /out:j.exe \
# RUN:   /map:j.map imain.obj jl1.lib il2.lib
# RUN: FileCheck --check-prefix=J %s < j.map
# J:      Publics by Value
# J-EMPTY:
# J-NEXT: 0001:{{[0-9a-f]+}} _imain {{[0-9a-f]+}} imain.obj
# J-NEXT: 0001:{{[0-9a-f]+}} _a {{[0-9a-f]+}} il2:ia.obj
# J-NEXT: 0001:{{[0-9a-f]+}} _b {{[0-9a-f]+}} jl1:jb.obj
# J-NEXT: 0001:{{[0-9a-f]+}} _s {{[0-9a-f]+}} ik:is.obj
# J-NEXT: 0001:{{[0-9a-f]+}} _t {{[0-9a-f]+}} ik:it.obj
# J-EMPTY:

## Exports are referenced by an export object that link.exe makes after the
## search, in name order, and the object's own names make every library due
## again, so with one ik.lib is searched for s after all.
# RUN: lld-link /subsystem:console /safeseh:no /entry:imain /export:imain \
# RUN:   /noimplib /out:ie.exe /map:ie.map imain.obj il1.lib il2.lib
# RUN: FileCheck --check-prefix=IE %s < ie.map
# IE:      Publics by Value
# IE-EMPTY:
# IE-NEXT: 0001:{{[0-9a-f]+}} _imain {{[0-9a-f]+}} imain.obj
# IE-NEXT: 0001:{{[0-9a-f]+}} _a {{[0-9a-f]+}} il2:ia.obj
# IE-NEXT: 0001:{{[0-9a-f]+}} _b {{[0-9a-f]+}} il1:ib.obj
# IE-NEXT: 0001:{{[0-9a-f]+}} _s {{[0-9a-f]+}} ik:is.obj
# IE-EMPTY:

# RUN: llvm-lib /out:p.lib pl1.obj pl2.obj pl3.obj pl4.obj pl5.obj pl6.obj
# RUN: lld-link /subsystem:console /safeseh:no /entry:pmain /export:pl5 \
# RUN:   /export:pl1 /noimplib /out:p.exe /map:p.map pmain.obj p.lib
# RUN: FileCheck --check-prefix=P %s < p.map
# P:      Publics by Value
# P-EMPTY:
# P-NEXT: 0001:{{[0-9a-f]+}} _pmain {{[0-9a-f]+}} pmain.obj
# P-NEXT: 0001:{{[0-9a-f]+}} _pl2 {{[0-9a-f]+}} p:pl2.obj
# P-NEXT: 0001:{{[0-9a-f]+}} _pl1 {{[0-9a-f]+}} p:pl1.obj
# P-NEXT: 0001:{{[0-9a-f]+}} _pl4 {{[0-9a-f]+}} p:pl4.obj
# P-NEXT: 0001:{{[0-9a-f]+}} _pl5 {{[0-9a-f]+}} p:pl5.obj
# P-NEXT: 0001:{{[0-9a-f]+}} _pl6 {{[0-9a-f]+}} p:pl6.obj
# P-EMPTY:

## Loading an import member also loads the import descriptor objects, whose
## references are new names: here they get ik.lib searched for s.
# RUN: llvm-lib /out:yl2.lib ya.obj
# RUN: lld-link /subsystem:console /safeseh:no /entry:imain /out:y.exe \
# RUN:   /map:y.map imain.obj il1.lib k.lib yl2.lib
# RUN: FileCheck --check-prefix=Y %s < y.map
# Y:      Publics by Value
# Y-EMPTY:
# Y-NEXT: 0001:{{[0-9a-f]+}} _imain {{[0-9a-f]+}} imain.obj
# Y-NEXT: 0001:{{[0-9a-f]+}} _a {{[0-9a-f]+}} yl2:ya.obj
# Y-NEXT: 0001:{{[0-9a-f]+}} _b {{[0-9a-f]+}} il1:ib.obj
# Y-NEXT: 0001:{{[0-9a-f]+}} _Beep@8 {{[0-9a-f]+}} k:kernel32.dll
# Y-NEXT: 0001:{{[0-9a-f]+}} _s {{[0-9a-f]+}} ik:is.obj
# Y-NEXT: 0002:

## An __imp_ reference is not resolved by loading a library member that
## defines the plain symbol.
# RUN: not lld-link /subsystem:console /safeseh:no /entry:nmain /out:n.exe \
# RUN:   nmain.obj s1.lib 2>&1 | FileCheck --check-prefix=N %s
# N: undefined symbol: __declspec(dllimport) _f1

## Other machines keep lld's own order, even with a library ahead of the
## objects and no /machine.
# RUN: lld-link /machine:x64 /def:k64.def /out:k64.lib
# RUN: llvm-lib /out:x64s1.lib x64f1.obj
# RUN: llvm-lib /out:x64s2.lib x64g.obj x64h.obj
# RUN: lld-link /subsystem:console /entry:main /out:x.exe /map:x.map \
# RUN:   x64s2.lib x64main.obj x64s1.lib k64.lib
# RUN: FileCheck --check-prefix=X %s < x.map
# X:      Publics by Value
# X-EMPTY:
# X-NEXT: 0001:{{[0-9a-f]+}} main {{[0-9a-f]+}} x64main.obj
# X-NEXT: 0001:{{[0-9a-f]+}} g {{[0-9a-f]+}} x64s2:x64g.obj
# X-NEXT: 0001:{{[0-9a-f]+}} f1 {{[0-9a-f]+}} x64s1:x64f1.obj
# X-NEXT: 0001:{{[0-9a-f]+}} h {{[0-9a-f]+}} x64s2:x64h.obj
# X-NEXT: 0001:{{[0-9a-f]+}} Beep {{[0-9a-f]+}} k64:kernel32.dll
# X-NEXT: 0001:{{[0-9a-f]+}} GetTickCount {{[0-9a-f]+}} k64:kernel32.dll
# X-NEXT: 0001:{{[0-9a-f]+}} Sleep {{[0-9a-f]+}} k64:kernel32.dll
# X-NEXT: 0002:

#--- k.def
LIBRARY kernel32.dll
EXPORTS
  _Beep@8
  _GetTickCount@0
  _Sleep@4

#--- main.s
	.globl	_main
_main:
	calll	_f1
	calll	_g
	retl
#--- f1.s
	.globl	_f1
_f1:
	calll	_GetTickCount@0
	calll	_h
	retl
#--- g.s
	.globl	_g
_g:
	calll	_Beep@8
	retl
#--- h.s
	.globl	_h
_h:
	calll	_Sleep@4
	retl

#--- dmain.s
	.globl	_dmain
_dmain:
	calll	_a
	calll	_c
	calll	_e
	retl
#--- da.s
	.globl	_a
_a:
	calll	_b
	retl
#--- db.s
	.globl	_b
_b:
	retl
#--- dc.s
	.globl	_c
_c:
	calll	_d
	retl
#--- dd.s
	.globl	_d
_d:
	retl
#--- de.s
	.globl	_e
_e:
	retl

#--- emain.s
	.globl	_emain
_emain:
	calll	_x2
	retl
#--- ex2.s
	.globl	_x2
_x2:
	calll	_dup
	retl
#--- edup1.s
	.globl	_dup
_dup:
	calll	_fromL1
	retl
#--- efrom1.s
	.globl	_fromL1
_fromL1:
	retl
#--- edup2.s
	.globl	_dup
_dup:
	calll	_fromL2
	retl
#--- efrom2.s
	.globl	_fromL2
_fromL2:
	retl

#--- fmain.s
	.globl	_fmain
_fmain:
	calll	_l1
	calll	_m1
	retl
#--- fl1.s
	.section	.drectve,"yn"
	.ascii	" -defaultlib:fd.lib"
	.text
	.globl	_l1
_l1:
	calll	_d1
	retl
#--- fm1.s
	.globl	_m1
_m1:
	calll	_d2
	retl
#--- fd1.s
	.globl	_d1
_d1:
	retl
#--- fd2.s
	.globl	_d2
_d2:
	retl

#--- gmain.s
	.globl	_gmain
_gmain:
	calll	_gl2
	retl
#--- gstart.s
	.globl	_start
_start:
	calll	_gmain
	retl
#--- gl2.s
	.globl	_gl2
_gl2:
	retl
#--- ginc.s
	.globl	_inc
_inc:
	retl

#--- hmain.s
	.globl	_WinMain@16
_WinMain@16:
	calll	_hl2
	retl
#--- ho2.s
	.globl	_o2f
_o2f:
	calll	_hl3
	retl
#--- hcrt0.s
	.globl	_WinMainCRTStartup
_WinMainCRTStartup:
	calll	_WinMain@16
	calll	_hl4
	retl
#--- hl2.s
	.globl	_hl2
_hl2:
	calll	_hl5
	retl
#--- hl3.s
	.globl	_hl3
_hl3:
	retl
#--- hl4.s
	.globl	_hl4
_hl4:
	retl
#--- hl5.s
	.globl	_hl5
_hl5:
	retl

#--- imain.s
	.globl	_imain
_imain:
	calll	_a
	calll	_s
	retl
#--- ia.s
	.globl	_a
_a:
	calll	_b
	retl
#--- ib.s
	.section	.drectve,"yn"
	.ascii	" -defaultlib:ik.lib"
	.text
	.globl	_b
_b:
	retl
#--- jb.s
	.section	.drectve,"yn"
	.ascii	" -defaultlib:ik.lib"
	.text
	.globl	_b
_b:
	calll	_t
	retl
#--- is.s
	.globl	_s
_s:
	retl
#--- it.s
	.globl	_t
_t:
	retl

#--- ya.s
	.globl	_a
_a:
	calll	_b
	calll	_Beep@8
	retl

#--- lmain.s
	.section	.drectve,"yn"
	.ascii	" -defaultlib:ld.lib"
	.text
	.globl	_lmain
_lmain:
	calll	_ld1
	calll	_le1
	retl
#--- ll0.s
	.globl	_ll0
_ll0:
	retl
#--- ld1.s
	.globl	_ld1
_ld1:
	retl
#--- le1.s
	.globl	_le1
_le1:
	retl

#--- mmain.s
	.section	.drectve,"yn"
	.ascii	" -entry:mstart"
	.text
	.globl	_mmain
_mmain:
	calll	_ml2
	retl
#--- mo2.s
	.globl	_mo2
_mo2:
	calll	_ml3
	retl
#--- mstart.s
	.globl	_mstart
_mstart:
	calll	_mmain
	retl
#--- ml2.s
	.globl	_ml2
_ml2:
	retl
#--- ml3.s
	.globl	_ml3
_ml3:
	retl

#--- nmain.s
	.globl	_nmain
_nmain:
	calll	*__imp__f1
	retl

#--- k64.def
LIBRARY kernel32.dll
EXPORTS
  Beep
  GetTickCount
  Sleep
#--- x64main.s
	.globl	main
main:
	callq	f1
	callq	g
	retq
#--- x64f1.s
	.globl	f1
f1:
	callq	GetTickCount
	callq	h
	retq
#--- x64g.s
	.globl	g
g:
	callq	Beep
	retq
#--- x64h.s
	.globl	h
h:
	callq	Sleep
	retq

#--- pmain.s
	.section	.drectve,"yn"
	.ascii	" -export:_pl6 -export:_pl4"
	.text
	.globl	_pmain
_pmain:
	calll	_pl2
	retl
#--- pl1.s
	.globl	_pl1
_pl1:
	retl
#--- pl2.s
	.globl	_pl2
_pl2:
	retl
#--- pl3.s
	.globl	_pl3
_pl3:
	retl
#--- pl4.s
	.globl	_pl4
_pl4:
	retl
#--- pl5.s
	.globl	_pl5
_pl5:
	retl
#--- pl6.s
	.globl	_pl6
_pl6:
	retl
