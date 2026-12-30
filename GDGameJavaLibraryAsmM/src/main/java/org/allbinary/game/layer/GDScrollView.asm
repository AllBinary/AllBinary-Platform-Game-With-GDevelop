; Generated Code Do Not Modify
; jpackage org.allbinary.game.layer

; jclass GDScrollView extends Object
; jfield GDScrollView width height track thumb stride limit pixels view pointer start initial thumbDrag page offset
; jreflect GDScrollView width:2:int height:2:int track:2:int thumb:2:int stride:2:int limit:2:int pixels:2:int[] view:2:int[] pointer:2:int start:2:int initial:2:int thumbDrag:2:boolean page:2:boolean offset:66:int
; jprim GDScrollView width height track thumb stride limit pointer start initial thumbDrag page offset
; jfref GDScrollView pixels:int[] view:int[]
section .data
g_GDScrollView__sinit: dq 0
g_GDScrollView__sv_EMPTY: dq 0
section .text
f_GDScrollView__sget_EMPTY: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDScrollView__clinit ; jsig >I
    push qword [g_GDScrollView__sv_EMPTY]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDScrollView__sset_EMPTY: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDScrollView__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDScrollView__sv_EMPTY]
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
f_GDScrollView__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDScrollView__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDScrollView__sinit], 1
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
    lea rax, [g_GDScrollView__sv_EMPTY]
    push rax
    call f_GDScrollView__new_0 ; jsig >I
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
f_GDScrollView__initFields: ; jsig I>I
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
    call f_GDScrollView__uset_pixels ; jsig II>I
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
    push 0
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDScrollView__uset_view ; jsig II>I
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
    push -1
    call f_GDScrollView__uset_pointer ; jsig II>I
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
f_GDScrollView__init_0: ; jsig I>I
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
    call f_GDScrollView__initFields ; jsig I>I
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
f_GDScrollView__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDScrollView__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDScrollView
    push jsize_GDScrollView
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDScrollView__init_0 ; jsig I>I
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
f_GDScrollView__init_5: ; jsig IIIIII>I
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
    call f_GDScrollView__initFields ; jsig I>I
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
    push qword [rbp-16]
    call f_GDWorldImage__s_load_1__hS__xString ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    push qword [rbp+56]
    push qword [rbp-24]
    call f_GDScrollView__uset_width ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp-32]
    call f_GDScrollView__uset_height ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp-40]
    call f_GDScrollView__uset_track ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp-48]
    call f_GDScrollView__uset_thumb ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp-56]
    call f_jm_getWidth_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDScrollView__uset_stride ; jsig II>I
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
    push qword [rbp+56]
    push qword [rbp-56]
    call f_jm_getHeight_0 ; jsig I>I
    add rsp, 8
    sub rax, [rbp-32]
    movsxd rax, eax
    push rax
    call f_GDScrollView__uset_limit ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp+56]
    call f_GDScrollView__uget_limit ; jsig I>I
    add rsp, 8
    test rax, rax
    jl .L9
    push qword [rbp+56]
    call f_GDScrollView__uget_stride ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-24]
    add rax, [rbp-40]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L9
    mov rax, [rbp-48]
    cmp rax, [rbp-32]
    jle .L7
.L9:
    mov eax, 1
    jmp .L8
.L7:
    xor eax, eax
.L8:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp-16]
    call f_IllegalArgumentException__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I>I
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
.L6:
    push qword [rbp+56]
    push qword [rbp+56]
    call f_GDScrollView__uget_stride ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_getHeight_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDScrollView__uset_pixels ; jsig II>I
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
    push qword [rbp+56]
    mov rax, [rbp-24]
    imul rax, [rbp-32]
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDScrollView__uset_view ; jsig II>I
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
    push qword [rbp-56]
    push qword [rbp+56]
    call f_GDScrollView__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp+56]
    call f_GDScrollView__uget_stride ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push 0
    push qword [rbp+56]
    call f_GDScrollView__uget_stride ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_getHeight_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getRGB_7__hAIIIIII__xintA_int_int_int_int_int_int ; jsig IIIIIIII>I
    add rsp, 64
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
f_GDScrollView__new_5: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDScrollView__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDScrollView
    push jsize_GDScrollView
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+48]
    push qword [rbp+40]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDScrollView__init_5 ; jsig IIIIII>I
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
f_GDScrollView__m_position_0: ; jsig I>I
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
    call f_GDScrollView__uget_offset ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDScrollView__m_range_0: ; jsig I>I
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
    call f_GDScrollView__uget_limit ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDScrollView__m_thumbY_1__pI: ; jsig II>I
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
    call f_GDScrollView__uget_limit ; jsig I>I
    add rsp, 8
    test rax, rax
    jne .L1
    xor eax, eax
    jmp .L2
.L1:
    mov rax, [rbp-16]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDScrollView__uget_height ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDScrollView__uget_thumb ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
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
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDScrollView__uget_limit ; jsig I>I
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
    call f_Math__s_roundFloat_1 ; jsig I>I
    add rsp, 8
.L2:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDScrollView__m_drag_5__pIIIIZ: ; jsig IIIIII>I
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
    call f_GDScrollView__uget_limit ; jsig I>I
    add rsp, 8
    test rax, rax
    je .L4
    cmp qword [rbp-24], 0
    jl .L4
    cmp qword [rbp-32], 0
    jl .L4
    mov rax, [rbp-24]
    push rax
    push qword [rbp+56]
    call f_GDScrollView__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L4
    mov rax, [rbp-32]
    push rax
    push qword [rbp+56]
    call f_GDScrollView__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L2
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
    push qword [rbp-8]
    push qword [rbp+56]
    call f_GDScrollView__uget_pointer ; jsig I>I
    add rsp, 8
    cmp rax, -1
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp+56]
    push qword [rbp-16]
    call f_GDScrollView__uset_pointer ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp+56]
    call f_GDScrollView__uget_offset ; jsig I>I
    add rsp, 8
    push rax
    call f_GDScrollView__uset_initial ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+56]
    push qword [rbp-32]
    call f_GDScrollView__uset_start ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp+56]
    call f_GDScrollView__uget_track ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L6
    mov rax, [rbp-24]
    push rax
    push qword [rbp+56]
    call f_GDScrollView__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+56]
    call f_GDScrollView__uget_track ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L6
    mov eax, 1
    jmp .L7
.L6:
    xor eax, eax
.L7:
    push rax
    call f_GDScrollView__uset_thumbDrag ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+56]
    push qword [rbp+56]
    call f_GDScrollView__uget_offset ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_thumbY_1__hI__xint__of_org_dallbinary_dgame_dlayer_dGDScrollView ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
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
    push qword [rbp+56]
    push qword [rbp+56]
    call f_GDScrollView__uget_thumbDrag ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L9
    mov rax, [rbp-32]
    cmp rax, [rbp-56]
    jl .L11
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-56]
    push rax
    push qword [rbp+56]
    call f_GDScrollView__uget_thumb ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L9
.L11:
    mov eax, 1
    jmp .L10
.L9:
    xor eax, eax
.L10:
    push rax
    call f_GDScrollView__uset_page ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
.L5:
    push qword [rbp-8]
    push qword [rbp+56]
    call f_GDScrollView__uget_pointer ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-16]
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp-8]
    push qword [rbp+56]
    call f_GDScrollView__uget_page ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    cmp qword [rbp-48], 0
    jz .L14
    push qword [rbp+56]
    mov rax, [rbp-40]
    push rax
    push qword [rbp+56]
    push qword [rbp+56]
    call f_GDScrollView__uget_initial ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_thumbY_1__hI__xint__of_org_dallbinary_dgame_dlayer_dGDScrollView ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L15
    xor eax, eax
    jmp .L16
.L15:
    push qword [rbp+56]
    call f_GDScrollView__uget_limit ; jsig I>I
    add rsp, 8
.L16:
    push rax
    call f_GDScrollView__uset_offset ; jsig II>I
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
.L14:
    jmp .L18
.L13:
    mov rax, [rbp-40]
    push rax
    push qword [rbp+56]
    call f_GDScrollView__uget_start ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+56]
    call f_GDScrollView__uget_thumbDrag ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L19
    mov rax, [rbp-56]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp+56]
    call f_GDScrollView__uget_limit ; jsig I>I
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
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push 1
    push qword [rbp+56]
    call f_GDScrollView__uget_height ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+56]
    call f_GDScrollView__uget_thumb ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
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
    call f_Math__s_roundFloat_1 ; jsig I>I
    add rsp, 8
    jmp .L20
.L19:
    xor eax, eax
    sub rax, [rbp-56]
    movsxd rax, eax
.L20:
    mov [rbp-64], rax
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
    push qword [rbp+56]
    push 0
    push qword [rbp+56]
    call f_GDScrollView__uget_limit ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+56]
    call f_GDScrollView__uget_initial ; jsig I>I
    add rsp, 8
    add rax, [rbp-64]
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDScrollView__uset_offset ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
.L18:
    cmp qword [rbp-48], 0
    jz .L22
    push qword [rbp+56]
    push -1
    call f_GDScrollView__uset_pointer ; jsig II>I
    add rsp, 16
.L22:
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
f_GDScrollView__m_end_0: ; jsig I>I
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
    push -1
    call f_GDScrollView__uset_pointer ; jsig II>I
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
f_GDScrollView__m_paint_3__pOII__xGraphics_int_int: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 112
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
    call f_GDScrollView__uget_offset ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+40]
    push qword [rbp-40]
    call f_jm_thumbY_1__hI__xint__of_org_dallbinary_dgame_dlayer_dGDScrollView ; jsig II>I
    add rsp, 16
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
    push qword [rbp+40]
    call f_GDScrollView__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDScrollView__uget_track ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    xor eax, eax
    mov [rbp-64], rax
    mov rax, 1
    mov [rbp-72], rax
.L2:
    cmp qword [rbp-72], 0
    jnz .L4
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    mov [rbp-64], rax
.L4:
    mov qword [rbp-72], 0
    push qword [rbp-8]
    mov rax, [rbp-64]
    push rax
    push qword [rbp+40]
    call f_GDScrollView__uget_height ; jsig I>I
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
    jnz .L5
    jmp .L3
.L5:
    mov rax, [rbp-64]
    push rax
    push qword [rbp+40]
    call f_GDScrollView__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    mov [rbp-80], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+40]
    call f_GDScrollView__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-40]
    add rax, [rbp-64]
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDScrollView__uget_stride ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDScrollView__uget_view ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    push qword [rbp-56]
    call f_jr_arraycopy ; jsig IIIII>I
    add rsp, 40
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
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDScrollView__uget_track ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    jmp .L2
.L7:
    push qword [rbp+40]
    call f_GDScrollView__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-64]
    push rax
    push qword [rbp+40]
    call f_GDScrollView__uget_stride ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    add rax, [rbp-56]
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDScrollView__uget_view ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-80]
    add rax, [rbp-56]
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDScrollView__uget_track ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_arraycopy ; jsig IIIII>I
    add rsp, 40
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
    push qword [rbp-8]
    mov rax, [rbp-64]
    cmp rax, [rbp-48]
    jl .L10
    mov rax, [rbp-64]
    push rax
    mov rax, [rbp-48]
    push rax
    push qword [rbp+40]
    call f_GDScrollView__uget_thumb ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L10
    mov eax, 1
    jmp .L11
.L10:
    xor eax, eax
.L11:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    mov rax, [rbp-64]
    sub rax, [rbp-48]
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDScrollView__uget_stride ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDScrollView__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    xor eax, eax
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
    push qword [rbp-8]
    mov rax, [rbp-96]
    push rax
    push qword [rbp+40]
    call f_GDScrollView__uget_track ; jsig I>I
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
    jnz .L15
    jmp .L13
.L15:
    push qword [rbp+40]
    call f_GDScrollView__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-88]
    add rax, [rbp-96]
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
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
    push qword [rbp-112]
    push 24
    call f_jiushr ; jsig II>I
    add rsp, 16
    cmp rax, 127
    jle .L17
    push qword [rbp+40]
    call f_GDScrollView__uget_view ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-80]
    add rax, [rbp-56]
    movsxd rax, eax
    add rax, [rbp-96]
    movsxd rax, eax
    push rax
    push qword [rbp-112]
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
.L17:
    jmp .L12
.L13:
.L9:
    jmp .L2
.L3:
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDScrollView__uget_view ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp+40]
    call f_GDScrollView__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp+40]
    call f_GDScrollView__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDScrollView__uget_height ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jm_drawRGB_8__hAIIIIIIZ__xintA_int_int_int_int_int_int_boolean ; jsig IIIIIIIII>I
    add rsp, 72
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

