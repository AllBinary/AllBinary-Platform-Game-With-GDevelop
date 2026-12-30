; Generated Code Do Not Modify
; jpackage org.allbinary.game.layer

; jclass GDButtonEffect extends Object
; jfield GDButtonEffect mode state target easing start duration from to value color fromColor toColor source output width height drawWidth drawHeight thickness edge outlined outline
; jreflect GDButtonEffect mode:2:String state:2:String target:2:String easing:2:String start:2:long duration:2:long from:2:double to:2:double value:2:double color:2:int fromColor:2:int toColor:2:int source:2:int[] output:2:int[] width:2:int height:2:int drawWidth:2:int drawHeight:2:int thickness:2:int edge:2:int outlined:2:boolean outline:2:int[]
; jprim GDButtonEffect start duration from to value color fromColor toColor width height drawWidth drawHeight thickness edge outlined
; jfref GDButtonEffect mode:String state:String target:String easing:String source:int[] output:int[] outline:int[]
section .data
g_GDButtonEffect__sinit: dq 0
g_GDButtonEffect__sv_EMPTY: dq 0
section .text
f_GDButtonEffect__sget_EMPTY: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDButtonEffect__clinit ; jsig >I
    push qword [g_GDButtonEffect__sv_EMPTY]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDButtonEffect__sset_EMPTY: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDButtonEffect__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDButtonEffect__sv_EMPTY]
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
f_GDButtonEffect__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDButtonEffect__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDButtonEffect__sinit], 1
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
    lea rax, [g_GDButtonEffect__sv_EMPTY]
    push rax
    call f_GDButtonEffect__new_0 ; jsig >I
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
f_GDButtonEffect__initFields: ; jsig I>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDButtonEffect__uset_mode ; jsig II>I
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
    call f_GDButtonEffect__uset_state ; jsig II>I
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
    call f_GDButtonEffect__uset_target ; jsig II>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDButtonEffect__uset_easing ; jsig II>I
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
    push 16777215
    call f_GDButtonEffect__uset_color ; jsig II>I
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
    push 0
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDButtonEffect__uset_source ; jsig II>I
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
    push 0
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDButtonEffect__uset_output ; jsig II>I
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
    push 0
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDButtonEffect__uset_outline ; jsig II>I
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
f_GDButtonEffect__init_0: ; jsig I>I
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
    call f_GDButtonEffect__initFields ; jsig I>I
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
f_GDButtonEffect__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDButtonEffect__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDButtonEffect
    push jsize_GDButtonEffect
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDButtonEffect__init_0 ; jsig I>I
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
; jstr 9433c305e33de3f8d7ba 19 66 117 116 116 111 110 65 110 105 109 97 116 105 111 110 78 97 109 101
; jstr 213c3293c8cfa2f1c8a9 16 66 117 116 116 111 110 65 110 103 108 101 84 119 101 101 110
f_GDButtonEffect__init_4: ; jsig IIIII>I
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
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp+48]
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
    push qword [rbp+48]
    call f_GDButtonEffect__initFields ; jsig I>I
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
    call f_GDButtonEffect__uset_mode ; jsig II>I
    add rsp, 16
    push qword [rbp+48]
    push qword [rbp-32]
    call f_GDButtonEffect__uset_thickness ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push qword [rbp-40]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp+48]
    push qword [rbp-40]
    call f_GDRichText__s_rgb_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_GDButtonEffect__uset_edge ; jsig II>I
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
    jmp .L5
.L3:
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
    push qword [rbp-16]
    lea rax, [jlso_9433c305e33de3f8d7ba]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L10
    push qword [rbp-16]
    lea rax, [jlso_213c3293c8cfa2f1c8a9]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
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
    jmp .L11
.L7:
    cmp qword [g_jexc], 0
    je .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
.L11:
    push qword [rbp-24]
    call f_GDWorldImage__s_load_1__hS__xString ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp+48]
    push qword [rbp-48]
    call f_jm_getWidth_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDButtonEffect__uset_width ; jsig II>I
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
    push qword [rbp+48]
    push qword [rbp-48]
    call f_jm_getHeight_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDButtonEffect__uset_height ; jsig II>I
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
    push qword [rbp+48]
    push qword [rbp+48]
    call f_GDButtonEffect__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDButtonEffect__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDButtonEffect__uset_source ; jsig II>I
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
    push qword [rbp-48]
    push qword [rbp+48]
    call f_GDButtonEffect__uget_source ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp+48]
    call f_GDButtonEffect__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push 0
    push qword [rbp+48]
    call f_GDButtonEffect__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDButtonEffect__uget_height ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getRGB_7__hAIIIIII__xintA_int_int_int_int_int_int ; jsig IIIIIIII>I
    add rsp, 64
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
f_GDButtonEffect__new_4: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDButtonEffect__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDButtonEffect
    push jsize_GDButtonEffect
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+40]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDButtonEffect__init_4 ; jsig IIIII>I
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
f_GDButtonEffect__m_target_0: ; jsig I>I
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
    call f_GDButtonEffect__uget_target ; jsig I>I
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
f_GDButtonEffect__m_value_0: ; jsig I>I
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
    call f_GDButtonEffect__uget_value ; jsig I>I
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
f_GDButtonEffect__m_color_0: ; jsig I>I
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
    call f_GDButtonEffect__uget_color ; jsig I>I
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
; jstr f0d0cf51da5d29e77495 11 101 97 115 101 79 117 116 81 117 97 100
; jstr ffdb0cdaacc484d759d1 13 101 97 115 101 73 110 79 117 116 81 117 97 100
; jstr 6c673cb3ac74e9d93624 13 101 97 115 101 79 117 116 66 111 117 110 99 101
f_GDButtonEffect__m_ease_1__pD: ; jsig II>I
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
    lea rax, [jlso_f0d0cf51da5d29e77495]
    shr rax, 3
    push rax
    push qword [rbp+24]
    call f_GDButtonEffect__uget_easing ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L2
.L1:
    cmp qword [g_jexc], 0
    je .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
.L2:
    push qword [rbp-8]
    lea rax, [jlso_ffdb0cdaacc484d759d1]
    shr rax, 3
    push rax
    push qword [rbp+24]
    call f_GDButtonEffect__uget_easing ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-8]
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    mov rax, [rbp-16]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L5
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    jmp .L6
.L5:
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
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
.L6:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L7
.L4:
    cmp qword [g_jexc], 0
    je .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
.L7:
    push qword [rbp-8]
    lea rax, [jlso_6c673cb3ac74e9d93624]
    shr rax, 3
    push rax
    push qword [rbp+24]
    call f_GDButtonEffect__uget_easing ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4613374868287651840 ; 2.75
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-16]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L10
    push qword [rbp-8]
    mov rax, 4620200636472885248 ; 7.5625
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4613374868287651840 ; 2.75
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-16]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L11
    mov rax, 4609434218613702656 ; 1.5
    jmp .L12
.L11:
    mov rax, 4612811918334230528 ; 2.5
    push rax
    mov rax, 4613374868287651840 ; 2.75
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-16]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L13
    mov rax, 4612248968380809216 ; 2.25
    jmp .L14
.L13:
    mov rax, 4613093393310941184 ; 2.625
.L14:
.L12:
    mov [rbp-24], rax
    mov rax, 4613374868287651840 ; 2.75
    mov rcx, rax
    mov rax, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-32], rax
    push qword [rbp-8]
    mov rax, 4620200636472885248 ; 7.5625
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 4609434218613702656 ; 1.5
    mov rcx, rax
    mov rax, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L15
    jne .L15
    mov rax, 4604930618986332160 ; 0.75
    jmp .L16
.L15:
    mov rax, 4612248968380809216 ; 2.25
    mov rcx, rax
    mov rax, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L17
    jne .L17
    mov rax, 4606619468846596096 ; 0.9375
    jmp .L18
.L17:
    mov rax, 4607041681311662080 ; 0.984375
.L18:
.L16:
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L19
.L9:
    cmp qword [g_jexc], 0
    je .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
.L19:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 9433c305e33de3f8d7ba 19 66 117 116 116 111 110 65 110 105 109 97 116 105 111 110 78 97 109 101
; jstr 2b9e73dc08f68ff34cdb 20 66 117 116 116 111 110 67 111 108 111 114 84 105 110 116 84 119 101 101 110
; jstr 5273c8e2062a2fc41abb 19 66 117 116 116 111 110 79 98 106 101 99 116 69 102 102 101 99 116 115
; jstr 213c3293c8cfa2f1c8a9 16 66 117 116 116 111 110 65 110 103 108 101 84 119 101 101 110
; jstr 7a110bd4da3dac76bed8 16 66 117 116 116 111 110 83 99 97 108 101 84 119 101 101 110
f_GDButtonEffect__m_update_6__pOSSLSL__xGDGameLayer_String_String_long_String_long: ; jsig IIIIIII>I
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
    push qword [rbp-24]
    push qword [rbp+64]
    call f_GDButtonEffect__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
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
    cmp qword [rbp-64], 0
    jz .L2
    push qword [rbp+64]
    push qword [rbp+64]
    call f_GDButtonEffect__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    xor eax, eax
    jmp .L4
.L3:
    mov rax, [rbp-56]
.L4:
    push rax
    call f_GDButtonEffect__uset_duration ; jsig II>I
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
    push qword [rbp+64]
    push qword [rbp-24]
    call f_GDButtonEffect__uset_state ; jsig II>I
    add rsp, 16
    push qword [rbp+64]
    push qword [rbp-40]
    call f_GDButtonEffect__uset_start ; jsig II>I
    add rsp, 16
    push qword [rbp+64]
    push qword [rbp-48]
    call f_GDButtonEffect__uset_easing ; jsig II>I
    add rsp, 16
    push qword [rbp+64]
    push qword [rbp-32]
    call f_GDButtonEffect__uset_target ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push qword [rbp+64]
    call f_GDButtonEffect__uget_mode ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_9433c305e33de3f8d7ba]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L8
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_getAnimation_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_setAnimation_1__hS__xString ; jsig II>I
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
    jz .L7
    push qword [rbp-16]
    call f_jm_resetAnimation_0 ; jsig I>I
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
    jmp .L11
.L7:
    cmp qword [g_jexc], 0
    je .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
.L11:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L13
.L6:
    cmp qword [g_jexc], 0
    je .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L14:
.L13:
    push qword [rbp-8]
    push qword [rbp+64]
    call f_GDButtonEffect__uget_mode ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_2b9e73dc08f68ff34cdb]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L15
    push qword [rbp+64]
    push qword [rbp+64]
    call f_GDButtonEffect__uget_color ; jsig I>I
    add rsp, 8
    push rax
    call f_GDButtonEffect__uset_fromColor ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+64]
    push qword [rbp-32]
    call f_GDRichText__s_rgb_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_GDButtonEffect__uset_toColor ; jsig II>I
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
    jmp .L17
.L15:
    cmp qword [g_jexc], 0
    je .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L19
.L18:
    push qword [rbp-8]
    push qword [rbp+64]
    call f_GDButtonEffect__uget_mode ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_5273c8e2062a2fc41abb]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L20
    push qword [rbp+64]
    push qword [rbp+64]
    call f_GDButtonEffect__uget_value ; jsig I>I
    add rsp, 8
    push rax
    call f_GDButtonEffect__uset_from ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+64]
    push qword [rbp-32]
    call f_Double__s_parseDouble_1__hS ; jsig I>I
    add rsp, 8
    push rax
    call f_GDButtonEffect__uset_to ; jsig II>I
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
    jmp .L22
.L20:
    cmp qword [g_jexc], 0
    je .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L23:
.L22:
.L19:
.L17:
    jmp .L24
.L2:
    push qword [rbp-8]
    push qword [rbp+64]
    call f_GDButtonEffect__uget_duration ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
.L24:
    push 0
    mov rax, [rbp-40]
    push rax
    push qword [rbp+64]
    call f_GDButtonEffect__uget_start ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    mov rax, [rbp-72]
    push rax
    push qword [rbp+64]
    call f_GDButtonEffect__uget_duration ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setge al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L26
    push qword [rbp+64]
    push 0
    call f_GDButtonEffect__uset_duration ; jsig II>I
    add rsp, 16
.L26:
    push qword [rbp+64]
    call f_GDButtonEffect__uget_duration ; jsig I>I
    add rsp, 8
    test rax, rax
    jne .L27
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L28
.L27:
    push qword [rbp+64]
    mov rax, [rbp-72]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+64]
    call f_GDButtonEffect__uget_duration ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jm_ease_1__hD__xdouble__of_org_dallbinary_dgame_dlayer_dGDButtonEffect ; jsig II>I
    add rsp, 16
.L28:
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
    push qword [rbp+64]
    push qword [rbp+64]
    call f_GDButtonEffect__uget_from ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDButtonEffect__uget_to ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDButtonEffect__uget_from ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-80]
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
    call f_GDButtonEffect__uset_value ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp+64]
    call f_GDButtonEffect__uget_mode ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_213c3293c8cfa2f1c8a9]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L30
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDButtonEffect__uget_value ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsx rax, ax
    push rax
    push qword [rbp-16]
    call f_jm_setAngle_2__hIO__xshort_GDGameLayer ; jsig III>I
    add rsp, 24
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L32
.L30:
    cmp qword [g_jexc], 0
    je .L33
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L33:
.L32:
    push qword [rbp-8]
    push qword [rbp+64]
    call f_GDButtonEffect__uget_mode ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_7a110bd4da3dac76bed8]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDButtonEffect__uget_value ; jsig I>I
    add rsp, 8
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jsetf_scaleX__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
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
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDButtonEffect__uget_value ; jsig I>I
    add rsp, 8
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jsetf_scaleY__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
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
    jmp .L37
.L34:
    cmp qword [g_jexc], 0
    je .L38
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L38:
.L37:
    push qword [rbp-8]
    push qword [rbp+64]
    call f_GDButtonEffect__uget_mode ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_2b9e73dc08f68ff34cdb]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L39
    push qword [rbp+64]
    push 0
    call f_GDButtonEffect__uset_color ; jsig II>I
    add rsp, 16
    xor eax, eax
    mov [rbp-88], rax
    mov rax, 1
    mov [rbp-96], rax
.L40:
    cmp qword [rbp-96], 0
    jnz .L42
    mov rax, [rbp-88]
    add rax, 8
    movsxd rax, eax
    mov [rbp-88], rax
.L42:
    mov qword [rbp-96], 0
    cmp qword [rbp-88], 16
    jle .L43
    jmp .L41
.L43:
    push qword [rbp+64]
    call f_GDButtonEffect__uget_fromColor ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    call f_jiushr ; jsig II>I
    add rsp, 16
    and rax, 255
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+64]
    call f_GDButtonEffect__uget_toColor ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    call f_jiushr ; jsig II>I
    add rsp, 16
    and rax, 255
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+64]
    push qword [rbp+64]
    call f_GDButtonEffect__uget_color ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-104]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-112]
    sub rax, [rbp-104]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-80]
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
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    push qword [rbp-88]
    call f_jishl ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_GDButtonEffect__uset_color ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L44
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L44:
    jmp .L40
.L41:
    jmp .L45
.L39:
    cmp qword [g_jexc], 0
    je .L46
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L46:
.L45:
    push qword [rbp+64]
    push qword [rbp-16]
    call f_jm_rasterize_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dlayer_dGDButtonEffect ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L47
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L47:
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
; jstr 7a110bd4da3dac76bed8 16 66 117 116 116 111 110 83 99 97 108 101 84 119 101 101 110
; jstr 731f7ac9493da974d2db 13 66 108 97 99 107 65 110 100 87 104 105 116 101
; jstr 30cb8b1c2517dc636b02 23 66 117 116 116 111 110 79 98 106 101 99 116 69 102 102 101 99 116 84 119 101 101 110
; jstr 799e2eda8a6426763ab3 7 79 117 116 108 105 110 101
f_GDButtonEffect__m_rasterize_1__pO__xGDGameLayer: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 152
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
    call f_GDButtonEffect__uget_source ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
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
    jmp .L2
.L1:
    cmp qword [g_jexc], 0
    je .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
.L2:
    push qword [rbp+24]
    call f_GDButtonEffect__uget_mode ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_7a110bd4da3dac76bed8]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-24], rax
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
    push 1
    cmp qword [rbp-24], 0
    jz .L5
    push qword [rbp+24]
    call f_GDButtonEffect__uget_width ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDButtonEffect__uget_value ; jsig I>I
    add rsp, 8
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
    jmp .L6
.L5:
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
.L6:
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDButtonEffect__uset_drawWidth ; jsig II>I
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
    push qword [rbp+24]
    push 1
    cmp qword [rbp-24], 0
    jz .L8
    push qword [rbp+24]
    call f_GDButtonEffect__uget_height ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDButtonEffect__uget_value ; jsig I>I
    add rsp, 8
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
    jmp .L9
.L8:
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
.L9:
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDButtonEffect__uset_drawHeight ; jsig II>I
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
    call f_GDButtonEffect__uget_drawWidth ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDButtonEffect__uget_drawHeight ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    mov [rbp-32], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDButtonEffect__uget_output ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-32]
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    push qword [rbp+24]
    push qword [rbp-32]
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDButtonEffect__uset_output ; jsig II>I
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
    jmp .L13
.L11:
    cmp qword [g_jexc], 0
    je .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L14:
.L13:
    lea rax, [jlso_731f7ac9493da974d2db]
    shr rax, 3
    push rax
    push qword [rbp+24]
    call f_GDButtonEffect__uget_target ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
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
    push qword [rbp+24]
    call f_GDButtonEffect__uget_mode ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_30cb8b1c2517dc636b02]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp+24]
    call f_GDButtonEffect__uget_value ; jsig I>I
    add rsp, 8
    jmp .L17
.L16:
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
.L17:
    mov [rbp-48], rax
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
    push qword [rbp+24]
    call f_GDButtonEffect__uget_color ; jsig I>I
    add rsp, 8
    push rax
    push 16
    call f_jishr ; jsig II>I
    add rsp, 16
    and rax, 255
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 255
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+24]
    call f_GDButtonEffect__uget_color ; jsig I>I
    add rsp, 8
    push rax
    push 8
    call f_jishr ; jsig II>I
    add rsp, 16
    and rax, 255
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 255
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+24]
    call f_GDButtonEffect__uget_color ; jsig I>I
    add rsp, 8
    and rax, 255
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 255
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    xor eax, eax
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L19:
    cmp qword [rbp-88], 0
    jnz .L21
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L21:
    mov qword [rbp-88], 0
    push qword [rbp-8]
    mov rax, [rbp-80]
    push rax
    push qword [rbp+24]
    call f_GDButtonEffect__uget_drawHeight ; jsig I>I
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
    jnz .L22
    jmp .L20
.L22:
    mov rax, [rbp-80]
    push rax
    push qword [rbp+24]
    call f_GDButtonEffect__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+24]
    call f_GDButtonEffect__uget_drawHeight ; jsig I>I
    add rsp, 8
    push rax
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    call f_GDButtonEffect__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    mov [rbp-96], rax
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
    mov [rbp-104], rax
    mov rax, 1
    mov [rbp-112], rax
.L24:
    cmp qword [rbp-112], 0
    jnz .L26
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    mov [rbp-104], rax
.L26:
    mov qword [rbp-112], 0
    push qword [rbp-8]
    mov rax, [rbp-104]
    push rax
    push qword [rbp+24]
    call f_GDButtonEffect__uget_drawWidth ; jsig I>I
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
    push qword [rbp+24]
    call f_GDButtonEffect__uget_source ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-96]
    push rax
    mov rax, [rbp-104]
    push rax
    push qword [rbp+24]
    call f_GDButtonEffect__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+24]
    call f_GDButtonEffect__uget_drawWidth ; jsig I>I
    add rsp, 8
    push rax
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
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
    push 255
    push qword [rbp-120]
    push 16
    call f_jishr ; jsig II>I
    add rsp, 16
    and rax, 255
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-128], rax
    push 255
    push qword [rbp-120]
    push 8
    call f_jishr ; jsig II>I
    add rsp, 16
    and rax, 255
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-136], rax
    push 255
    mov rax, [rbp-120]
    and rax, 255
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-144], rax
    cmp qword [rbp-40], 0
    jz .L29
    mov rax, [rbp-128]
    imul rax, rax, 299
    movsxd rax, eax
    push rax
    mov rax, [rbp-136]
    imul rax, rax, 587
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-144]
    imul rax, rax, 114
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push 1000
    call f_jidiv ; jsig II>I
    add rsp, 16
    imul rax, rax, 65793
    movsxd rax, eax
    jmp .L30
.L29:
    push qword [rbp-128]
    push 16
    call f_jishl ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-136]
    push 8
    call f_jishl ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    or rax, rcx
    or rax, [rbp-144]
.L30:
    mov [rbp-152], rax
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
    push qword [rbp+24]
    call f_GDButtonEffect__uget_output ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-80]
    push rax
    push qword [rbp+24]
    call f_GDButtonEffect__uget_drawWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    add rax, [rbp-104]
    movsxd rax, eax
    push rax
    mov rax, 4278190080
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-120]
    and rax, rcx
    or rax, [rbp-152]
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L32
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L32:
    jmp .L24
.L25:
    jmp .L19
.L20:
    push qword [rbp+24]
    lea rax, [jlso_799e2eda8a6426763ab3]
    shr rax, 3
    push rax
    push qword [rbp+24]
    call f_GDButtonEffect__uget_target ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_GDButtonEffect__uset_outlined ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDButtonEffect__uget_outlined ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDButtonEffect__uget_outline ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-32]
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L35
    push qword [rbp+24]
    push qword [rbp-32]
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDButtonEffect__uset_outline ; jsig II>I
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
    jmp .L37
.L35:
    cmp qword [g_jexc], 0
    je .L38
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L38:
.L37:
    xor eax, eax
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L39:
    cmp qword [rbp-88], 0
    jnz .L41
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L41:
    mov qword [rbp-88], 0
    mov rax, [rbp-80]
    cmp rax, [rbp-32]
    jl .L42
    jmp .L40
.L42:
    push qword [rbp+24]
    call f_GDButtonEffect__uget_outline ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    push qword [rbp+24]
    call f_GDButtonEffect__uget_output ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    mov rax, 4278190080
    movsxd rax, eax
    mov rcx, rax
    pop rax
    and rax, rcx
    push rax
    push qword [rbp+24]
    call f_GDButtonEffect__uget_edge ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    jmp .L39
.L40:
.L34:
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
f_GDButtonEffect__m_paint_3__pOII__xGraphics_int_int: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDButtonEffect__uget_output ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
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
    jmp .L2
.L1:
    cmp qword [g_jexc], 0
    je .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
.L2:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDButtonEffect__uget_outlined ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    xor eax, eax
    mov [rbp-40], rax
    mov rax, 1
    mov [rbp-48], rax
.L5:
    cmp qword [rbp-48], 0
    jnz .L7
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
.L7:
    mov qword [rbp-48], 0
    cmp qword [rbp-40], 16
    jl .L8
    jmp .L6
.L8:
    push qword [rbp+40]
    call f_GDButtonEffect__uget_thickness ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-40]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__sget_PI ; jsig >I
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_cos_1 ; jsig I>I
    add rsp, 8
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
    mov [rbp-56], rax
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
    call f_GDButtonEffect__uget_thickness ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-40]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__sget_PI ; jsig >I
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_sin_1 ; jsig I>I
    add rsp, 8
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
    mov [rbp-64], rax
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
    push qword [rbp+40]
    call f_GDButtonEffect__uget_outline ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp+40]
    call f_GDButtonEffect__uget_drawWidth ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-24]
    add rax, [rbp-56]
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    add rax, [rbp-64]
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDButtonEffect__uget_drawWidth ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDButtonEffect__uget_drawHeight ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jm_drawRGB_8__hAIIIIIIZ__xintA_int_int_int_int_int_int_boolean ; jsig IIIIIIIII>I
    add rsp, 72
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
    jmp .L5
.L6:
.L4:
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDButtonEffect__uget_output ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp+40]
    call f_GDButtonEffect__uget_drawWidth ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp+40]
    call f_GDButtonEffect__uget_drawWidth ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDButtonEffect__uget_drawHeight ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jm_drawRGB_8__hAIIIIIIZ__xintA_int_int_int_int_int_int_boolean ; jsig IIIIIIIII>I
    add rsp, 72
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

