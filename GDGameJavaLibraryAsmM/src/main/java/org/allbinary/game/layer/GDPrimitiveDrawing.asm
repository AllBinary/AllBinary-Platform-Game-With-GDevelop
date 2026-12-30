;
; AllBinary Open License Version 1
; Copyright (c) 2022 AllBinary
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
; jpackage org.allbinary.game.layer

; jclass GDPrimitiveDrawing extends Animation
; jfield GDPrimitiveDrawing logUtil animationListArray circularIndexUtil colorAnimationInUseList colorAnimationCacheList aRetangleFilledAnimationInUseList aRetangleFilledAnimationCacheList animationList composite fill outline clearBetweenFrames strokes strokeIndex nextStroke absolute filled fillOpacity outlineSize outlineOpacity
; jreflect GDPrimitiveDrawing logUtil:20:LogUtil animationListArray:17:BasicArrayList[] circularIndexUtil:18:CircularIndexUtil colorAnimationInUseList:17:BasicArrayList colorAnimationCacheList:17:BasicArrayList aRetangleFilledAnimationInUseList:17:BasicArrayList aRetangleFilledAnimationCacheList:17:BasicArrayList animationList:1:BasicArrayList composite:2:int[] fill:2:int outline:2:int clearBetweenFrames:0:boolean strokes:18:ArrayList strokeIndex:2:int nextStroke:2:int absolute:1:boolean filled:1:boolean fillOpacity:1:int outlineSize:1:int outlineOpacity:1:int
; jprim GDPrimitiveDrawing fill outline clearBetweenFrames strokeIndex nextStroke absolute filled fillOpacity outlineSize outlineOpacity
; jfref GDPrimitiveDrawing logUtil:LogUtil animationListArray:BasicArrayList[] circularIndexUtil:CircularIndexUtil colorAnimationInUseList:BasicArrayList colorAnimationCacheList:BasicArrayList aRetangleFilledAnimationInUseList:BasicArrayList aRetangleFilledAnimationCacheList:BasicArrayList animationList:BasicArrayList composite:int[] strokes:ArrayList
section .data
g_GDPrimitiveDrawing__sinit: dq 0
section .text
f_GDPrimitiveDrawing__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDPrimitiveDrawing__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDPrimitiveDrawing__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    call f_Animation__clinit ; jsig >I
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
f_GDPrimitiveDrawing__initFields: ; jsig I>I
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
    push qword [rbp+16]
    call f_LogUtil__s_getInstance_0 ; jsig >I
    push rax
    call f_GDPrimitiveDrawing__uset_logUtil ; jsig II>I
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
    push 9
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-16], rax
    push qword [rbp-16]
    push 0
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-16]
    push 1
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-16]
    push 2
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-16]
    push 3
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-16]
    push 4
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-16]
    push 5
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-16]
    push 6
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-16]
    push 7
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-16]
    push 8
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-16]
    push rax
    call f_GDPrimitiveDrawing__uset_animationListArray ; jsig II>I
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_animationListArray ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_CircularIndexUtil__s_createInstance_1__hI__xint ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPrimitiveDrawing__uset_circularIndexUtil ; jsig II>I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_GDPrimitiveDrawing__uset_colorAnimationInUseList ; jsig II>I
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_GDPrimitiveDrawing__uset_colorAnimationCacheList ; jsig II>I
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_GDPrimitiveDrawing__uset_aRetangleFilledAnimationInUseList ; jsig II>I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_GDPrimitiveDrawing__uset_aRetangleFilledAnimationCacheList ; jsig II>I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_animationListArray ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_animationListArray ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPrimitiveDrawing__uset_animationList ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+16]
    push 0
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPrimitiveDrawing__uset_composite ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
    push qword [rbp+16]
    push 16777215
    call f_GDPrimitiveDrawing__uset_fill ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+16]
    push 1
    call f_GDPrimitiveDrawing__uset_clearBetweenFrames ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp+16]
    call f_ArrayList__new_0 ; jsig >I
    push rax
    call f_GDPrimitiveDrawing__uset_strokes ; jsig II>I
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
    push qword [rbp+16]
    push 1
    call f_GDPrimitiveDrawing__uset_filled ; jsig II>I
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
    push qword [rbp+16]
    push 255
    call f_GDPrimitiveDrawing__uset_fillOpacity ; jsig II>I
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
    push qword [rbp+16]
    push 1
    call f_GDPrimitiveDrawing__uset_outlineSize ; jsig II>I
    add rsp, 16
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
    push qword [rbp+16]
    push 255
    call f_GDPrimitiveDrawing__uset_outlineOpacity ; jsig II>I
    add rsp, 16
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
f_GDPrimitiveDrawing__init_0: ; jsig I>I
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
    call f_Animation__init_0 ; jsig I>I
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
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__initFields ; jsig I>I
    add rsp, 8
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
f_GDPrimitiveDrawing__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDPrimitiveDrawing__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDPrimitiveDrawing
    push jsize_GDPrimitiveDrawing
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDPrimitiveDrawing__init_0 ; jsig I>I
    add rsp, 8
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
f_GDPrimitiveDrawing__s_over_2__pII: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 80
    call f_GDPrimitiveDrawing__clinit ; jsig >I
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
    push qword [rbp-16]
    push 24
    call f_jiushr ; jsig II>I
    add rsp, 16
    mov [rbp-32], rax
    push qword [rbp-24]
    push 24
    call f_jiushr ; jsig II>I
    add rsp, 16
    push rax
    mov rax, 255
    sub rax, [rbp-32]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push 255
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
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
    cmp qword [rbp-40], 0
    jne .L2
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    mov rax, [rbp-32]
    add rax, [rbp-40]
    movsxd rax, eax
    mov [rbp-48], rax
    push qword [rbp-48]
    push 24
    call f_jishl ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
    xor eax, eax
    mov [rbp-64], rax
    mov rax, 1
    mov [rbp-72], rax
.L3:
    cmp qword [rbp-72], 0
    jnz .L5
    mov rax, [rbp-64]
    add rax, 8
    movsxd rax, eax
    mov [rbp-64], rax
.L5:
    mov qword [rbp-72], 0
    cmp qword [rbp-64], 16
    jle .L6
    jmp .L4
.L6:
    push qword [rbp-16]
    push qword [rbp-64]
    call f_jishr ; jsig II>I
    add rsp, 16
    and rax, 255
    imul rax, [rbp-32]
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    push qword [rbp-64]
    call f_jishr ; jsig II>I
    add rsp, 16
    and rax, 255
    imul rax, [rbp-40]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-48]
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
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
    mov rax, [rbp-56]
    push rax
    push qword [rbp-80]
    push qword [rbp-64]
    call f_jishl ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    or rax, rcx
    mov [rbp-56], rax
    jmp .L3
.L4:
    push qword [rbp-8]
    push qword [rbp-56]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPrimitiveDrawing__m_paintStrokes_5__pOOIII__xGraphics_BasicArrayList_int_int_int: ; jsig IIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 160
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
    mov rax, [rbp-32]
    mov [rbp-56], rax
    call f_Integer__sget_MAX_VALUE ; jsig >I
    mov [rbp-64], rax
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
    call f_Integer__sget_MAX_VALUE ; jsig >I
    mov [rbp-72], rax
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
    call f_Integer__sget_MIN_VALUE ; jsig >I
    mov [rbp-80], rax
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
    call f_Integer__sget_MIN_VALUE ; jsig >I
    mov [rbp-88], rax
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
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
.L5:
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    mov rax, [rbp-56]
    push rax
    push qword [rbp-24]
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L8
    push qword [rbp-24]
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDPrimitiveDrawing_Stroke
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    mov eax, 1
    jmp .L9
.L8:
    xor eax, eax
.L9:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L7
    jmp .L6
.L7:
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
    push qword [rbp-24]
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDPrimitiveDrawing_Stroke ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp-8]
    push qword [rbp-112]
    call f_jgetf_rectangle__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L14
    push qword [rbp-112]
    call f_jgetf_outlineAlpha__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig I>I
    add rsp, 8
    cmp rax, 255
    jl .L14
    push qword [rbp-112]
    call f_jgetf_opacity__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig I>I
    add rsp, 8
    cmp rax, 255
    jne .L15
    push qword [rbp+56]
    call f_GDPrimitiveDrawing__uget_clearBetweenFrames ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L14
.L15:
    push qword [rbp-112]
    call f_jgetf_thickness__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig I>I
    add rsp, 8
    test rax, rax
    jg .L14
    push qword [rbp-112]
    call f_jgetf_fill__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig I>I
    add rsp, 8
    test rax, rax
    jge .L12
.L14:
    mov eax, 1
    jmp .L13
.L12:
    xor eax, eax
.L13:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    jmp .L6
    jmp .L16
.L11:
    cmp qword [g_jexc], 0
    je .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
.L16:
    push qword [rbp-112]
    call f_jgetf_circle__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L18
    push qword [rbp-112]
    call f_jgetf_size__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig I>I
    add rsp, 8
    jmp .L19
.L18:
    push qword [rbp-112]
    call f_jgetf_size__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
.L19:
    mov [rbp-120], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
    push qword [rbp-112]
    call f_jgetf_circle__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L21
    push qword [rbp-112]
    call f_jgetf_x1__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig I>I
    add rsp, 8
    jmp .L22
.L21:
    push qword [rbp-112]
    call f_jgetf_x2__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig I>I
    add rsp, 8
.L22:
    mov [rbp-128], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L23:
    push qword [rbp-112]
    call f_jgetf_circle__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L24
    push qword [rbp-112]
    call f_jgetf_y1__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig I>I
    add rsp, 8
    jmp .L25
.L24:
    push qword [rbp-112]
    call f_jgetf_y2__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig I>I
    add rsp, 8
.L25:
    mov [rbp-136], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L26
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L26:
    lea rax, [rbp-64]
    push rax
    push qword [rbp-64]
    mov rax, [rbp-40]
    push rax
    push qword [rbp-112]
    call f_jgetf_x1__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    sub rax, [rbp-120]
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L27:
    lea rax, [rbp-80]
    push rax
    push qword [rbp-80]
    mov rax, [rbp-40]
    push rax
    push qword [rbp-112]
    call f_jgetf_x1__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    add rax, [rbp-120]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L28:
    lea rax, [rbp-72]
    push rax
    push qword [rbp-72]
    mov rax, [rbp-48]
    push rax
    push qword [rbp-112]
    call f_jgetf_y1__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-136]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    sub rax, [rbp-120]
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L29:
    lea rax, [rbp-88]
    push rax
    push qword [rbp-88]
    mov rax, [rbp-48]
    push rax
    push qword [rbp-112]
    call f_jgetf_y1__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-136]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    add rax, [rbp-120]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L30
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L30:
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L5
.L6:
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L31:
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-56]
    cmp rax, rcx
    jg .L32
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L32:
    lea rax, [rbp-64]
    push rax
    push qword [rbp-64]
    push qword [rbp-16]
    call f_jm_getClipX_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L33
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L33:
    lea rax, [rbp-72]
    push rax
    push qword [rbp-72]
    push qword [rbp-16]
    call f_jm_getClipY_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L34
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L34:
    lea rax, [rbp-80]
    push rax
    push qword [rbp-80]
    push qword [rbp-16]
    call f_jm_getClipX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getClipWidth_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L35
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L35:
    lea rax, [rbp-88]
    push rax
    push qword [rbp-88]
    push qword [rbp-16]
    call f_jm_getClipY_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getClipHeight_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L36
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L36:
    mov rax, [rbp-80]
    sub rax, [rbp-64]
    movsxd rax, eax
    mov [rbp-104], rax
    mov rax, [rbp-88]
    sub rax, [rbp-72]
    movsxd rax, eax
    mov [rbp-112], rax
    cmp qword [rbp-104], 0
    jle .L38
    cmp qword [rbp-112], 0
    jg .L37
.L38:
    push qword [rbp-8]
    push qword [rbp-56]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L37:
    push qword [rbp-8]
    push qword [rbp+56]
    call f_GDPrimitiveDrawing__uget_composite ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-104]
    imul rax, [rbp-112]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L39
    push qword [rbp+56]
    mov rax, [rbp-104]
    imul rax, [rbp-112]
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPrimitiveDrawing__uset_composite ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L40
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L40:
    jmp .L41
.L39:
    cmp qword [g_jexc], 0
    je .L42
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L42:
.L41:
    push qword [rbp+56]
    call f_GDPrimitiveDrawing__uget_composite ; jsig I>I
    add rsp, 8
    push rax
    push 0
    mov rax, [rbp-104]
    imul rax, [rbp-112]
    movsxd rax, eax
    push rax
    push 0
    call f_Arrays__s_fill_4__hAIII ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L43
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L43:
    call f_jr_lmark ; jsig >I
    mov [rbp-120], rax
    mov rax, [rbp-32]
    mov [rbp-128], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-136], rax
    mov rax, 1
    mov [rbp-144], rax
.L44:
    push qword [rbp-136]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-144], 0
    jnz .L46
    mov rax, [rbp-128]
    add rax, 1
    movsxd rax, eax
    mov [rbp-128], rax
.L46:
    mov qword [rbp-144], 0
    mov rax, [rbp-128]
    cmp rax, [rbp-56]
    jl .L47
    jmp .L45
.L47:
    call f_jr_lmark ; jsig >I
    mov [rbp-152], rax
    push qword [rbp-24]
    push qword [rbp-128]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDPrimitiveDrawing_Stroke ; jsig I>I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L48
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L48:
    push qword [rbp-160]
    push qword [rbp+56]
    call f_GDPrimitiveDrawing__uget_composite ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-104]
    push qword [rbp-112]
    push qword [rbp-40]
    push qword [rbp-48]
    call f_jm_raster_7__hAIIIIII__xintA_int_int_int_int_int_int__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig IIIIIIII>I
    add rsp, 64
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L49
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L49:
    push qword [rbp-152]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L44
.L45:
    push qword [rbp-120]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-16]
    push qword [rbp+56]
    call f_GDPrimitiveDrawing__uget_composite ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-104]
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-104]
    push qword [rbp-112]
    push 1
    call f_jm_drawRGB_8__hAIIIIIIZ__xintA_int_int_int_int_int_int_boolean ; jsig IIIIIIIII>I
    add rsp, 72
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L50
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L50:
    push qword [rbp-8]
    push qword [rbp-56]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPrimitiveDrawing__m_drawBand_3__pAAA__xintA_intA_intA: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    cmp rax, 2
    jl .L4
    push qword [rbp-16]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L4
    push qword [rbp-16]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L2
.L4:
    mov eax, 1
    jmp .L3
.L2:
    xor eax, eax
.L3:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L5
.L1:
    cmp qword [g_jexc], 0
    je .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
.L5:
    push qword [rbp+40]
    call f_GDPrimitiveDrawing__uget_animationListArray ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing__uget_circularIndexUtil ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__new_4 ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jm_add_1__hO__xGDPrimitiveDrawing_Band ; jsig II>I
    add rsp, 16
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
f_GDPrimitiveDrawing__m_clearShapes_0: ; jsig I>I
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
    call f_GDPrimitiveDrawing__uget_animationListArray ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_circularIndexUtil ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_clear_0 ; jsig I>I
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_nextStroke ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPrimitiveDrawing__uset_strokeIndex ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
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
f_GDPrimitiveDrawing__m_rectangle_4__pIIII: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 40
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp+48]
    push 0
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push 1
    call f_jm_draw_6__hZIIIII__xboolean_int_int_int_int_int ; jsig IIIIIII>I
    add rsp, 56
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
    push qword [rbp+48]
    call f_GDPrimitiveDrawing__uget_strokes ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDPrimitiveDrawing__uget_strokeIndex ; jsig I>I
    add rsp, 8
    sub rax, 2
    movsxd rax, eax
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    push 1
    call f_jsetf_rectangle__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig II>I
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
f_GDPrimitiveDrawing__m_color_2__pZI: ; jsig III>I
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
    cmp qword [rbp-16], 0
    jz .L1
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDPrimitiveDrawing__uset_fill ; jsig II>I
    add rsp, 16
    jmp .L2
.L1:
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDPrimitiveDrawing__uset_outline ; jsig II>I
    add rsp, 16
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
f_GDPrimitiveDrawing__m_draw_6__pZIIIII: ; jsig IIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 64
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+56]
    mov [rbp-16], rax
    mov rax, [rbp+48]
    mov [rbp-24], rax
    mov rax, [rbp+40]
    mov [rbp-32], rax
    mov rax, [rbp+32]
    mov [rbp-40], rax
    mov rax, [rbp+24]
    mov [rbp-48], rax
    mov rax, [rbp+16]
    mov [rbp-56], rax
.L1:
    push qword [rbp-8]
    push qword [rbp+64]
    call f_GDPrimitiveDrawing__uget_strokes ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDPrimitiveDrawing__uget_strokeIndex ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setle al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L3
    jmp .L2
.L3:
    push qword [rbp+64]
    call f_GDPrimitiveDrawing__uget_strokes ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPrimitiveDrawing_Stroke__new_0 ; jsig >I
    push rax
    call f_jm_add_1__hO__xGDPrimitiveDrawing_Stroke ; jsig II>I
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
    jmp .L1
.L2:
    cmp qword [g_jexc], 0
    je .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp+64]
    call f_GDPrimitiveDrawing__uget_strokes ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDPrimitiveDrawing__uget_strokeIndex ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
    push qword [rbp-64]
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
    push qword [rbp+64]
    push qword [rbp+64]
    call f_GDPrimitiveDrawing__uget_strokeIndex ; jsig I>I
    add rsp, 8
    add rax, 2
    movsxd rax, eax
    push rax
    call f_GDPrimitiveDrawing__uset_strokeIndex ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-64]
    push qword [rbp-16]
    call f_jsetf_circle__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig II>I
    add rsp, 16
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
    push qword [rbp-64]
    push 0
    call f_jsetf_rectangle__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp-64]
    push qword [rbp+64]
    call f_GDPrimitiveDrawing__uget_outlineOpacity ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_outlineAlpha__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
    push qword [rbp-64]
    push qword [rbp-24]
    call f_jsetf_x1__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp-64]
    push qword [rbp-32]
    call f_jsetf_y1__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp-64]
    push qword [rbp-40]
    call f_jsetf_x2__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig II>I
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
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jsetf_y2__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig II>I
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
    push qword [rbp-64]
    push 1
    push qword [rbp-56]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_size__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig II>I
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
    push qword [rbp-64]
    push qword [rbp+64]
    call f_GDPrimitiveDrawing__uget_filled ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L15
    push qword [rbp+64]
    call f_GDPrimitiveDrawing__uget_fill ; jsig I>I
    add rsp, 8
    jmp .L16
.L15:
    mov rax, -1
.L16:
    push rax
    call f_jsetf_fill__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
    push qword [rbp-64]
    push qword [rbp+64]
    call f_GDPrimitiveDrawing__uget_fillOpacity ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_opacity__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
    push qword [rbp-64]
    push qword [rbp+64]
    call f_GDPrimitiveDrawing__uget_outline ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_outline__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
    push qword [rbp-64]
    push qword [rbp+64]
    call f_GDPrimitiveDrawing__uget_outlineSize ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_thickness__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
    push qword [rbp+64]
    call f_GDPrimitiveDrawing__uget_animationListArray ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDPrimitiveDrawing__uget_circularIndexUtil ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-64]
    call f_jm_add_1__hO__xGDPrimitiveDrawing_Stroke ; jsig II>I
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
f_GDPrimitiveDrawing__m_nextFrame_0: ; jsig I>I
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
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_clearBetweenFrames ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_animationListArray ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_circularIndexUtil ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPrimitiveDrawing__uset_animationList ; jsig II>I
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
.L1:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_nextStroke ; jsig I>I
    add rsp, 8
    xor rax, 1
    push rax
    call f_GDPrimitiveDrawing__uset_nextStroke ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_nextStroke ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPrimitiveDrawing__uset_strokeIndex ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_animationListArray ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_circularIndexUtil ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPrimitiveDrawing__uset_animationList ; jsig II>I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_circularIndexUtil ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_animationListArray ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_circularIndexUtil ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_clear_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_colorAnimationCacheList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_colorAnimationInUseList ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_addAllList_1__hO ; jsig II>I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_colorAnimationInUseList ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_aRetangleFilledAnimationCacheList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_aRetangleFilledAnimationInUseList ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_addAllList_1__hO ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+16]
    call f_GDPrimitiveDrawing__uget_aRetangleFilledAnimationInUseList ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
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
f_GDPrimitiveDrawing__m_addFillColor_1__pO__xBasicColor: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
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
    call f_GDPrimitiveDrawing__uget_colorAnimationCacheList ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
    call f_Animation__new_0 ; jsig >I
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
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
    push qword [rbp-32]
    push qword [rbp-16]
    call f_jm_setBasicColorP_1__hO__xBasicColor ; jsig II>I
    add rsp, 16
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
    call f_GDPrimitiveDrawing__uget_animationListArray ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDPrimitiveDrawing__uget_circularIndexUtil ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    call f_jm_add_1__hO__xAnimation ; jsig II>I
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
    call f_GDPrimitiveDrawing__uget_colorAnimationInUseList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_add_1__hO__xAnimation ; jsig II>I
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
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L6
.L1:
    cmp qword [g_jexc], 0
    je .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L8
.L7:
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
    push qword [rbp+24]
    call f_GDPrimitiveDrawing__uget_colorAnimationCacheList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDPrimitiveDrawing__uget_colorAnimationCacheList ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_removeAt_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_Animation ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
    push qword [rbp-32]
    push qword [rbp-16]
    call f_jm_setBasicColorP_1__hO__xBasicColor ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+24]
    call f_GDPrimitiveDrawing__uget_animationListArray ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDPrimitiveDrawing__uget_circularIndexUtil ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    call f_jm_add_1__hO__xAnimation ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp+24]
    call f_GDPrimitiveDrawing__uget_colorAnimationInUseList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_add_1__hO__xAnimation ; jsig II>I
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
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L8:
.L6:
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
f_GDPrimitiveDrawing__m_addFillRectangle_4__pIIII: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 56
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDPrimitiveDrawing__uget_aRetangleFilledAnimationCacheList ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    call f_ARectangleFilledAnimation__new_0 ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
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
    push qword [rbp-56]
    push qword [rbp-16]
    call f_jsetf_x ; jsig II>I
    add rsp, 16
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
    push qword [rbp-56]
    push qword [rbp-24]
    call f_jsetf_y ; jsig II>I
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
    push qword [rbp-56]
    mov rax, [rbp-32]
    sub rax, [rbp-16]
    movsxd rax, eax
    push rax
    call f_jm_setWidth_1__hI ; jsig II>I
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
    push qword [rbp-56]
    mov rax, [rbp-40]
    sub rax, [rbp-24]
    movsxd rax, eax
    push rax
    call f_jm_setHeight_1__hI ; jsig II>I
    add rsp, 16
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
    push qword [rbp+48]
    call f_GDPrimitiveDrawing__uget_animationListArray ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDPrimitiveDrawing__uget_circularIndexUtil ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-56]
    call f_jm_add_1__hO__xARectangleFilledAnimation ; jsig II>I
    add rsp, 16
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
    push qword [rbp+48]
    call f_GDPrimitiveDrawing__uget_aRetangleFilledAnimationInUseList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_add_1__hO__xARectangleFilledAnimation ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L9
.L1:
    cmp qword [g_jexc], 0
    je .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L11
.L10:
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    push qword [rbp+48]
    call f_GDPrimitiveDrawing__uget_aRetangleFilledAnimationCacheList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDPrimitiveDrawing__uget_aRetangleFilledAnimationCacheList ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_removeAt_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_ARectangleFilledAnimation ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-56]
    push qword [rbp-16]
    call f_jsetf_x ; jsig II>I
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
    push qword [rbp-56]
    push qword [rbp-24]
    call f_jsetf_y ; jsig II>I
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
    push qword [rbp-56]
    mov rax, [rbp-32]
    sub rax, [rbp-16]
    movsxd rax, eax
    push rax
    call f_jm_setWidth_1__hI ; jsig II>I
    add rsp, 16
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
    push qword [rbp-56]
    mov rax, [rbp-40]
    sub rax, [rbp-24]
    movsxd rax, eax
    push rax
    call f_jm_setHeight_1__hI ; jsig II>I
    add rsp, 16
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
    push qword [rbp+48]
    call f_GDPrimitiveDrawing__uget_animationListArray ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDPrimitiveDrawing__uget_circularIndexUtil ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-56]
    call f_jm_add_1__hO__xARectangleFilledAnimation ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
    push qword [rbp+48]
    call f_GDPrimitiveDrawing__uget_aRetangleFilledAnimationInUseList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_add_1__hO__xARectangleFilledAnimation ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L11:
.L9:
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
f_GDPrimitiveDrawing__m_paintXY_3__pOII__xGraphics_int_int: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing__uget_animationList ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-40]
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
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
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L2:
    cmp qword [rbp-64], 0
    jnz .L4
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L4:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-48]
    jl .L5
    jmp .L3
.L5:
    push qword [rbp-8]
    push qword [rbp-40]
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDPrimitiveDrawing_Stroke
    call f_jisa ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-40]
    push qword [rbp-56]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_paintStrokes_5__hOOIII__xGraphics_BasicArrayList_int_int_int__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing ; jsig IIIIII>I
    add rsp, 48
    mov [rbp-72], rax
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
    mov rax, [rbp-72]
    cmp rax, [rbp-56]
    jle .L8
    mov rax, [rbp-72]
    sub rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
    jmp .L2
.L8:
    jmp .L9
.L6:
    cmp qword [g_jexc], 0
    je .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
.L9:
    push qword [rbp-40]
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_Animation ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_paintXY_3__hOII__xGraphics_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    jmp .L2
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
f_GDPrimitiveDrawing__m_paintThreedXYZ_4__pOIII__xGraphics_int_int_int: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 88
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp+48]
    call f_GDPrimitiveDrawing__uget_animationList ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-48]
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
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
    xor eax, eax
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    xor eax, eax
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L2:
    cmp qword [rbp-88], 0
    jnz .L4
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L4:
    mov qword [rbp-88], 0
    mov rax, [rbp-80]
    cmp rax, [rbp-56]
    jl .L5
    jmp .L3
.L5:
    push qword [rbp-72]
    lea rax, [rbp-64]
    push rax
    push qword [rbp-48]
    push qword [rbp-80]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_Animation ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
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
    push qword [rbp-64]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    call f_jm_paintThreedXYZ_4__hOIII__xGraphics_int_int_int ; jsig IIIII>I
    add rsp, 40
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
    jmp .L2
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

; jclass GDPrimitiveDrawing_Stroke extends Animation
; jfield GDPrimitiveDrawing_Stroke x1 y1 x2 y2 size fill outline thickness opacity circle rectangle outlineAlpha pixels
; jreflect GDPrimitiveDrawing_Stroke x1:0:int y1:0:int x2:0:int y2:0:int size:0:int fill:0:int outline:0:int thickness:0:int opacity:0:int circle:0:boolean rectangle:0:boolean outlineAlpha:0:int pixels:2:int[]
; jprim GDPrimitiveDrawing_Stroke x1 y1 x2 y2 size fill outline thickness opacity circle rectangle outlineAlpha
; jfref GDPrimitiveDrawing_Stroke pixels:int[]
; jouter GDPrimitiveDrawing_Stroke GDPrimitiveDrawing
section .data
g_GDPrimitiveDrawing_Stroke__sinit: dq 0
section .text
f_GDPrimitiveDrawing_Stroke__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDPrimitiveDrawing_Stroke__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDPrimitiveDrawing_Stroke__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    call f_Animation__clinit ; jsig >I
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
f_GDPrimitiveDrawing_Stroke__initFields: ; jsig I>I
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
    push 0
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPrimitiveDrawing_Stroke__uset_pixels ; jsig II>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPrimitiveDrawing_Stroke__init_0: ; jsig I>I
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
    call f_Animation__init_0 ; jsig I>I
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
    push qword [rbp+16]
    call f_GDPrimitiveDrawing_Stroke__initFields ; jsig I>I
    add rsp, 8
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
f_GDPrimitiveDrawing_Stroke__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDPrimitiveDrawing_Stroke__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDPrimitiveDrawing_Stroke
    push jsize_GDPrimitiveDrawing_Stroke
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDPrimitiveDrawing_Stroke__init_0 ; jsig I>I
    add rsp, 8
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
f_GDPrimitiveDrawing_Stroke__m_paintWithOutline_5__pOIIII__xGraphics_int_int_int_int: ; jsig IIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 264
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
    call f_GDPrimitiveDrawing_Stroke__uget_rectangle ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L2
.L1:
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_circle ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_size ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L4
.L3:
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_size ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
.L4:
.L2:
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-56]
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_thickness ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-64], rax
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
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-32]
    push qword [rbp-48]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
    push qword [rbp-32]
    push qword [rbp-48]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-16]
    call f_jm_getClipX_0 ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-72]
    sub rax, [rbp-64]
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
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
    push qword [rbp-16]
    call f_jm_getClipY_0 ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-80]
    sub rax, [rbp-64]
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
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
    push qword [rbp-16]
    call f_jm_getClipX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getClipWidth_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-88]
    add rax, [rbp-64]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp-16]
    call f_jm_getClipY_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getClipHeight_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-96]
    add rax, [rbp-64]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-128], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
    mov rax, [rbp-120]
    sub rax, [rbp-104]
    movsxd rax, eax
    mov [rbp-136], rax
    mov rax, [rbp-128]
    sub rax, [rbp-112]
    movsxd rax, eax
    mov [rbp-144], rax
    cmp qword [rbp-136], 0
    jle .L11
    cmp qword [rbp-144], 0
    jg .L10
.L11:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp-8]
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-136]
    imul rax, [rbp-144]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp+56]
    mov rax, [rbp-136]
    imul rax, [rbp-144]
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPrimitiveDrawing_Stroke__uset_pixels ; jsig II>I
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
    jmp .L14
.L12:
    cmp qword [g_jexc], 0
    je .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
.L14:
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_fill ; jsig I>I
    add rsp, 8
    test rax, rax
    jge .L16
    xor eax, eax
    jmp .L17
.L16:
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_opacity ; jsig I>I
    add rsp, 8
    push rax
    push 24
    call f_jishl ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_fill ; jsig I>I
    add rsp, 8
    and rax, 16777215
    mov rcx, rax
    pop rax
    or rax, rcx
.L17:
    mov [rbp-152], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_outline ; jsig I>I
    add rsp, 8
    test rax, rax
    jge .L18
    xor eax, eax
    jmp .L19
.L18:
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_outlineAlpha ; jsig I>I
    add rsp, 8
    push rax
    push 24
    call f_jishl ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_outline ; jsig I>I
    add rsp, 8
    and rax, 16777215
    mov rcx, rax
    pop rax
    or rax, rcx
.L19:
    mov [rbp-160], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, [rbp-40]
    sub rax, [rbp-24]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-168], rax
    mov rax, [rbp-48]
    sub rax, [rbp-32]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-176], rax
    mov rax, [rbp-168]
    mov rcx, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-176]
    mov rcx, [rbp-176]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-184], rax
    mov rax, [rbp-56]
    push rax
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_thickness ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-192], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    xor eax, eax
    mov [rbp-200], rax
    mov rax, [rbp-112]
    mov [rbp-208], rax
    mov rax, 1
    mov [rbp-216], rax
.L20:
    cmp qword [rbp-216], 0
    jnz .L22
    mov rax, [rbp-208]
    add rax, 1
    movsxd rax, eax
    mov [rbp-208], rax
.L22:
    mov qword [rbp-216], 0
    mov rax, [rbp-208]
    cmp rax, [rbp-128]
    jl .L23
    jmp .L21
.L23:
    mov rax, [rbp-104]
    mov [rbp-224], rax
    mov rax, 1
    mov [rbp-232], rax
.L24:
    cmp qword [rbp-232], 0
    jnz .L26
    mov rax, [rbp-224]
    add rax, 1
    movsxd rax, eax
    mov [rbp-224], rax
.L26:
    mov qword [rbp-232], 0
    mov rax, [rbp-224]
    cmp rax, [rbp-120]
    jl .L27
    jmp .L25
.L27:
    push qword [rbp-8]
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_rectangle ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L28
    mov rax, [rbp-72]
    sub rax, [rbp-224]
    movsxd rax, eax
    push rax
    mov rax, [rbp-224]
    sub rax, [rbp-88]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-80]
    sub rax, [rbp-208]
    movsxd rax, eax
    push rax
    mov rax, [rbp-208]
    sub rax, [rbp-96]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-240], rax
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [rbp-200]
    push rax
    call f_jr_postinc ; jsig I>I
    add rsp, 8
    push rax
    cmp qword [rbp-240], 0
    jg .L29
    mov rax, [rbp-152]
    jmp .L30
.L29:
    mov rax, [rbp-240]
    push rax
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_thickness ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jg .L31
    mov rax, [rbp-160]
    jmp .L32
.L31:
    xor eax, eax
.L32:
.L30:
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L33
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L33:
    jmp .L34
.L28:
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-184]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L35
    jne .L35
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L36
.L35:
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-224]
    sub rax, [rbp-24]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-208]
    sub rax, [rbp-32]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-176]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-184]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
.L36:
    mov [rbp-240], rax
    mov rax, [rbp-224]
    sub rax, [rbp-24]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-240]
    mov rcx, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-248], rax
    mov rax, [rbp-208]
    sub rax, [rbp-32]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-240]
    mov rcx, [rbp-176]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-256], rax
    mov rax, [rbp-248]
    mov rcx, [rbp-248]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-256]
    mov rcx, [rbp-256]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-264], rax
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [rbp-200]
    push rax
    call f_jr_postinc ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-56]
    mov rcx, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-264]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L37
    mov rax, [rbp-152]
    jmp .L38
.L37:
    mov rax, [rbp-192]
    mov rcx, [rbp-192]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-264]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L39
    mov rax, [rbp-160]
    jmp .L40
.L39:
    xor eax, eax
.L40:
.L38:
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L41
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L41:
.L34:
    jmp .L24
.L25:
    jmp .L20
.L21:
    push qword [rbp-16]
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-136]
    push qword [rbp-104]
    push qword [rbp-112]
    push qword [rbp-136]
    push qword [rbp-144]
    push 1
    call f_jm_drawRGB_8__hAIIIIIIZ__xintA_int_int_int_int_int_int_boolean ; jsig IIIIIIIII>I
    add rsp, 72
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L42
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L42:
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
f_GDPrimitiveDrawing_Stroke__m_paintFill_5__pOIIII__xGraphics_int_int_int_int: ; jsig IIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 104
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
    push qword [rbp-8]
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_opacity ; jsig I>I
    add rsp, 8
    test rax, rax
    je .L4
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_fill ; jsig I>I
    add rsp, 8
    test rax, rax
    jge .L2
.L4:
    mov eax, 1
    jmp .L3
.L2:
    xor eax, eax
.L3:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_circle ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_size ; jsig I>I
    add rsp, 8
    jmp .L6
.L5:
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_size ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
.L6:
    mov [rbp-56], rax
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
    push qword [rbp-16]
    call f_jm_getClipX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    sub rax, [rbp-56]
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp-16]
    call f_jm_getClipY_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push qword [rbp-48]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    sub rax, [rbp-56]
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
    push qword [rbp-16]
    call f_jm_getClipX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getClipWidth_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    add rax, [rbp-56]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp-16]
    call f_jm_getClipY_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getClipHeight_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    push qword [rbp-48]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    add rax, [rbp-56]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    mov rax, [rbp-80]
    sub rax, [rbp-64]
    movsxd rax, eax
    mov [rbp-96], rax
    mov rax, [rbp-88]
    sub rax, [rbp-72]
    movsxd rax, eax
    mov [rbp-104], rax
    cmp qword [rbp-96], 0
    jle .L13
    cmp qword [rbp-104], 0
    jg .L12
.L13:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp-8]
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-96]
    imul rax, [rbp-104]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L14
    push qword [rbp+56]
    mov rax, [rbp-96]
    imul rax, [rbp-104]
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPrimitiveDrawing_Stroke__uset_pixels ; jsig II>I
    add rsp, 16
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
    jmp .L16
.L14:
    cmp qword [g_jexc], 0
    je .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
.L16:
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push 0
    mov rax, [rbp-96]
    imul rax, [rbp-104]
    movsxd rax, eax
    push rax
    push 0
    call f_Arrays__s_fill_4__hAIII ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
    push qword [rbp+56]
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-96]
    push qword [rbp-104]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_x1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_y1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_raster_7__hAIIIIII__xintA_int_int_int_int_int_int__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig IIIIIIII>I
    add rsp, 64
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
    push qword [rbp-16]
    push qword [rbp+56]
    call f_GDPrimitiveDrawing_Stroke__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-96]
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-96]
    push qword [rbp-104]
    push 1
    call f_jm_drawRGB_8__hAIIIIIIZ__xintA_int_int_int_int_int_int_boolean ; jsig IIIIIIIII>I
    add rsp, 72
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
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
f_GDPrimitiveDrawing_Stroke__m_raster_7__pAIIIIII__xintA_int_int_int_int_int_int: ; jsig IIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 240
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+64]
    mov [rbp-16], rax
    mov rax, [rbp+56]
    mov [rbp-24], rax
    mov rax, [rbp+48]
    mov [rbp-32], rax
    mov rax, [rbp+40]
    mov [rbp-40], rax
    mov rax, [rbp+32]
    mov [rbp-48], rax
    mov rax, [rbp+24]
    mov [rbp-56], rax
    mov rax, [rbp+16]
    mov [rbp-64], rax
    push qword [rbp-8]
    push qword [rbp+72]
    call f_GDPrimitiveDrawing_Stroke__uget_opacity ; jsig I>I
    add rsp, 8
    test rax, rax
    je .L4
    push qword [rbp+72]
    call f_GDPrimitiveDrawing_Stroke__uget_fill ; jsig I>I
    add rsp, 8
    test rax, rax
    jge .L2
.L4:
    mov eax, 1
    jmp .L3
.L2:
    xor eax, eax
.L3:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    mov rax, [rbp-56]
    push rax
    push qword [rbp+72]
    call f_GDPrimitiveDrawing_Stroke__uget_x1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, [rbp-64]
    push rax
    push qword [rbp+72]
    call f_GDPrimitiveDrawing_Stroke__uget_y1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-80], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+72]
    call f_GDPrimitiveDrawing_Stroke__uget_circle ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    mov rax, [rbp-72]
    jmp .L6
.L5:
    mov rax, [rbp-56]
    push rax
    push qword [rbp+72]
    call f_GDPrimitiveDrawing_Stroke__uget_x2 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
.L6:
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+72]
    call f_GDPrimitiveDrawing_Stroke__uget_circle ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L7
    mov rax, [rbp-80]
    jmp .L8
.L7:
    mov rax, [rbp-64]
    push rax
    push qword [rbp+72]
    call f_GDPrimitiveDrawing_Stroke__uget_y2 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
.L8:
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+72]
    call f_GDPrimitiveDrawing_Stroke__uget_circle ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp+72]
    call f_GDPrimitiveDrawing_Stroke__uget_size ; jsig I>I
    add rsp, 8
    jmp .L10
.L9:
    push qword [rbp+72]
    call f_GDPrimitiveDrawing_Stroke__uget_size ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
.L10:
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp-24]
    push qword [rbp-72]
    push qword [rbp-88]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    sub rax, [rbp-104]
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
    push qword [rbp-32]
    push qword [rbp-80]
    push qword [rbp-96]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    sub rax, [rbp-104]
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
    mov rax, [rbp-24]
    add rax, [rbp-40]
    movsxd rax, eax
    push rax
    push qword [rbp-72]
    push qword [rbp-88]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    add rax, [rbp-104]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-128], rax
    mov rax, [rbp-32]
    add rax, [rbp-48]
    movsxd rax, eax
    push rax
    push qword [rbp-80]
    push qword [rbp-96]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    add rax, [rbp-104]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-136], rax
    push qword [rbp+72]
    call f_GDPrimitiveDrawing_Stroke__uget_opacity ; jsig I>I
    add rsp, 8
    push rax
    push 24
    call f_jishl ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+72]
    call f_GDPrimitiveDrawing_Stroke__uget_fill ; jsig I>I
    add rsp, 8
    and rax, 16777215
    mov rcx, rax
    pop rax
    or rax, rcx
    mov [rbp-144], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, [rbp-88]
    sub rax, [rbp-72]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-152], rax
    mov rax, [rbp-96]
    sub rax, [rbp-80]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-160], rax
    mov rax, [rbp-152]
    mov rcx, [rbp-152]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-160]
    mov rcx, [rbp-160]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-168], rax
    push qword [rbp+72]
    call f_GDPrimitiveDrawing_Stroke__uget_circle ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp+72]
    call f_GDPrimitiveDrawing_Stroke__uget_size ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L13
.L12:
    push qword [rbp+72]
    call f_GDPrimitiveDrawing_Stroke__uget_size ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
.L13:
    mov [rbp-176], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, [rbp-120]
    mov [rbp-184], rax
    mov rax, 1
    mov [rbp-192], rax
.L14:
    cmp qword [rbp-192], 0
    jnz .L16
    mov rax, [rbp-184]
    add rax, 1
    movsxd rax, eax
    mov [rbp-184], rax
.L16:
    mov qword [rbp-192], 0
    mov rax, [rbp-184]
    cmp rax, [rbp-136]
    jl .L17
    jmp .L15
.L17:
    mov rax, [rbp-184]
    sub rax, [rbp-32]
    movsxd rax, eax
    imul rax, [rbp-40]
    movsxd rax, eax
    add rax, [rbp-112]
    movsxd rax, eax
    sub rax, [rbp-24]
    movsxd rax, eax
    mov [rbp-200], rax
    mov rax, [rbp-112]
    mov [rbp-208], rax
    mov rax, 1
    mov [rbp-216], rax
.L18:
    cmp qword [rbp-216], 0
    jnz .L20
    mov rax, [rbp-208]
    add rax, 1
    movsxd rax, eax
    mov [rbp-208], rax
.L20:
    mov qword [rbp-216], 0
    mov rax, [rbp-208]
    cmp rax, [rbp-128]
    jl .L21
    jmp .L19
.L21:
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L22
    jne .L22
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L23
.L22:
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-208]
    sub rax, [rbp-72]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-152]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-184]
    sub rax, [rbp-80]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-160]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
.L23:
    mov [rbp-224], rax
    mov rax, [rbp-208]
    sub rax, [rbp-72]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-224]
    mov rcx, [rbp-152]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-232], rax
    mov rax, [rbp-184]
    sub rax, [rbp-80]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-224]
    mov rcx, [rbp-160]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-240], rax
    mov rax, [rbp-232]
    mov rcx, [rbp-232]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-240]
    mov rcx, [rbp-240]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-176]
    mov rcx, [rbp-176]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L24
    push qword [rbp-16]
    push qword [rbp-200]
    push qword [rbp-144]
    push qword [rbp-16]
    push qword [rbp-200]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPrimitiveDrawing__s_over_2__hII__xint_int ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
.L24:
    mov rax, [rbp-200]
    add rax, 1
    movsxd rax, eax
    mov [rbp-200], rax
    jmp .L18
.L19:
    jmp .L14
.L15:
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
f_GDPrimitiveDrawing_Stroke__m_paintXY_3__pOII__xGraphics_int_int: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 120
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_x1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-40], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_y1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_rectangle ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L4
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_outlineAlpha ; jsig I>I
    add rsp, 8
    cmp rax, 255
    jge .L2
.L4:
    mov eax, 1
    jmp .L3
.L2:
    xor eax, eax
.L3:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_circle ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    mov rax, [rbp-40]
    jmp .L6
.L5:
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_x2 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
.L6:
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_circle ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L7
    mov rax, [rbp-48]
    jmp .L8
.L7:
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_y2 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
.L8:
    push rax
    call f_jm_paintWithOutline_5__hOIIII__xGraphics_int_int_int_int__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_opacity ; jsig I>I
    add rsp, 8
    cmp rax, 255
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_circle ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    mov rax, [rbp-40]
    jmp .L12
.L11:
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_x2 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
.L12:
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_circle ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L13
    mov rax, [rbp-48]
    jmp .L14
.L13:
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_y2 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
.L14:
    push rax
    call f_jm_paintFill_5__hOIIII__xGraphics_int_int_int_int__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing_iStroke ; jsig IIIIII>I
    add rsp, 48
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
.L10:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_circle ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_fill ; jsig I>I
    add rsp, 8
    test rax, rax
    jl .L18
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_opacity ; jsig I>I
    add rsp, 8
    cmp rax, 255
    jne .L18
    mov eax, 1
    jmp .L19
.L18:
    xor eax, eax
.L19:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L17
    push qword [rbp-16]
    mov rax, 4278190080
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_fill ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jm_setColor_1__hI__xint ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
    push qword [rbp-16]
    mov rax, [rbp-40]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_size ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-48]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_size ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    mov rax, 2
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_size ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    mov rax, 2
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_size ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push 0
    push 360
    call f_jm_fillArc_6__hIIIIII__xint_int_int_int_int_int ; jsig IIIIIII>I
    add rsp, 56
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
.L17:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_outline ; jsig I>I
    add rsp, 8
    test rax, rax
    setge al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L22
    push qword [rbp-16]
    mov rax, 4278190080
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_outline ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jm_setColor_1__hI__xint ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L23:
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L24:
    cmp qword [rbp-64], 0
    jnz .L26
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L26:
    mov qword [rbp-64], 0
    push qword [rbp-8]
    mov rax, [rbp-56]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_thickness ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L27
    jmp .L25
.L27:
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_size ; jsig I>I
    add rsp, 8
    add rax, [rbp-56]
    movsxd rax, eax
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-16]
    mov rax, [rbp-40]
    sub rax, [rbp-72]
    movsxd rax, eax
    push rax
    mov rax, [rbp-48]
    sub rax, [rbp-72]
    movsxd rax, eax
    push rax
    mov rax, 2
    imul rax, [rbp-72]
    movsxd rax, eax
    push rax
    mov rax, 2
    imul rax, [rbp-72]
    movsxd rax, eax
    push rax
    push 0
    push 360
    call f_jm_drawArc_6__hIIIIII__xint_int_int_int_int_int ; jsig IIIIIII>I
    add rsp, 56
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L28:
    jmp .L24
.L25:
.L22:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_x2 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_y2 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, [rbp-56]
    sub rax, [rbp-40]
    movsxd rax, eax
    push rax
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-64]
    sub rax, [rbp-48]
    movsxd rax, eax
    push rax
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setge al
    movzx eax, al
    mov [rbp-72], rax
    xor eax, eax
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_size ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-80], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L29:
    xor eax, eax
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_thickness ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, 1
    mov [rbp-96], rax
.L30:
    cmp qword [rbp-96], 0
    jnz .L32
    mov rax, [rbp-88]
    add rax, 1
    movsxd rax, eax
    mov [rbp-88], rax
.L32:
    mov qword [rbp-96], 0
    push qword [rbp-8]
    mov rax, [rbp-88]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_size ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_thickness ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L33
    jmp .L31
.L33:
    push qword [rbp-8]
    cmp qword [rbp-88], 0
    jl .L35
    mov rax, [rbp-88]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_size ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L35
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_opacity ; jsig I>I
    add rsp, 8
    cmp rax, 255
    jge .L35
    mov eax, 1
    jmp .L36
.L35:
    xor eax, eax
.L36:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
    jmp .L30
.L34:
    cmp qword [rbp-88], 0
    jl .L39
    mov rax, [rbp-88]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_size ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L37
.L39:
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_outline ; jsig I>I
    add rsp, 8
    jmp .L38
.L37:
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Stroke__uget_fill ; jsig I>I
    add rsp, 8
.L38:
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    cmp qword [rbp-104], 0
    jge .L40
    jmp .L30
.L40:
    push qword [rbp-16]
    mov rax, 4278190080
    movsxd rax, eax
    or rax, [rbp-104]
    push rax
    call f_jm_setColor_1__hI__xint ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L41
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L41:
    cmp qword [rbp-72], 0
    jz .L42
    xor eax, eax
    jmp .L43
.L42:
    mov rax, [rbp-80]
    add rax, [rbp-88]
    movsxd rax, eax
.L43:
    mov [rbp-112], rax
    cmp qword [rbp-72], 0
    jz .L44
    mov rax, [rbp-80]
    add rax, [rbp-88]
    movsxd rax, eax
    jmp .L45
.L44:
    xor eax, eax
.L45:
    mov [rbp-120], rax
    push qword [rbp-16]
    mov rax, [rbp-40]
    add rax, [rbp-112]
    movsxd rax, eax
    push rax
    mov rax, [rbp-48]
    add rax, [rbp-120]
    movsxd rax, eax
    push rax
    mov rax, [rbp-56]
    add rax, [rbp-112]
    movsxd rax, eax
    push rax
    mov rax, [rbp-64]
    add rax, [rbp-120]
    movsxd rax, eax
    push rax
    call f_jm_drawLine_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L46
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L46:
    jmp .L30
.L31:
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

; jclass GDPrimitiveDrawing_Band extends Animation
; jfield GDPrimitiveDrawing_Band x upper lower fill outline thickness
; jreflect GDPrimitiveDrawing_Band x:18:int[] upper:18:int[] lower:18:int[] fill:18:int outline:18:int thickness:18:int
; jprim GDPrimitiveDrawing_Band fill outline thickness
; jfref GDPrimitiveDrawing_Band x:int[] upper:int[] lower:int[]
; jouter GDPrimitiveDrawing_Band GDPrimitiveDrawing
section .data
g_GDPrimitiveDrawing_Band__sinit: dq 0
section .text
f_GDPrimitiveDrawing_Band__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDPrimitiveDrawing_Band__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDPrimitiveDrawing_Band__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    call f_Animation__clinit ; jsig >I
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
f_GDPrimitiveDrawing_Band__initFields: ; jsig I>I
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
f_GDPrimitiveDrawing_Band__init_4: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 40
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp+48]
    call f_Animation__init_0 ; jsig I>I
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
    push qword [rbp+48]
    call f_GDPrimitiveDrawing_Band__initFields ; jsig I>I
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
    push qword [rbp+48]
    push qword [rbp-16]
    call f_GDPrimitiveDrawing_Band__uset_x ; jsig II>I
    add rsp, 16
    push qword [rbp+48]
    push qword [rbp-24]
    call f_GDPrimitiveDrawing_Band__uset_upper ; jsig II>I
    add rsp, 16
    push qword [rbp+48]
    push qword [rbp-32]
    call f_GDPrimitiveDrawing_Band__uset_lower ; jsig II>I
    add rsp, 16
    push qword [rbp+48]
    push qword [rbp-40]
    call f_jgetf_filled__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-40]
    call f_jgetf_fillOpacity__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L3
    push qword [rbp-40]
    call f_jgetf_fill__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing ; jsig I>I
    add rsp, 8
    jmp .L4
.L3:
    mov rax, -1
.L4:
    push rax
    call f_GDPrimitiveDrawing_Band__uset_fill ; jsig II>I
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
    push qword [rbp+48]
    push qword [rbp-40]
    call f_jgetf_outlineOpacity__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L6
    push qword [rbp-40]
    call f_jgetf_outline__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing ; jsig I>I
    add rsp, 8
    jmp .L7
.L6:
    mov rax, -1
.L7:
    push rax
    call f_GDPrimitiveDrawing_Band__uset_outline ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+48]
    push qword [rbp-40]
    call f_jgetf_outlineSize__of_org_dallbinary_dgame_dlayer_dGDPrimitiveDrawing ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPrimitiveDrawing_Band__uset_thickness ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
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
f_GDPrimitiveDrawing_Band__new_4: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDPrimitiveDrawing_Band__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDPrimitiveDrawing_Band
    push jsize_GDPrimitiveDrawing_Band
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+40]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDPrimitiveDrawing_Band__init_4 ; jsig IIIII>I
    add rsp, 40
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
f_GDPrimitiveDrawing_Band__m_paintXY_3__pOII__xGraphics_int_int: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 128
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_fill ; jsig I>I
    add rsp, 8
    test rax, rax
    setge al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-16]
    mov rax, 4278190080
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_fill ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jm_setColor_1__hI__xint ; jsig II>I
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
    push qword [rbp-16]
    call f_jm_getClipX_0 ; jsig I>I
    add rsp, 8
    sub rax, [rbp-24]
    movsxd rax, eax
    mov [rbp-40], rax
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
    mov rax, [rbp-40]
    push rax
    push qword [rbp-16]
    call f_jm_getClipWidth_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-48], rax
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
    mov rax, 1
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L5:
    cmp qword [rbp-64], 0
    jnz .L7
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L7:
    mov qword [rbp-64], 0
    push qword [rbp-8]
    mov rax, [rbp-56]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_x ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L8
    jmp .L6
.L8:
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_x ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-56]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_x ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    sub rax, [rbp-72]
    movsxd rax, eax
    mov [rbp-80], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp-48]
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_x ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp-40]
    push qword [rbp-72]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L12:
    cmp qword [rbp-104], 0
    jnz .L14
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L14:
    mov qword [rbp-104], 0
    mov rax, [rbp-96]
    cmp rax, [rbp-88]
    jl .L15
    jmp .L13
.L15:
    mov rax, [rbp-96]
    sub rax, [rbp-72]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-80]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-112], rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_upper ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-56]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-112]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_upper ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_upper ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-56]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-120], rax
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
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_lower ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-56]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-112]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_lower ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_lower ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-56]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-128], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
    push qword [rbp-16]
    mov rax, [rbp-24]
    add rax, [rbp-96]
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    add rax, [rbp-120]
    movsxd rax, eax
    push rax
    mov rax, [rbp-24]
    add rax, [rbp-96]
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    add rax, [rbp-128]
    movsxd rax, eax
    push rax
    call f_jm_drawLine_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
    jmp .L12
.L13:
    jmp .L5
.L6:
    cmp qword [g_jexc], 0
    je .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
.L1:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_outline ; jsig I>I
    add rsp, 8
    test rax, rax
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
    push qword [rbp-16]
    mov rax, 4278190080
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_outline ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jm_setColor_1__hI__xint ; jsig II>I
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
    xor eax, eax
    mov [rbp-40], rax
    mov rax, 1
    mov [rbp-48], rax
.L22:
    cmp qword [rbp-48], 0
    jnz .L24
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
.L24:
    mov qword [rbp-48], 0
    push qword [rbp-8]
    mov rax, [rbp-40]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_thickness ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L25
    jmp .L23
.L25:
    mov rax, 1
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L26:
    cmp qword [rbp-64], 0
    jnz .L28
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L28:
    mov qword [rbp-64], 0
    push qword [rbp-8]
    mov rax, [rbp-56]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_x ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L29
    jmp .L27
.L29:
    push qword [rbp-16]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_x ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-56]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_upper ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-56]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    sub rax, [rbp-40]
    movsxd rax, eax
    push rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_x ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_upper ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    sub rax, [rbp-40]
    movsxd rax, eax
    push rax
    call f_jm_drawLine_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L30
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L30:
    push qword [rbp-16]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_x ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-56]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_lower ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-56]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    add rax, [rbp-40]
    movsxd rax, eax
    push rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_x ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_lower ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    add rax, [rbp-40]
    movsxd rax, eax
    push rax
    call f_jm_drawLine_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L31:
    jmp .L26
.L27:
    cmp qword [g_jexc], 0
    je .L32
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L32:
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_x ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L33
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L33:
    push qword [rbp-16]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_x ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    add rax, [rbp-40]
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_upper ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_x ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    add rax, [rbp-40]
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDPrimitiveDrawing_Band__uget_lower ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_drawLine_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L34
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L34:
    jmp .L22
.L23:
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

