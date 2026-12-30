; Generated Code Do Not Modify
; jpackage org.allbinary.game.layer

; jclass GDViewControl extends Object
; jfield GDViewControl width size color trackHeight low high spacing value checkbox checked readOnly topAligned border left top right bottom outline thickness drawBorder pixels lineColor filledWidth
; jreflect GDViewControl width:2:int size:2:int color:2:int trackHeight:2:int low:2:double high:2:double spacing:2:double value:2:double checkbox:2:boolean checked:2:boolean readOnly:2:boolean topAligned:2:boolean border:2:boolean left:2:int top:2:int right:2:int bottom:2:int outline:1:int thickness:1:int drawBorder:2:boolean pixels:2:int[] lineColor:2:int filledWidth:2:int
; jprim GDViewControl width size color trackHeight low high spacing value checkbox checked readOnly topAligned border left top right bottom outline thickness drawBorder lineColor filledWidth
; jfref GDViewControl pixels:int[]
section .data
g_GDViewControl__sinit: dq 0
g_GDViewControl__sv_EMPTY: dq 0
section .text
f_GDViewControl__sget_EMPTY: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDViewControl__clinit ; jsig >I
    push qword [g_GDViewControl__sv_EMPTY]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDViewControl__sset_EMPTY: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDViewControl__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDViewControl__sv_EMPTY]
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
f_GDViewControl__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDViewControl__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDViewControl__sinit], 1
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
    lea rax, [g_GDViewControl__sv_EMPTY]
    push rax
    call f_GDViewControl__new_0 ; jsig >I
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
f_GDViewControl__initFields: ; jsig I>I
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
    push 1
    call f_GDViewControl__uset_thickness ; jsig II>I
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
    call f_GDViewControl__uset_pixels ; jsig II>I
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
    call f_GDViewControl__uset_filledWidth ; jsig II>I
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
f_GDViewControl__init_0: ; jsig I>I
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
    call f_GDViewControl__initFields ; jsig I>I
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
f_GDViewControl__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDViewControl__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDViewControl
    push jsize_GDViewControl
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDViewControl__init_0 ; jsig I>I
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
; jstr 991c087eee0a2265f0a9 33 73 110 118 97 108 105 100 32 99 111 110 116 105 110 117 111 117 115 32 98 97 114 32 100 105 109 101 110 115 105 111 110 115
f_GDViewControl__m_meter_4__pIIDD: ; jsig IIIII>I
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
    cmp qword [rbp-16], 1
    jl .L2
    cmp qword [rbp-24], 1
    jl .L2
    cmp qword [rbp-16], 4096
    jg .L2
    cmp qword [rbp-24], 4096
    jg .L2
    mov rax, [rbp-16]
    imul rax, [rbp-24]
    movsxd rax, eax
    cmp rax, 4194304
    jle .L1
.L2:
    lea rax, [jlso_991c087eee0a2265f0a9]
    shr rax, 3
    push rax
    call f_IllegalArgumentException__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I>I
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
.L1:
    push qword [rbp+48]
    push qword [rbp-16]
    push qword [rbp-24]
    push 1
    push 1603539
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-32]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-40]
    call f_jm_slider_8__hIIIIDDDD__xint_int_int_int_double_double_double_double ; jsig IIIIIIIII>I
    add rsp, 72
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
    push qword [rbp+48]
    push 1
    call f_GDViewControl__uset_readOnly ; jsig II>I
    add rsp, 16
    push qword [rbp+48]
    push 1
    call f_GDViewControl__uset_topAligned ; jsig II>I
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
f_GDViewControl__m_maximum_0: ; jsig I>I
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
    call f_GDViewControl__uget_high ; jsig I>I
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
f_GDViewControl__m_isMeter_0: ; jsig I>I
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
    call f_GDViewControl__uget_topAligned ; jsig I>I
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
; jstr 9286618fe0b2c104a3fb 1 32
; jstr d41d8cd98f00b204e980 0
f_GDViewControl__m_parseColor_1__pS: ; jsig II>I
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
    push qword [rbp-16]
    lea rax, [jlso_9286618fe0b2c104a3fb]
    shr rax, 3
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jm_replace_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_GDRichText__s_rgb_1__hS__xString ; jsig I>I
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
f_GDViewControl__m_slider_8__pIIIIDDDD: ; jsig IIIIIIIII>I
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
    mov rax, [rbp+72]
    mov [rbp-16], rax
    mov rax, [rbp+64]
    mov [rbp-24], rax
    mov rax, [rbp+56]
    mov [rbp-32], rax
    mov rax, [rbp+48]
    mov [rbp-40], rax
    mov rax, [rbp+40]
    mov [rbp-48], rax
    mov rax, [rbp+32]
    mov [rbp-56], rax
    mov rax, [rbp+24]
    mov [rbp-64], rax
    mov rax, [rbp+16]
    mov [rbp-72], rax
    push qword [rbp+80]
    push 1
    push qword [rbp-16]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDViewControl__uset_width ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push 1
    push qword [rbp-24]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDViewControl__uset_trackHeight ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push 1
    push qword [rbp-32]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDViewControl__uset_size ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-40]
    call f_GDViewControl__uset_color ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-48]
    call f_GDViewControl__uset_low ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-56]
    call f_GDViewControl__uset_high ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-64]
    call f_GDViewControl__uset_spacing ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-72]
    call f_jm_setValue_1__hD__xdouble ; jsig II>I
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
f_GDViewControl__m_checkbox_3__pIIZ: ; jsig IIII>I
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
    push 1
    call f_GDViewControl__uset_checkbox ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-24]
    call f_GDViewControl__uset_color ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-16]
    call f_GDViewControl__uset_size ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-32]
    call f_GDViewControl__uset_checked ; jsig II>I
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
f_GDViewControl__m_setChecked_1__pZ: ; jsig II>I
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
    push qword [rbp+24]
    push qword [rbp-16]
    call f_GDViewControl__uset_checked ; jsig II>I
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
f_GDViewControl__m_setReadOnly_1__pZ: ; jsig II>I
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
    push qword [rbp+24]
    push qword [rbp-16]
    call f_GDViewControl__uset_readOnly ; jsig II>I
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
f_GDViewControl__m_checked_0: ; jsig I>I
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
    call f_GDViewControl__uget_checked ; jsig I>I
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
f_GDViewControl__m_setValue_1__pD: ; jsig II>I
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDViewControl__uget_high ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDViewControl__uget_low ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_GDViewControl__uset_value ; jsig II>I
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
f_GDViewControl__m_setMaximum_1__pD: ; jsig II>I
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDViewControl__uget_low ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDViewControl__uset_high ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDViewControl__uget_value ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setValue_1__hD__xdouble ; jsig II>I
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
f_GDViewControl__m_value_0: ; jsig I>I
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
    call f_GDViewControl__uget_value ; jsig I>I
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
f_GDViewControl__m_contains_2__pII: ; jsig III>I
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDViewControl__uget_readOnly ; jsig I>I
    add rsp, 8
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
    push qword [rbp+32]
    call f_GDViewControl__uget_checkbox ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-8]
    cmp qword [rbp-16], 0
    jl .L3
    cmp qword [rbp-24], 0
    jl .L3
    mov rax, [rbp-16]
    push rax
    push qword [rbp+32]
    call f_GDViewControl__uget_size ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L3
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDViewControl__uget_size ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L3
    mov eax, 1
    jmp .L4
.L3:
    xor eax, eax
.L4:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDViewControl__uget_border ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L5
    mov rax, [rbp-16]
    push rax
    xor eax, eax
    push rax
    push qword [rbp+32]
    call f_GDViewControl__uget_size ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L5
    mov rax, [rbp-16]
    push rax
    push qword [rbp+32]
    call f_GDViewControl__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDViewControl__uget_size ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jg .L5
    push qword [rbp-24]
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDViewControl__uget_size ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jg .L5
    mov eax, 1
    jmp .L6
.L5:
    xor eax, eax
.L6:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDViewControl__m_input_2__pIZ: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDViewControl__uget_readOnly ; jsig I>I
    add rsp, 8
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
    push qword [rbp+32]
    call f_GDViewControl__uget_checkbox ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    cmp qword [rbp-24], 0
    jz .L3
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDViewControl__uget_checked ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_GDViewControl__uset_checked ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    mov rax, [rbp-16]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+32]
    call f_GDViewControl__uget_high ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDViewControl__uget_low ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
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
    push qword [rbp+32]
    call f_GDViewControl__uget_width ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-32], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDViewControl__uget_spacing ; jsig I>I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L5
    mov eax, 1
    jmp .L6
.L5:
    xor eax, eax
.L6:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    mov rax, [rbp-32]
    push rax
    push qword [rbp+32]
    call f_GDViewControl__uget_spacing ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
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
    mov rax, 4607182418800017408 ; 1.0
    push rax
    push qword [rbp+32]
    call f_GDViewControl__uget_spacing ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDViewControl__uget_low ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-48]
    push rax
    push qword [rbp-48]
    call f_Math__s_rint_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L8
    jne .L8
    mov rax, [rbp-40]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    jmp .L9
.L8:
    mov rax, [rbp-40]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+32]
    call f_GDViewControl__uget_spacing ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
.L9:
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jm_setValue_1__hD__xdouble ; jsig II>I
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
    jmp .L11
.L4:
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDViewControl__uget_low ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jm_setValue_1__hD__xdouble ; jsig II>I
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
.L11:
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
f_GDViewControl__m_rectangle_5__pIIIII: ; jsig IIIIII>I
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
    push 1
    call f_GDViewControl__uset_border ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push 1
    call f_GDViewControl__uset_drawBorder ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp-16]
    call f_GDViewControl__uset_left ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp-24]
    call f_GDViewControl__uset_top ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp-32]
    call f_GDViewControl__uset_right ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp-40]
    call f_GDViewControl__uset_bottom ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp-48]
    call f_GDViewControl__uset_color ; jsig II>I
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
f_GDViewControl__m_beginFrame_0: ; jsig I>I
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
    call f_GDViewControl__uset_drawBorder ; jsig II>I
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
f_GDViewControl__m_paintMeter_3__pOII__xGraphics_int_int: ; jsig IIII>I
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
    call f_GDViewControl__uget_high ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_low ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L1
    push qword [rbp+40]
    call f_GDViewControl__uget_width ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_value ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_low ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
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
    push qword [rbp+40]
    call f_GDViewControl__uget_high ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_low ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    jmp .L2
.L1:
    xor eax, eax
.L2:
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
    push qword [rbp+40]
    call f_GDViewControl__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_trackHeight ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L7
    mov rax, [rbp-40]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_filledWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L7
    push qword [rbp+40]
    call f_GDViewControl__uget_lineColor ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_color ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L5
.L7:
    mov eax, 1
    jmp .L6
.L5:
    xor eax, eax
.L6:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDViewControl__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-48]
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp+40]
    push qword [rbp-48]
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDViewControl__uset_pixels ; jsig II>I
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
    jmp .L10
.L8:
    cmp qword [g_jexc], 0
    je .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
.L10:
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDViewControl__uget_color ; jsig I>I
    add rsp, 8
    push rax
    call f_GDViewControl__uset_lineColor ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+40]
    push qword [rbp-40]
    call f_GDViewControl__uset_filledWidth ; jsig II>I
    add rsp, 16
    mov rax, 4278190080
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_color ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    or rax, rcx
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    xor eax, eax
    mov [rbp-64], rax
    mov rax, 1
    mov [rbp-72], rax
.L12:
    cmp qword [rbp-72], 0
    jnz .L14
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    mov [rbp-64], rax
.L14:
    mov qword [rbp-72], 0
    push qword [rbp-8]
    mov rax, [rbp-64]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_width ; jsig I>I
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
    call f_GDViewControl__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    mov rax, [rbp-64]
    cmp rax, [rbp-40]
    jge .L16
    mov rax, [rbp-56]
    jmp .L17
.L16:
    mov rax, 1620814264
.L17:
    push rax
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
    jmp .L12
.L13:
    push qword [rbp+40]
    call f_GDViewControl__uget_width ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, 1
    mov [rbp-72], rax
.L19:
    cmp qword [rbp-72], 0
    jnz .L21
    mov rax, [rbp-64]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
.L21:
    mov qword [rbp-72], 0
    mov rax, [rbp-64]
    cmp rax, [rbp-48]
    jl .L22
    jmp .L20
.L22:
    push qword [rbp+40]
    call f_GDViewControl__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp+40]
    call f_GDViewControl__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp+40]
    call f_GDViewControl__uget_width ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_arraycopy ; jsig IIIII>I
    add rsp, 40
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
    jmp .L19
.L20:
    jmp .L24
.L4:
    cmp qword [g_jexc], 0
    je .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
.L24:
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDViewControl__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp+40]
    call f_GDViewControl__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push qword [rbp+40]
    call f_GDViewControl__uget_topAligned ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L26
    mov rax, [rbp-32]
    jmp .L27
.L26:
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_trackHeight ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
.L27:
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_trackHeight ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jm_drawRGB_8__hAIIIIIIZ__xintA_int_int_int_int_int_int_boolean ; jsig IIIIIIIII>I
    add rsp, 72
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
f_GDViewControl__m_edge_5__pOIIII__xGraphics_int_int_int_int: ; jsig IIIIII>I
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
    push qword [rbp-24]
    push qword [rbp-16]
    call f_jm_getClipX_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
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
    push qword [rbp-32]
    push qword [rbp-16]
    call f_jm_getClipY_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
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
    mov rax, [rbp-24]
    add rax, [rbp-40]
    movsxd rax, eax
    push rax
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
    mov [rbp-72], rax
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
    mov rax, [rbp-32]
    add rax, [rbp-48]
    movsxd rax, eax
    push rax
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
    mov [rbp-80], rax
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
    mov rax, [rbp-56]
    cmp rax, [rbp-72]
    jge .L6
    mov rax, [rbp-64]
    cmp rax, [rbp-80]
    jl .L5
.L6:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    mov rax, [rbp-72]
    sub rax, [rbp-56]
    movsxd rax, eax
    push rax
    mov rax, [rbp-80]
    sub rax, [rbp-64]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    mov [rbp-88], rax
    push qword [rbp-8]
    mov rax, [rbp-88]
    push rax
    push qword [rbp+56]
    call f_GDViewControl__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jg .L10
    push qword [rbp+56]
    call f_GDViewControl__uget_lineColor ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+56]
    call f_GDViewControl__uget_color ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L8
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
    push qword [rbp+56]
    push qword [rbp-88]
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDViewControl__uset_pixels ; jsig II>I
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
    push qword [rbp+56]
    call f_GDViewControl__uget_color ; jsig I>I
    add rsp, 8
    push rax
    call f_GDViewControl__uset_lineColor ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+56]
    call f_GDViewControl__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 4278190080
    movsxd rax, eax
    push rax
    push qword [rbp+56]
    call f_GDViewControl__uget_color ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_Arrays__s_fill_2__hAI ; jsig II>I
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
.L7:
    cmp qword [g_jexc], 0
    je .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L14:
.L13:
    push qword [rbp-16]
    push qword [rbp+56]
    call f_GDViewControl__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push 0
    mov rax, [rbp-72]
    sub rax, [rbp-56]
    movsxd rax, eax
    push rax
    push qword [rbp-56]
    push qword [rbp-64]
    mov rax, [rbp-72]
    sub rax, [rbp-56]
    movsxd rax, eax
    push rax
    mov rax, [rbp-80]
    sub rax, [rbp-64]
    movsxd rax, eax
    push rax
    push 1
    call f_jm_drawRGB_8__hAIIIIIIZ__xintA_int_int_int_int_int_int_boolean ; jsig IIIIIIIII>I
    add rsp, 72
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
f_GDViewControl__m_paint_3__pOII__xGraphics_int_int: ; jsig IIII>I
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
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDViewControl__uget_border ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDViewControl__uget_drawBorder ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp+40]
    call f_GDViewControl__uget_right ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_left ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-40], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+40]
    call f_GDViewControl__uget_bottom ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_top ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+40]
    push qword [rbp-16]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_left ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_top ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-40]
    push qword [rbp+40]
    call f_GDViewControl__uget_thickness ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_edge_5__hOIIII__xGraphics_int_int_int_int__of_org_dallbinary_dgame_dlayer_dGDViewControl ; jsig IIIIII>I
    add rsp, 48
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
    push qword [rbp+40]
    push qword [rbp-16]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_left ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_bottom ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_thickness ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-40]
    push qword [rbp+40]
    call f_GDViewControl__uget_thickness ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_edge_5__hOIIII__xGraphics_int_int_int_int__of_org_dallbinary_dgame_dlayer_dGDViewControl ; jsig IIIIII>I
    add rsp, 48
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
    push qword [rbp+40]
    push qword [rbp-16]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_left ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_top ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_thickness ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_edge_5__hOIIII__xGraphics_int_int_int_int__of_org_dallbinary_dgame_dlayer_dGDViewControl ; jsig IIIIII>I
    add rsp, 48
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
    push qword [rbp+40]
    push qword [rbp-16]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_right ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_thickness ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_top ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_thickness ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_edge_5__hOIIII__xGraphics_int_int_int_int__of_org_dallbinary_dgame_dlayer_dGDViewControl ; jsig IIIIII>I
    add rsp, 48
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
.L2:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDViewControl__uget_readOnly ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp+40]
    call f_GDViewControl__uget_checkbox ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L8
    push qword [rbp+40]
    call f_GDViewControl__uget_topAligned ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L10
    push qword [rbp+40]
    call f_GDViewControl__uget_trackHeight ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_size ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L8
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
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_paintMeter_3__hOII__xGraphics_int_int__of_org_dallbinary_dgame_dlayer_dGDViewControl ; jsig IIII>I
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
    push qword [rbp+40]
    call f_GDViewControl__uget_size ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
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
    push qword [rbp+40]
    call f_GDViewControl__uget_checkbox ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp+40]
    call f_GDViewControl__uget_size ; jsig I>I
    add rsp, 8
    jmp .L14
.L13:
    push qword [rbp+40]
    call f_GDViewControl__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_size ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
.L14:
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    cmp qword [rbp-48], 0
    jle .L18
    push qword [rbp+40]
    call f_GDViewControl__uget_size ; jsig I>I
    add rsp, 8
    test rax, rax
    jg .L16
.L18:
    mov eax, 1
    jmp .L17
.L16:
    xor eax, eax
.L17:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDViewControl__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-48]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_size ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L19
    push qword [rbp+40]
    mov rax, [rbp-48]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_size ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDViewControl__uset_pixels ; jsig II>I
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
    jmp .L21
.L19:
    cmp qword [g_jexc], 0
    je .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L22:
.L21:
    mov rax, [rbp-40]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_high ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_low ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L23
    push qword [rbp+40]
    call f_GDViewControl__uget_width ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_value ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_low ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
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
    push qword [rbp+40]
    call f_GDViewControl__uget_high ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_low ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    jmp .L24
.L23:
    xor eax, eax
.L24:
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-56], rax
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
    mov rax, 4278190080
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_color ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    or rax, rcx
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    xor eax, eax
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L26:
    cmp qword [rbp-80], 0
    jnz .L28
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
.L28:
    mov qword [rbp-80], 0
    push qword [rbp-8]
    mov rax, [rbp-72]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_size ; jsig I>I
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
    xor eax, eax
    mov [rbp-88], rax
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
    mov rax, [rbp-88]
    cmp rax, [rbp-48]
    jl .L33
    jmp .L31
.L33:
    xor eax, eax
    mov [rbp-104], rax
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDViewControl__uget_checkbox ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
    cmp qword [rbp-72], 2
    jl .L37
    cmp qword [rbp-88], 2
    jl .L37
    mov rax, [rbp-72]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_size ; jsig I>I
    add rsp, 8
    sub rax, 2
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L37
    mov rax, [rbp-88]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_size ; jsig I>I
    add rsp, 8
    sub rax, 2
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L35
.L37:
    mov eax, 1
    jmp .L36
.L35:
    xor eax, eax
.L36:
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, [rbp-72]
    push rax
    mov rax, [rbp-88]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_size ; jsig I>I
    add rsp, 8
    push rax
    push 3
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_size ; jsig I>I
    add rsp, 8
    imul rax, rax, 2
    movsxd rax, eax
    push rax
    push 3
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    cmp rax, 1
    jg .L38
    mov rax, [rbp-88]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_size ; jsig I>I
    add rsp, 8
    push rax
    push 6
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L38
    mov rax, [rbp-88]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_size ; jsig I>I
    add rsp, 8
    imul rax, rax, 5
    movsxd rax, eax
    push rax
    push 6
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L38
    mov eax, 1
    jmp .L39
.L38:
    xor eax, eax
.L39:
    mov [rbp-120], rax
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
    cmp qword [rbp-112], 0
    jnz .L43
    push qword [rbp+40]
    call f_GDViewControl__uget_checked ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L41
    cmp qword [rbp-120], 0
    jnz .L41
.L43:
    mov rax, [rbp-64]
    jmp .L42
.L41:
    mov rax, 4294967295
    movsxd rax, eax
.L42:
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    jmp .L44
.L34:
    mov rax, [rbp-88]
    sub rax, [rbp-56]
    movsxd rax, eax
    mov [rbp-112], rax
    mov rax, [rbp-72]
    sub rax, [rbp-40]
    movsxd rax, eax
    mov [rbp-120], rax
    mov rax, [rbp-112]
    imul rax, [rbp-112]
    movsxd rax, eax
    push rax
    mov rax, [rbp-120]
    imul rax, [rbp-120]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-40]
    imul rax, [rbp-40]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jg .L45
    mov rax, [rbp-64]
    mov [rbp-104], rax
    jmp .L46
.L45:
    push qword [rbp-8]
    mov rax, [rbp-88]
    cmp rax, [rbp-40]
    jl .L48
    mov rax, [rbp-48]
    sub rax, [rbp-40]
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-88]
    cmp rax, rcx
    jge .L48
    mov rax, [rbp-72]
    push rax
    mov rax, [rbp-40]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_trackHeight ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L48
    mov rax, [rbp-72]
    push rax
    mov rax, [rbp-40]
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_trackHeight ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_trackHeight ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L48
    mov eax, 1
    jmp .L49
.L48:
    xor eax, eax
.L49:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L47
    mov rax, [rbp-88]
    cmp rax, [rbp-56]
    jge .L50
    mov rax, [rbp-64]
    jmp .L51
.L50:
    mov rax, 4288391608
    movsxd rax, eax
.L51:
    mov [rbp-104], rax
    jmp .L52
.L47:
    cmp qword [g_jexc], 0
    je .L53
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L53:
.L52:
.L46:
.L44:
    push qword [rbp+40]
    call f_GDViewControl__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-72]
    imul rax, [rbp-48]
    movsxd rax, eax
    add rax, [rbp-88]
    movsxd rax, eax
    push rax
    push qword [rbp-104]
    call f_jr_aset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L54
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L54:
    jmp .L30
.L31:
    jmp .L26
.L27:
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDViewControl__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-48]
    push qword [rbp+40]
    call f_GDViewControl__uget_checkbox ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L55
    mov rax, [rbp-24]
    jmp .L56
.L55:
    mov rax, [rbp-24]
    sub rax, [rbp-40]
    movsxd rax, eax
.L56:
    push rax
    push qword [rbp+40]
    call f_GDViewControl__uget_checkbox ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L57
    mov rax, [rbp-32]
    jmp .L58
.L57:
    mov rax, [rbp-32]
    sub rax, [rbp-40]
    movsxd rax, eax
.L58:
    push rax
    push qword [rbp-48]
    push qword [rbp+40]
    call f_GDViewControl__uget_size ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jm_drawRGB_8__hAIIIIIIZ__xintA_int_int_int_int_int_int_boolean ; jsig IIIIIIIII>I
    add rsp, 72
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L59
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L59:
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

