;
; GDevelop to AllBinary Core
; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights
; reserved. This project is released under the MIT License.
; Generated Code Do Not Modify
; jpackage org.allbinary.gdevelop.extensions.builtin.sprite

; jclass GDSprite extends Object
; jfield GDSprite hasCustomCollisionMask imageAsString pointList originPoint centerPoint polygon2dList
; jreflect GDSprite hasCustomCollisionMask:17:boolean imageAsString:17:String pointList:17:BasicArrayList originPoint:17:GDPoint centerPoint:17:GDPoint polygon2dList:17:BasicArrayList
; jprim GDSprite hasCustomCollisionMask
; jfref GDSprite imageAsString:String pointList:BasicArrayList originPoint:GDPoint centerPoint:GDPoint polygon2dList:BasicArrayList
section .data
g_GDSprite__sinit: dq 0
section .text
f_GDSprite__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDSprite__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDSprite__sinit], 1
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
f_GDSprite__initFields: ; jsig I>I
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_GDSprite__uset_pointList ; jsig II>I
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_GDSprite__uset_polygon2dList ; jsig II>I
    add rsp, 16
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
f_GDSprite__init_1: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 72
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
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
    push qword [rbp+24]
    call f_GDSprite__initFields ; jsig I>I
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
    call f_GDProjectStrings__s_getInstance_0 ; jsig >I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jgetf_HAS_CUSTOM_COLLISION_MASK__of_org_dallbinary_dgdevelop_djson_dGDProjectStrings ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getBoolean_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_GDSprite__uset_hasCustomCollisionMask ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp+24]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jgetf_IMAGE__of_org_dallbinary_dgdevelop_djson_dGDProjectStrings ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getString_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_GDSprite__uset_imageAsString ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jgetf_POINTS__of_org_dallbinary_dgdevelop_djson_dGDProjectStrings ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getJSONArray_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-32]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
    xor eax, eax
    mov [rbp-48], rax
    mov rax, 1
    mov [rbp-56], rax
.L8:
    cmp qword [rbp-56], 0
    jnz .L10
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    mov [rbp-48], rax
.L10:
    mov qword [rbp-56], 0
    mov rax, [rbp-48]
    cmp rax, [rbp-40]
    jl .L11
    jmp .L9
.L11:
    push qword [rbp+24]
    call f_GDSprite__uget_pointList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push qword [rbp-48]
    call f_jm_getJSONObject_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPoint__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hO__xGDPoint ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
    jmp .L8
.L9:
    push qword [rbp+24]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jgetf_ORIGIN_POINTS__of_org_dallbinary_dgdevelop_djson_dGDProjectStrings ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getJSONObject_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPoint__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSprite__uset_originPoint ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
    push qword [rbp+24]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jgetf_CENTER_POINTS__of_org_dallbinary_dgdevelop_djson_dGDProjectStrings ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getJSONObject_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPoint__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSprite__uset_centerPoint ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L14:
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jgetf_CUSTOM_COLLISION_MASK__of_org_dallbinary_dgdevelop_djson_dGDProjectStrings ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getJSONArray_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
    push qword [rbp-48]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
    xor eax, eax
    mov [rbp-64], rax
    mov rax, 1
    mov [rbp-72], rax
.L17:
    cmp qword [rbp-72], 0
    jnz .L19
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    mov [rbp-64], rax
.L19:
    mov qword [rbp-72], 0
    mov rax, [rbp-64]
    cmp rax, [rbp-56]
    jl .L20
    jmp .L18
.L20:
    push qword [rbp+24]
    call f_GDSprite__uget_polygon2dList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    push qword [rbp-64]
    call f_jm_getJSONArray_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPolygon2d__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hO__xGDPolygon2d ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L21:
    jmp .L17
.L18:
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
f_GDSprite__new_1: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDSprite__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDSprite
    push jsize_GDSprite
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GDSprite__init_1 ; jsig II>I
    add rsp, 16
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

