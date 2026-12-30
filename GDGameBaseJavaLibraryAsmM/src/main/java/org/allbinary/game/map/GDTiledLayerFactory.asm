;
; AllBinary Open License Version 1
; Copyright (c) 2025 AllBinary
;
; By agreeing to this license you and any business entity you represent are
; legally bound to the AllBinary Open License Version 1 legal agreement.
;
; You may obtain the AllBinary Open License Version 1 legal agreement from
; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;
; Created By: Travis Berthelot
;
; Generated Code Do Not Modify
; jpackage org.allbinary.game.map

; jclass GDTiledLayerFactory extends Object implements AllBinaryTiledLayerFactoryInterface
; jfield GDTiledLayerFactory tileLayer map tileSetImage debugColor useAsMiniAllBinaryTiledLayerLateInit
; jreflect GDTiledLayerFactory tileLayer:18:TileLayer map:18:TiledMap tileSetImage:18:Image debugColor:18:BasicColor useAsMiniAllBinaryTiledLayerLateInit:2:AllBinaryTiledLayer
; jfref GDTiledLayerFactory tileLayer:TileLayer map:TiledMap tileSetImage:Image debugColor:BasicColor useAsMiniAllBinaryTiledLayerLateInit:AllBinaryTiledLayer
section .data
g_GDTiledLayerFactory__sinit: dq 0
section .text
f_GDTiledLayerFactory__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDTiledLayerFactory__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDTiledLayerFactory__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    call f_Object__clinit ; jsig >I
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDTiledLayerFactory__initFields: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDTiledLayerFactory__init_5: ; jsig IIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 48
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+48]
    mov [rbp-16], rax
    mov rax, [rbp+40]
    mov [rbp-24], rax
    mov rax, [rbp+32]
    mov [rbp-32], rax
    mov rax, [rbp+24]
    mov [rbp-40], rax
    mov rax, [rbp+16]
    mov [rbp-48], rax
    push qword [rbp+56]
    call f_Object__init_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+56]
    call f_GDTiledLayerFactory__initFields ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+56]
    push qword [rbp-16]
    call f_GDTiledLayerFactory__uset_tileLayer ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp-32]
    call f_GDTiledLayerFactory__uset_map ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp-40]
    call f_GDTiledLayerFactory__uset_tileSetImage ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp-48]
    call f_GDTiledLayerFactory__uset_debugColor ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDTiledLayerFactory__new_5: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDTiledLayerFactory__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDTiledLayerFactory
    push jsize_GDTiledLayerFactory
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+48]
    push qword [rbp+40]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDTiledLayerFactory__init_5 ; jsig IIIIII>I
    add rsp, 48
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDTiledLayerFactory__m_getInstance_2__pOO__xRaceTrackInfo_RaceTrackData: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 24
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    call f_SmallIntegerSingletonFactory__s_getInstance_0 ; jsig >I
    push rax
    push -1
    call f_jm_getAt_1__hI ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+32]
    call f_GDTiledLayerFactory__uget_map ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDTiledLayerFactory__uget_map ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getHeight_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDTiledLayerFactory__uget_tileSetImage ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDTiledLayerFactory__uget_map ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getTileWidth_0 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    call f_GDTiledLayerFactory__uget_map ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getTileHeight_0 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    call f_TiledLayer__new_5 ; jsig IIIII>I
    add rsp, 40
    push rax
    push qword [rbp+32]
    call f_GDTiledLayerFactory__uget_tileLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getMapArray_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDTiledLayerFactory__uget_debugColor ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_intValue_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_PlacementAllBinaryJ2METiledLayer__new_4 ; jsig IIII>I
    add rsp, 32
    push rax
    call f_GDTiledLayerFactory__uset_useAsMiniAllBinaryTiledLayerLateInit ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDTiledLayerFactory__uget_useAsMiniAllBinaryTiledLayerLateInit ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDTiledLayerFactory__m_getMiniInstance_1__pO__xRaceTrackData: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDTiledLayerFactory__uget_useAsMiniAllBinaryTiledLayerLateInit ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

