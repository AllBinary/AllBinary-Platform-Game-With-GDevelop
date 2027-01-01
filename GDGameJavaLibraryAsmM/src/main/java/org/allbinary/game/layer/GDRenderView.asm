; Generated Code Do Not Modify
; jpackage org.allbinary.game.layer

; jclass GDRenderView extends Object
; jfield GDRenderView layers left top width height excluded projectPart
; jreflect GDRenderView layers:2:AllBinaryGameLayerManager left:1:int top:1:int width:2:int height:2:int excluded:2:String projectPart:2:String
; jprim GDRenderView left top width height
; jfref GDRenderView layers:AllBinaryGameLayerManager excluded:String projectPart:String
section .data
g_GDRenderView__sinit: dq 0
g_GDRenderView__sv_EMPTY: dq 0
section .text
f_GDRenderView__sget_EMPTY: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDRenderView__clinit ; jsig >I
    push qword [g_GDRenderView__sv_EMPTY]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDRenderView__sset_EMPTY: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDRenderView__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDRenderView__sv_EMPTY]
    push rax
    push qword [rbp+16]
    call f_jr_sset ; jsig II>I
    add rsp, 16
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDRenderView__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDRenderView__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDRenderView__sinit], 1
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
    lea rax, [g_GDRenderView__sv_EMPTY]
    push rax
    call f_GDRenderView__new_0 ; jsig >I
    push rax
    call f_jr_sset ; jsig II>I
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
; jstr d41d8cd98f00b204e980 0
f_GDRenderView__initFields: ; jsig I>I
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
    call f_AllBinaryGameLayerManager__s_getNullInstance_0 ; jsig >I
    push rax
    call f_GDRenderView__uset_layers ; jsig II>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDRenderView__uset_excluded ; jsig II>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDRenderView__uset_projectPart ; jsig II>I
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
f_GDRenderView__init_0: ; jsig I>I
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
    push qword [rbp+16]
    call f_GDRenderView__initFields ; jsig I>I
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
f_GDRenderView__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDRenderView__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDRenderView
    push jsize_GDRenderView
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDRenderView__init_0 ; jsig I>I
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
f_GDRenderView__m_showProject_3__pSII: ; jsig IIII>I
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
    push qword [rbp+40]
    push qword [rbp-24]
    call f_GDRenderView__uset_width ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-32]
    call f_GDRenderView__uset_height ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-16]
    call f_GDRenderView__uset_projectPart ; jsig II>I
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
f_GDRenderView__m_capture_6__pOIIIIS__xAllBinaryGameLayerManager_int_int_int_int_String: ; jsig IIIIIII>I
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
    push qword [rbp+64]
    push qword [rbp-16]
    call f_GDRenderView__uset_layers ; jsig II>I
    add rsp, 16
    push qword [rbp+64]
    push qword [rbp-24]
    call f_GDRenderView__uset_left ; jsig II>I
    add rsp, 16
    push qword [rbp+64]
    push qword [rbp-32]
    call f_GDRenderView__uset_top ; jsig II>I
    add rsp, 16
    push qword [rbp+64]
    push qword [rbp-40]
    call f_GDRenderView__uset_width ; jsig II>I
    add rsp, 16
    push qword [rbp+64]
    push qword [rbp-48]
    call f_GDRenderView__uset_height ; jsig II>I
    add rsp, 16
    push qword [rbp+64]
    push qword [rbp-56]
    call f_GDRenderView__uset_excluded ; jsig II>I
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
f_GDRenderView__m_paint_5__pOIIII__xGraphics_int_int_int_int: ; jsig IIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 176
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
    xor eax, eax
    mov [rbp-56], rax
    push qword [rbp-8]
    push qword [rbp+56]
    call f_GDRenderView__uget_projectPart ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-16]
    call f_jm_getColor_0 ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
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
    call f_GDProjectEditor__s_getInstance_0 ; jsig >I
    push rax
    push qword [rbp-16]
    push qword [rbp+56]
    call f_GDRenderView__uget_projectPart ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp+56]
    call f_GDRenderView__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+56]
    call f_GDRenderView__uget_height ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_paintPart_6__hOSIIII__xGraphics_String_int_int_int_int ; jsig IIIIIII>I
    add rsp, 56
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
    push qword [rbp-16]
    push qword [rbp-64]
    call f_jm_setColor_1__hI__xint ; jsig II>I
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
    push qword [rbp-8]
    push 1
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
    push qword [rbp-8]
    push qword [rbp+56]
    call f_GDRenderView__uget_width ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L10
    push qword [rbp+56]
    call f_GDRenderView__uget_height ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L10
    cmp qword [rbp-40], 0
    jle .L10
    cmp qword [rbp-48], 0
    jg .L8
.L10:
    mov eax, 1
    jmp .L9
.L8:
    xor eax, eax
.L9:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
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
    mov [rbp-64], rax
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
    push qword [rbp-16]
    call f_jm_getClipY_0 ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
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
    push qword [rbp-16]
    call f_jm_getClipWidth_0 ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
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
    push qword [rbp-16]
    call f_jm_getClipHeight_0 ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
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
    mov rax, [rbp-64]
    add rax, [rbp-80]
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-24]
    cmp rax, rcx
    jge .L16
    mov rax, [rbp-72]
    add rax, [rbp-88]
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-32]
    cmp rax, rcx
    jge .L16
    mov rax, [rbp-24]
    add rax, [rbp-40]
    movsxd rax, eax
    cmp rax, [rbp-64]
    jle .L16
    mov rax, [rbp-32]
    add rax, [rbp-48]
    movsxd rax, eax
    cmp rax, [rbp-72]
    jg .L15
.L16:
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
    call f_GDCameraProjection__s_getInstance_0 ; jsig >I
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-96]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    call f_jm_clipViewport_5__hOIIII__xGraphics_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    mov [rbp-104], rax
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
    xor eax, eax
    mov [rbp-112], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-120], rax
    xor eax, eax
    mov [rbp-128], rax
.L19:
.L21:
    lea rax, [rbp-112]
    push rax
    push qword [rbp-96]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    mov rax, [rbp-40]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp+56]
    call f_GDRenderView__uget_width ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, [rbp-48]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp+56]
    call f_GDRenderView__uget_height ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jm_viewport_5__hOIIDD__xGraphics_int_int_float_float ; jsig IIIIII>I
    add rsp, 48
    push rax
    call f_jasg ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L23
    jmp .L22
.L23:
    cmp qword [rbp-112], 0
    jnz .L24
    mov qword [rbp-56], 0
    mov qword [rbp-128], 3
    jmp .L20
.L24:
    call f_jr_lmark ; jsig >I
    mov [rbp-136], rax
    push qword [rbp+56]
    call f_GDRenderView__uget_layers ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getSize_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    mov [rbp-144], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L25
    jmp .L22
.L25:
    call f_jr_lmark ; jsig >I
    mov [rbp-152], rax
    mov rax, 1
    mov [rbp-160], rax
.L26:
    push qword [rbp-152]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-160], 0
    jnz .L28
    mov rax, [rbp-144]
    sub rax, 1
    movsxd rax, eax
    mov [rbp-144], rax
.L28:
    mov qword [rbp-160], 0
    cmp qword [rbp-144], 0
    jge .L29
    jmp .L27
.L29:
    call f_jr_lmark ; jsig >I
    mov [rbp-168], rax
    push qword [rbp-8]
    push qword [rbp+56]
    call f_GDRenderView__uget_layers ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-144]
    call f_jm_getLayerAt_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDGameLayer
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L30
    jmp .L26
    jmp .L31
.L30:
    cmp qword [g_jexc], 0
    je .L32
    jmp .L22
.L32:
.L31:
    push qword [rbp+56]
    call f_GDRenderView__uget_layers ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-144]
    call f_jm_getLayerAt_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L33
    jmp .L22
.L33:
    push qword [rbp-8]
    push qword [rbp-176]
    call f_jm_isVisible_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L37
    push qword [rbp-176]
    call f_jm_isDestroyed_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L37
    push qword [rbp-176]
    call f_jgetf_renderView__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_GDRenderView__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L37
    push qword [rbp+56]
    call f_GDRenderView__uget_excluded ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-176]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_name__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L35
.L37:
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
    jmp .L26
    jmp .L38
.L34:
    cmp qword [g_jexc], 0
    je .L39
    jmp .L22
.L39:
.L38:
    push qword [rbp-176]
    push qword [rbp-16]
    push qword [rbp+56]
    call f_GDRenderView__uget_left ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+56]
    call f_GDRenderView__uget_top ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jm_paintView_4__hOIIZ__xGraphics_int_int_boolean ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L40
    jmp .L22
.L40:
    push qword [rbp-168]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L26
.L27:
    push qword [rbp-136]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L22
    jmp .L21
.L22:
    push qword [rbp-120]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L20
    jmp .L19
.L20:
    push qword [rbp-120]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    call f_jr_excTake ; jsig >I
    mov [rbp-136], rax
    push qword [rbp-136]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    cmp qword [rbp-112], 0
    jz .L41
    push qword [rbp-96]
    push qword [rbp-16]
    mov rax, 4607182418800017408 ; 1.0
    push rax
    call f_jm_transform_2__hOD__xGraphics_double ; jsig III>I
    add rsp, 24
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
.L41:
    push qword [rbp-96]
    push qword [rbp-16]
    push qword [rbp-104]
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-80]
    push qword [rbp-88]
    call f_jm_restoreViewport_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIIII>I
    add rsp, 56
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
    push qword [rbp-136]
    call f_jr_excSet ; jsig I>I
    add rsp, 8
    push qword [rbp-120]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L44
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L44:
    cmp qword [rbp-128], 3
    jne .L45
    push qword [rbp-8]
    push qword [rbp-56]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L45:
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

