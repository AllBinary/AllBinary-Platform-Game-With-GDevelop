; Generated Code Do Not Modify
; jpackage org.allbinary.game.init

; jclass GDSwtRichText extends GDRichText_Renderer
; jfield GDSwtRichText cache
; jreflect GDSwtRichText cache:18:WeakHashMap
; jfref GDSwtRichText cache:WeakHashMap
section .data
g_GDSwtRichText__sinit: dq 0
g_GDSwtRichText__sv_CONTEXT: dq 0
section .text
f_GDSwtRichText__sget_CONTEXT: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDSwtRichText__clinit ; jsig >I
    push qword [g_GDSwtRichText__sv_CONTEXT]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDSwtRichText__sset_CONTEXT: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDSwtRichText__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDSwtRichText__sv_CONTEXT]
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
f_GDSwtRichText__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDSwtRichText__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDSwtRichText__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    call f_GDRichText_Renderer__clinit ; jsig >I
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
    lea rax, [g_GDSwtRichText__sv_CONTEXT]
    push rax
    call f_AffineTransform__new_0 ; jsig >I
    push rax
    push 1
    push 1
    call f_FontRenderContext__new_3 ; jsig III>I
    add rsp, 24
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
f_GDSwtRichText__initFields: ; jsig I>I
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
    call f_WeakHashMap__new_0 ; jsig >I
    push rax
    call f_GDSwtRichText__uset_cache ; jsig II>I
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
f_GDSwtRichText__init_0: ; jsig I>I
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
    call f_GDRichText_Renderer__init_0 ; jsig I>I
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
    call f_GDSwtRichText__initFields ; jsig I>I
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
f_GDSwtRichText__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDSwtRichText__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDSwtRichText
    push jsize_GDSwtRichText
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDSwtRichText__init_0 ; jsig I>I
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
; jstr 885bf69dc0168f362443 1 47
f_GDSwtRichText__s_parse_3__pSOO: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 144
    call f_GDSwtRichText__clinit ; jsig >I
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
    call f_ArrayList__new_0 ; jsig >I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I>I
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
    call f_StringBuilder__new_0 ; jsig >I
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-24]
    call f_GDSwtRichText_Span__new_1 ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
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
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    xor eax, eax
    mov [rbp-80], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-88], rax
    mov rax, 1
    mov [rbp-96], rax
.L4:
    push qword [rbp-88]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-96], 0
    jnz .L6
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L6:
    mov qword [rbp-96], 0
    push qword [rbp-8]
    mov rax, [rbp-80]
    push rax
    push qword [rbp-16]
    call f_jm_length_0 ; jsig I>I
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
    jnz .L7
    jmp .L5
.L7:
    push qword [rbp-16]
    push qword [rbp-80]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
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
    push qword [rbp-24]
    call f_jgetf_markup__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L10
    cmp qword [rbp-104], 91
    jne .L10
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
    push qword [rbp-16]
    push 93
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_String__m_indexOfChar_2 ; jsig III>I
    add rsp, 24
    mov [rbp-112], rax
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
    mov rax, [rbp-112]
    cmp rax, [rbp-80]
    jle .L13
    call f_jr_lmark ; jsig >I
    mov [rbp-120], rax
    push qword [rbp-16]
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-112]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    mov [rbp-128], rax
    push qword [rbp-128]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-128]
    lea rax, [jlso_885bf69dc0168f362443]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L15
    push qword [rbp-40]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L15
    mov eax, 1
    jmp .L16
.L15:
    xor eax, eax
.L16:
    mov [rbp-136], rax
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
    cmp qword [rbp-136], 0
    jz .L18
    push qword [rbp-40]
    push qword [rbp-40]
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_GDSwtRichText_Span__new_b_1 ; jsig I>I
    add rsp, 8
    jmp .L19
.L18:
    push qword [rbp-56]
    call f_GDSwtRichText_Span__new_b_1 ; jsig I>I
    add rsp, 8
.L19:
    mov [rbp-144], rax
    push qword [rbp-144]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    cmp qword [rbp-136], 0
    jnz .L24
    push qword [rbp-144]
    push qword [rbp-128]
    call f_jm_apply_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L22
.L24:
    mov eax, 1
    jmp .L23
.L22:
    xor eax, eax
.L23:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L21
    push qword [rbp-56]
    push qword [rbp-48]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_end__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig II>I
    add rsp, 16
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
    push qword [rbp-8]
    push qword [rbp-56]
    call f_jgetf_end__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jgetf_begin__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L26
    push qword [rbp-32]
    push qword [rbp-56]
    call f_jm_add_1__hO__xGDSwtRichText_Span ; jsig II>I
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
    jmp .L28
.L26:
    cmp qword [g_jexc], 0
    je .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L29:
.L28:
    cmp qword [rbp-136], 0
    jz .L30
    push qword [rbp-40]
    push qword [rbp-40]
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_removeAt_1 ; jsig II>I
    add rsp, 16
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
    jmp .L32
.L30:
    push qword [rbp-40]
    push qword [rbp-56]
    call f_jm_add_1__hO__xGDSwtRichText_Span ; jsig II>I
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
.L32:
    push qword [rbp-64]
    lea rax, [rbp-56]
    push rax
    push qword [rbp-144]
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-56]
    push qword [rbp-48]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_begin__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig II>I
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
    mov rax, [rbp-112]
    mov [rbp-80], rax
    jmp .L4
    jmp .L35
.L21:
    cmp qword [g_jexc], 0
    je .L36
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L36:
.L35:
    push qword [rbp-120]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L13:
    jmp .L37
.L9:
    cmp qword [g_jexc], 0
    je .L38
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L38:
.L37:
    cmp qword [rbp-104], 13
    je .L39
    push qword [rbp-48]
    push qword [rbp-104]
    call f_jr_strOfChar ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1 ; jsig II>I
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
.L39:
    jmp .L4
.L5:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L41
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L41:
    push qword [rbp-56]
    push qword [rbp-48]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_end__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig II>I
    add rsp, 16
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
    push qword [rbp-56]
    call f_jgetf_end__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jgetf_begin__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L43
    push qword [rbp-32]
    push qword [rbp-56]
    call f_jm_add_1__hO__xGDSwtRichText_Span ; jsig II>I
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
    jmp .L45
.L43:
    cmp qword [g_jexc], 0
    je .L46
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L46:
.L45:
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jm_toString_0 ; jsig I>I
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
f_GDSwtRichText__m_paint_5__pOOOII__xGDRichText_Graphics_GDGameLayer_int_int: ; jsig IIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 136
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
    push qword [rbp-32]
    call f_jm_Text_0 ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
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
    push qword [rbp-16]
    call f_jgetf_family__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_align__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_size__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_color__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_wrap__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_shadow__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    call f_Boolean__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_shadowColor__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_outline__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_outlineWidth__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_distance__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_direction__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_Objects__s_hash_11__hSSOOOOOOOOO ; jsig IIIIIIIIIII>I
    add rsp, 88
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
    push qword [rbp+56]
    call f_GDSwtRichText__uget_cache ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hO__xGDRichText ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    cmp qword [rbp-72], 0
    je .L7
    push qword [rbp-72]
    call f_jgetf_signature__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iFrame ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-64]
    jne .L7
    push qword [rbp-72]
    call f_jgetf_source__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iFrame ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L5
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
    push qword [rbp-80]
    lea rax, [rbp-72]
    push rax
    push qword [rbp-16]
    push qword [rbp-56]
    push qword [rbp-64]
    call f_GDSwtRichText_Frame__new_3 ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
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
    call f_GDSwtRichText__uget_cache ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    call f_jm_put_2__hOO__xGDRichText_GDSwtRichText_Frame ; jsig III>I
    add rsp, 24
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
    push qword [rbp-72]
    call f_jgetf_width__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iFrame ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jgetf_height__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iFrame ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setTextGeometry_2__hII__xint_int ; jsig III>I
    add rsp, 24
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
    cmp qword [g_jexc], 0
    je .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
.L11:
    push 255
    push 0
    push qword [rbp-32]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_opacity__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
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
    cmp qword [rbp-88], 0
    jle .L14
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    xor eax, eax
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    cmp qword [rbp-88], 255
    jne .L15
    push qword [rbp-112]
    lea rax, [rbp-104]
    push rax
    push qword [rbp-72]
    call f_jgetf_pixels__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iFrame ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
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
    push qword [rbp-112]
    lea rax, [rbp-104]
    push rax
    push qword [rbp-72]
    call f_jgetf_pixels__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iFrame ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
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
    xor eax, eax
    mov [rbp-120], rax
    mov rax, 1
    mov [rbp-128], rax
.L19:
    cmp qword [rbp-128], 0
    jnz .L21
    mov rax, [rbp-120]
    add rax, 1
    movsxd rax, eax
    mov [rbp-120], rax
.L21:
    mov qword [rbp-128], 0
    push qword [rbp-8]
    mov rax, [rbp-120]
    push rax
    push qword [rbp-104]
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
    jnz .L22
    jmp .L20
.L22:
    push qword [rbp-72]
    call f_jgetf_pixels__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iFrame ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-120]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-136], rax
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
    push qword [rbp-104]
    push qword [rbp-120]
    push qword [rbp-136]
    push 24
    call f_jiushr ; jsig II>I
    add rsp, 16
    imul rax, [rbp-88]
    movsxd rax, eax
    push rax
    push 255
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    push 24
    call f_jishl ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-136]
    and rax, 16777215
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
    jz .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
    jmp .L19
.L20:
    cmp qword [g_jexc], 0
    je .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
.L17:
    push qword [rbp-24]
    push qword [rbp-104]
    push 0
    push qword [rbp-72]
    call f_jgetf_width__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iFrame ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-72]
    call f_jgetf_width__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iFrame ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jgetf_height__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iFrame ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jm_drawRGB_8__hAIIIIIIZ__xintA_int_int_int_int_int_int_boolean ; jsig IIIIIIIII>I
    add rsp, 72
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
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L14:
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

; jclass GDSwtRichText_Span extends Object
; jfield GDSwtRichText_Span begin end style size color outline shadow spacing family
; jreflect GDSwtRichText_Span begin:0:int end:0:int style:0:int size:0:int color:0:int outline:0:int shadow:0:int spacing:0:float family:0:String
; jprim GDSwtRichText_Span begin end style size color outline shadow spacing
; jfref GDSwtRichText_Span family:String
; jouter GDSwtRichText_Span GDSwtRichText
section .data
g_GDSwtRichText_Span__sinit: dq 0
section .text
f_GDSwtRichText_Span__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDSwtRichText_Span__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDSwtRichText_Span__sinit], 1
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
f_GDSwtRichText_Span__initFields: ; jsig I>I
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
f_GDSwtRichText_Span__init_1: ; jsig II>I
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
    call f_GDSwtRichText_Span__initFields ; jsig I>I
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
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jgetf_size__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSwtRichText_Span__uset_size ; jsig II>I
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
    push qword [rbp-16]
    call f_jgetf_color__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSwtRichText_Span__uset_color ; jsig II>I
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
    call f_jgetf_outlineWidth__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L5
    push qword [rbp-16]
    call f_jgetf_outline__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    jmp .L6
.L5:
    mov rax, -1
.L6:
    push rax
    call f_GDSwtRichText_Span__uset_outline ; jsig II>I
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
    push qword [rbp-16]
    call f_jgetf_shadow__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-16]
    call f_jgetf_shadowColor__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    jmp .L9
.L8:
    mov rax, -1
.L9:
    push rax
    call f_GDSwtRichText_Span__uset_shadow ; jsig II>I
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
    push qword [rbp-16]
    call f_jgetf_family__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSwtRichText_Span__uset_family ; jsig II>I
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
f_GDSwtRichText_Span__new_1: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDSwtRichText_Span__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDSwtRichText_Span
    push jsize_GDSwtRichText_Span
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GDSwtRichText_Span__init_1 ; jsig II>I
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
f_GDSwtRichText_Span__init_b_1: ; jsig II>I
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
    call f_GDSwtRichText_Span__initFields ; jsig I>I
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
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jgetf_style__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSwtRichText_Span__uset_style ; jsig II>I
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
    push qword [rbp-16]
    call f_jgetf_size__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSwtRichText_Span__uset_size ; jsig II>I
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
    call f_jgetf_family__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSwtRichText_Span__uset_family ; jsig II>I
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
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jgetf_color__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSwtRichText_Span__uset_color ; jsig II>I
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
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jgetf_spacing__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSwtRichText_Span__uset_spacing ; jsig II>I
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
    push qword [rbp-16]
    call f_jgetf_outline__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSwtRichText_Span__uset_outline ; jsig II>I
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
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jgetf_shadow__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSwtRichText_Span__uset_shadow ; jsig II>I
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
f_GDSwtRichText_Span__new_b_1: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDSwtRichText_Span__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDSwtRichText_Span
    push jsize_GDSwtRichText_Span
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GDSwtRichText_Span__init_b_1 ; jsig II>I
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
; jstr 9006cbd470b29801c78f 3 114 101 100
; jstr b6e70a305329d9b5e23a 4 98 108 117 101
; jstr ead7dbfc8a89fb2e2d1c 5 103 114 101 101 110
; jstr a0938e9d17780605c821 6 121 101 108 108 111 119
; jstr 64960457b686ba1b10de 5 119 104 105 116 101
; jstr d64ba8ec6f9e5d21a237 5 98 108 97 99 107
f_GDSwtRichText_Span__s_color_1__pS: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    call f_GDSwtRichText_Span__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
.L1:
    push qword [rbp-16]
    call f_Locale__sget_ROOT ; jsig >I
    push rax
    call f_jm_toLowerCase_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_unnull ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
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
    push qword [rbp-32]
    lea rax, [jlso_9006cbd470b29801c78f]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 16711680
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L5
.L4:
    push qword [rbp-32]
    lea rax, [jlso_b6e70a305329d9b5e23a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 255
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L7
.L6:
    push qword [rbp-32]
    lea rax, [jlso_ead7dbfc8a89fb2e2d1c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 32768
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L9
.L8:
    push qword [rbp-32]
    lea rax, [jlso_a0938e9d17780605c821]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 16776960
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L11
.L10:
    push qword [rbp-32]
    lea rax, [jlso_64960457b686ba1b10de]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 16777215
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L13
.L12:
    push qword [rbp-32]
    lea rax, [jlso_d64ba8ec6f9e5d21a237]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L15
.L14:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_GDRichText__s_rgb_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
.L13:
.L11:
.L9:
.L7:
.L5:
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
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
; jstr 06b4801f99e5b0c1c5f8 1 98
; jstr 34e9006f9cc80b3a8888 1 105
; jstr 00991e2bb79fd87e9e3b 5 99 111 108 111 114
; jstr 52abbcfbd7f284c144f0 7 111 117 116 108 105 110 101
; jstr 7a23e39a0ba0eb653fa2 6 115 104 97 100 111 119
; jstr 19ce599c5e520e4a4886 4 102 111 110 116
; jstr 64a00a83932216030ed7 5 116 105 109 101 115
; jstr 6b0d781c6935f879fc03 5 83 101 114 105 102
; jstr cd2e518297ad37c32e1d 4 115 105 122 101
; jstr 350b705c2e2b7630e367 7 115 112 97 99 105 110 103
f_GDSwtRichText_Span__m_apply_1__pS: ; jsig II>I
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
    push qword [rbp-16]
    push 61
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-24], rax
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
    cmp qword [rbp-24], 0
    jge .L2
    mov rax, [rbp-16]
    jmp .L3
.L2:
    push qword [rbp-16]
    push 0
    push qword [rbp-24]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
.L3:
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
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
    push qword [rbp-16]
    mov rax, [rbp-24]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
.L6:
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
.L8:
    push qword [rbp-32]
    call f_jr_unnull ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L10
    jmp .L7
.L10:
    push qword [rbp-64]
    lea rax, [jlso_06b4801f99e5b0c1c5f8]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_Font__sget_BOLD ; jsig >I
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_GDSwtRichText_Span__uset_style ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L7
.L12:
    jmp .L9
    jmp .L13
.L11:
    push qword [rbp-64]
    lea rax, [jlso_34e9006f9cc80b3a8888]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L14
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_Font__sget_ITALIC ; jsig >I
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_GDSwtRichText_Span__uset_style ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L7
.L15:
    jmp .L9
    jmp .L16
.L14:
    push qword [rbp-64]
    lea rax, [jlso_00991e2bb79fd87e9e3b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L17
    push qword [rbp+24]
    push qword [rbp-40]
    call f_GDSwtRichText_Span__s_color_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSwtRichText_Span__uset_color ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L7
.L18:
    jmp .L9
    jmp .L19
.L17:
    push qword [rbp-64]
    lea rax, [jlso_52abbcfbd7f284c144f0]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L20
    push qword [rbp+24]
    push qword [rbp-40]
    call f_GDSwtRichText_Span__s_color_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSwtRichText_Span__uset_outline ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L7
.L21:
    jmp .L9
    jmp .L22
.L20:
    push qword [rbp-64]
    lea rax, [jlso_7a23e39a0ba0eb653fa2]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L23
    push qword [rbp+24]
    push qword [rbp-40]
    call f_GDSwtRichText_Span__s_color_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSwtRichText_Span__uset_shadow ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L24
    jmp .L7
.L24:
    jmp .L9
    jmp .L25
.L23:
    push qword [rbp-64]
    lea rax, [jlso_19ce599c5e520e4a4886]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L26
    push qword [rbp+24]
    lea rax, [jlso_64a00a83932216030ed7]
    shr rax, 3
    push rax
    push qword [rbp-40]
    call f_jm_equalsIgnoreCase_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L27
    lea rax, [jlso_6b0d781c6935f879fc03]
    shr rax, 3
    jmp .L28
.L27:
    mov rax, [rbp-40]
.L28:
    push rax
    call f_GDSwtRichText_Span__uset_family ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L29
    jmp .L7
.L29:
    jmp .L9
    jmp .L30
.L26:
    push qword [rbp-64]
    lea rax, [jlso_cd2e518297ad37c32e1d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L31
    push qword [rbp+24]
    push 512
    push 1
    push qword [rbp-40]
    call f_Integer__s_parseInt_1__hS ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_GDSwtRichText_Span__uset_size ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L32
    jmp .L7
.L32:
    jmp .L9
    jmp .L33
.L31:
    push qword [rbp-64]
    lea rax, [jlso_350b705c2e2b7630e367]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
    push qword [rbp+24]
    push qword [rbp-40]
    call f_Float__s_parseFloat_1__hS ; jsig I>I
    add rsp, 8
    push rax
    push 1
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_size ; jsig I>I
    add rsp, 8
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
    call f_GDSwtRichText_Span__uset_spacing ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L35
    jmp .L7
.L35:
    jmp .L9
    jmp .L36
.L34:
    xor eax, eax
    mov [rbp-72], rax
    cmp qword [g_jexc], 0
    je .L37
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    jmp .L7
.L37:
    push qword [rbp-8]
    push qword [rbp-72]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L36:
.L33:
.L30:
.L25:
.L22:
.L19:
.L16:
.L13:
    jmp .L9
    jmp .L8
.L9:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, 1
    mov [rbp-64], rax
    cmp qword [g_jexc], 0
    je .L38
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    jmp .L7
.L38:
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L7
    jmp .L6
.L7:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L39
    push jcid_IllegalArgumentException
    call f_jr_catch ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L39
    call f_jr_excTake ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    xor eax, eax
    mov [rbp-64], rax
    cmp qword [g_jexc], 0
    je .L40
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L40:
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L39:
    cmp qword [g_jexc], 0
    je .L41
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L41:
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
f_GDSwtRichText_Span__m_attribute_1__pO__xAttributedString: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_family ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_style ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_size ; jsig I>I
    add rsp, 8
    push rax
    call f_Font__new_3 ; jsig III>I
    add rsp, 24
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I>I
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
    push qword [rbp-16]
    call f_TextAttribute__sget_FAMILY ; jsig >I
    push rax
    push qword [rbp-24]
    call f_jm_getFamily_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_begin ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_end ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_addAttribute_4__hOSII ; jsig IIIII>I
    add rsp, 40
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
    call f_TextAttribute__sget_SIZE ; jsig >I
    push rax
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_size ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_Float__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_begin ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_end ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_addAttribute_4__hOOII ; jsig IIIII>I
    add rsp, 40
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
    call f_TextAttribute__sget_FOREGROUND ; jsig >I
    push rax
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_color ; jsig I>I
    add rsp, 8
    push rax
    call f_Color__new_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_begin ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_end ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_addAttribute_4__hOOII ; jsig IIIII>I
    add rsp, 40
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
    push qword [rbp-24]
    call f_jm_isBold_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp-16]
    call f_TextAttribute__sget_WEIGHT ; jsig >I
    push rax
    call f_TextAttribute__sget_WEIGHT_BOLD ; jsig >I
    push rax
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_begin ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_end ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_addAttribute_4__hOOII ; jsig IIIII>I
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
    jmp .L7
.L5:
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
    push qword [rbp-24]
    call f_jm_isItalic_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    push qword [rbp-16]
    call f_TextAttribute__sget_POSTURE ; jsig >I
    push rax
    call f_TextAttribute__sget_POSTURE_OBLIQUE ; jsig >I
    push rax
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_begin ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_end ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_addAttribute_4__hOOII ; jsig IIIII>I
    add rsp, 40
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
.L9:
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
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_spacing ; jsig I>I
    add rsp, 8
    push rax
    xor eax, eax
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
    ucomisd xmm0, xmm1
    jp .L16
    je .L14
.L16:
    mov eax, 1
    jmp .L15
.L14:
    xor eax, eax
.L15:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    push qword [rbp-16]
    call f_TextAttribute__sget_TRACKING ; jsig >I
    push rax
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_spacing ; jsig I>I
    add rsp, 8
    push rax
    call f_Float__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_begin ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDSwtRichText_Span__uget_end ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_addAttribute_4__hOOII ; jsig IIIII>I
    add rsp, 40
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

; jclass GDSwtRichText_Line extends Object
; jfield GDSwtRichText_Line layout start baseline
; jreflect GDSwtRichText_Line layout:16:TextLayout start:16:int baseline:16:int
; jprim GDSwtRichText_Line start baseline
; jfref GDSwtRichText_Line layout:TextLayout
; jouter GDSwtRichText_Line GDSwtRichText
section .data
g_GDSwtRichText_Line__sinit: dq 0
section .text
f_GDSwtRichText_Line__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDSwtRichText_Line__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDSwtRichText_Line__sinit], 1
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
f_GDSwtRichText_Line__initFields: ; jsig I>I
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
f_GDSwtRichText_Line__init_3: ; jsig IIII>I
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
    push qword [rbp+40]
    call f_GDSwtRichText_Line__initFields ; jsig I>I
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
    push qword [rbp+40]
    push qword [rbp-16]
    call f_GDSwtRichText_Line__uset_layout ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-24]
    call f_GDSwtRichText_Line__uset_start ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-32]
    call f_GDSwtRichText_Line__uset_baseline ; jsig II>I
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
f_GDSwtRichText_Line__new_3: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDSwtRichText_Line__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDSwtRichText_Line
    push jsize_GDSwtRichText_Line
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDSwtRichText_Line__init_3 ; jsig IIII>I
    add rsp, 32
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

; jclass GDSwtRichText_Frame extends Object
; jfield GDSwtRichText_Frame source signature width height pixels
; jreflect GDSwtRichText_Frame source:18:String signature:18:int width:18:int height:18:int pixels:18:int[]
; jprim GDSwtRichText_Frame signature width height
; jfref GDSwtRichText_Frame source:String pixels:int[]
; jouter GDSwtRichText_Frame GDSwtRichText
section .data
g_GDSwtRichText_Frame__sinit: dq 0
section .text
f_GDSwtRichText_Frame__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDSwtRichText_Frame__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDSwtRichText_Frame__sinit], 1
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
f_GDSwtRichText_Frame__initFields: ; jsig I>I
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
; jstr 9286618fe0b2c104a3fb 1 32
; jstr 83fe6ae161795fb137bd 6 99 101 110 116 101 114
; jstr 7a4c2f23eec4928791a8 5 114 105 103 104 116
f_GDSwtRichText_Frame__init_3: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 328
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
    push qword [rbp+40]
    call f_GDSwtRichText_Frame__initFields ; jsig I>I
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
    push qword [rbp+40]
    push qword [rbp-24]
    call f_GDSwtRichText_Frame__uset_source ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-32]
    call f_GDSwtRichText_Frame__uset_signature ; jsig II>I
    add rsp, 16
    call f_ArrayList__new_0 ; jsig >I
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp-24]
    push qword [rbp-16]
    push qword [rbp-40]
    call f_GDSwtRichText__s_parse_3__hSOO__xString_GDRichText_ArrayList ; jsig III>I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I>I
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
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_drawnStyles__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig II>I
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
    push qword [rbp-48]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L6
    lea rax, [jlso_9286618fe0b2c104a3fb]
    shr rax, 3
    jmp .L7
.L6:
    mov rax, [rbp-48]
.L7:
    push rax
    call f_AttributedString__new_1 ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    mov rax, [rbp-40]
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp-72]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-88], rax
.L11:
    push qword [rbp-88]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L13
    jmp .L12
.L13:
    push qword [rbp-80]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-96]
    push qword [rbp-56]
    call f_jm_attribute_1__hO__xAttributedString ; jsig II>I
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
    jmp .L11
.L12:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L17
    push qword [rbp-56]
    call f_TextAttribute__sget_FONT ; jsig >I
    push rax
    push qword [rbp-16]
    call f_jgetf_family__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    call f_Font__sget_PLAIN ; jsig >I
    push rax
    push qword [rbp-16]
    call f_jgetf_size__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    call f_Font__new_3 ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_addAttribute_2__hOO ; jsig III>I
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
    jmp .L19
.L17:
    cmp qword [g_jexc], 0
    je .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
.L19:
    call f_ArrayList__new_0 ; jsig >I
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-56]
    call f_jm_getIterator_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSwtRichText__sget_CONTEXT ; jsig >I
    push rax
    call f_LineBreakMeasurer__new_2 ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L22:
    mov rax, 2
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
    push qword [rbp-16]
    call f_jgetf_wrap__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L23
    push qword [rbp-16]
    call f_jgetf_wrap__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    push 4096
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    jmp .L24
.L23:
    mov rax, 4096
.L24:
    mov [rbp-96], rax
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
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
.L26:
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-72]
    call f_jm_getPosition_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L29
    cmp qword [rbp-80], 4096
    jge .L29
    mov eax, 1
    jmp .L30
.L29:
    xor eax, eax
.L30:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L28
    jmp .L27
.L28:
    call f_jr_lmark ; jsig >I
    mov [rbp-112], rax
    push qword [rbp-72]
    call f_jm_getPosition_0 ; jsig I>I
    add rsp, 8
    mov [rbp-120], rax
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
    push qword [rbp-48]
    push qword [rbp-120]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    cmp rax, 10
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L32
    push qword [rbp-72]
    mov rax, [rbp-120]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_setPosition_1__hI ; jsig II>I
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
    lea rax, [rbp-80]
    push rax
    mov rax, [rbp-80]
    push rax
    push qword [rbp-16]
    call f_jgetf_size__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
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
    jmp .L26
    jmp .L35
.L32:
    cmp qword [g_jexc], 0
    je .L36
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L36:
.L35:
    push qword [rbp-48]
    push 10
    push qword [rbp-120]
    call f_String__m_indexOfChar_2 ; jsig III>I
    add rsp, 24
    mov [rbp-128], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L37
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L37:
    push qword [rbp-72]
    mov rax, [rbp-96]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    cmp qword [rbp-128], 0
    jge .L38
    push qword [rbp-48]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    jmp .L39
.L38:
    mov rax, [rbp-128]
.L39:
    push rax
    push 0
    call f_jm_nextLayout_3__hDIZ ; jsig IIII>I
    add rsp, 32
    mov [rbp-136], rax
    push qword [rbp-136]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    lea rax, [rbp-80]
    push rax
    mov rax, [rbp-80]
    push rax
    push qword [rbp-136]
    call f_jm_getAscent_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jasg ; jsig II>I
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
    push qword [rbp-64]
    push qword [rbp-136]
    push qword [rbp-120]
    push qword [rbp-80]
    call f_GDSwtRichText_Line__new_3 ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_add_1__hO__xGDSwtRichText_Line ; jsig II>I
    add rsp, 16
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
    lea rax, [rbp-88]
    push rax
    push qword [rbp-88]
    push qword [rbp-136]
    call f_jm_getAdvance_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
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
    jz .L43
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L43:
    lea rax, [rbp-80]
    push rax
    mov rax, [rbp-80]
    push rax
    push qword [rbp-136]
    call f_jm_getDescent_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-136]
    call f_jm_getLeading_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jasg ; jsig II>I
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
    push qword [rbp-8]
    mov rax, [rbp-128]
    push rax
    push qword [rbp-72]
    call f_jm_getPosition_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L45
    push qword [rbp-72]
    mov rax, [rbp-128]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_setPosition_1__hI ; jsig II>I
    add rsp, 16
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
    jmp .L47
.L45:
    cmp qword [g_jexc], 0
    je .L48
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L48:
.L47:
    push qword [rbp-112]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L26
.L27:
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L49
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L49:
    push qword [rbp-16]
    push qword [rbp-64]
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_drawnLines__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig II>I
    add rsp, 16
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
    push qword [rbp+40]
    push 4104
    push qword [rbp-16]
    call f_jgetf_wrap__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L51
    mov rax, [rbp-96]
    jmp .L52
.L51:
    mov rax, [rbp-88]
.L52:
    add rax, 8
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_GDSwtRichText_Frame__uset_width ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L53
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L53:
    push qword [rbp+40]
    push 4104
    mov rax, [rbp-80]
    add rax, 6
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_GDSwtRichText_Frame__uset_height ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    call f_GDSwtRichText_Frame__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDSwtRichText_Frame__uget_height ; jsig I>I
    add rsp, 8
    push rax
    call f_BufferedImage__sget_TYPE_INT_ARGB ; jsig >I
    push rax
    call f_BufferedImage__new_3 ; jsig III>I
    add rsp, 24
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-112]
    call f_jm_createGraphics_0 ; jsig I>I
    add rsp, 8
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L55
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L55:
    call f_jr_lmark ; jsig >I
    mov [rbp-128], rax
    xor eax, eax
    mov [rbp-136], rax
.L56:
.L58:
    push qword [rbp-120]
    call f_RenderingHints__sget_KEY_ANTIALIASING ; jsig >I
    push rax
    call f_RenderingHints__sget_VALUE_ANTIALIAS_ON ; jsig >I
    push rax
    call f_jm_setRenderingHint_2__hOO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L60
    jmp .L59
.L60:
    push qword [rbp-120]
    call f_RenderingHints__sget_KEY_TEXT_ANTIALIASING ; jsig >I
    push rax
    call f_RenderingHints__sget_VALUE_TEXT_ANTIALIAS_ON ; jsig >I
    push rax
    call f_jm_setRenderingHint_2__hOO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L61
    jmp .L59
.L61:
    call f_jr_lmark ; jsig >I
    mov [rbp-144], rax
    mov rax, [rbp-64]
    mov [rbp-152], rax
    push qword [rbp-152]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L62
    jmp .L59
.L62:
    push qword [rbp-152]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L63
    jmp .L59
.L63:
    call f_jr_lmark ; jsig >I
    mov [rbp-168], rax
.L64:
    push qword [rbp-168]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-160]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L66
    jmp .L65
.L66:
    push qword [rbp-160]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L67
    jmp .L59
.L67:
    call f_jr_lmark ; jsig >I
    mov [rbp-184], rax
    push qword [rbp-176]
    call f_jgetf_layout__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iLine ; jsig I>I
    add rsp, 8
    mov [rbp-192], rax
    push qword [rbp-192]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L68
    jmp .L59
.L68:
    push qword [rbp+40]
    call f_GDSwtRichText_Frame__uget_width ; jsig I>I
    add rsp, 8
    sub rax, 8
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp-192]
    call f_jm_getAdvance_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-200], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L69
    jmp .L59
.L69:
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    lea rax, [jlso_83fe6ae161795fb137bd]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jgetf_align__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L70
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-200]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    jmp .L71
.L70:
    lea rax, [jlso_7a4c2f23eec4928791a8]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jgetf_align__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L72
    mov rax, [rbp-200]
    jmp .L73
.L72:
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
.L73:
.L71:
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-208], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L74
    jmp .L59
.L74:
    push qword [rbp-208]
    push qword [rbp-176]
    call f_jgetf_baseline__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iLine ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_AffineTransform__s_getTranslateInstance_2__hDD ; jsig II>I
    add rsp, 16
    mov [rbp-216], rax
    push qword [rbp-216]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L75
    jmp .L59
.L75:
    call f_jr_lmark ; jsig >I
    mov [rbp-224], rax
    mov rax, [rbp-40]
    mov [rbp-232], rax
    push qword [rbp-232]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L76
    jmp .L59
.L76:
    push qword [rbp-232]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-240], rax
    push qword [rbp-240]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L77
    jmp .L59
.L77:
    call f_jr_lmark ; jsig >I
    mov [rbp-248], rax
.L78:
    push qword [rbp-248]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-240]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L80
    jmp .L79
.L80:
    push qword [rbp-240]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-256], rax
    push qword [rbp-256]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L81
    jmp .L59
.L81:
    call f_jr_lmark ; jsig >I
    mov [rbp-264], rax
    push qword [rbp-8]
    push qword [rbp-256]
    call f_jgetf_shadow__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig I>I
    add rsp, 8
    test rax, rax
    jge .L83
    push qword [rbp-256]
    call f_jgetf_outline__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig I>I
    add rsp, 8
    test rax, rax
    jge .L83
    mov eax, 1
    jmp .L84
.L83:
    xor eax, eax
.L84:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L82
    jmp .L78
    jmp .L85
.L82:
    cmp qword [g_jexc], 0
    je .L86
    jmp .L59
.L86:
.L85:
    push 0
    push qword [rbp-256]
    call f_jgetf_begin__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-176]
    call f_jgetf_start__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iLine ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-272], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L87
    jmp .L59
.L87:
    push qword [rbp-192]
    call f_jm_getCharacterCount_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-256]
    call f_jgetf_end__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-176]
    call f_jgetf_start__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iLine ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-280], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L88
    jmp .L59
.L88:
    mov rax, [rbp-272]
    cmp rax, [rbp-280]
    jl .L89
    jmp .L78
.L89:
    push qword [rbp-192]
    push qword [rbp-216]
    call f_jm_getOutline_1__hO__xAffineTransform ; jsig II>I
    add rsp, 16
    mov [rbp-288], rax
    push qword [rbp-288]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L90
    jmp .L59
.L90:
    push qword [rbp-216]
    push qword [rbp-192]
    push qword [rbp-272]
    push qword [rbp-280]
    call f_jm_getLogicalHighlightShape_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_createTransformedShape_1__hO ; jsig II>I
    add rsp, 16
    mov [rbp-296], rax
    push qword [rbp-296]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L91
    jmp .L59
.L91:
    push qword [rbp-120]
    push qword [rbp-296]
    call f_jm_setClip_1__hO__xShape ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L92
    jmp .L59
.L92:
    push qword [rbp-8]
    push qword [rbp-256]
    call f_jgetf_shadow__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig I>I
    add rsp, 8
    test rax, rax
    setge al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L93
    call f_jr_lmark ; jsig >I
    mov [rbp-304], rax
    push qword [rbp-16]
    call f_jgetf_markup__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L94
    mov rax, 2
    jmp .L95
.L94:
    push qword [rbp-16]
    call f_jgetf_distance__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
.L95:
    mov [rbp-312], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L96
    jmp .L59
.L96:
    push qword [rbp-16]
    call f_jgetf_markup__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L97
    call f_Math__sget_PI ; jsig >I
    push rax
    mov rax, 4
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    jmp .L98
.L97:
    push qword [rbp-16]
    call f_jgetf_direction__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
.L98:
    mov [rbp-320], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L99
    jmp .L59
.L99:
    mov rax, [rbp-312]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-320]
    call f_Math__s_cos_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-312]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-320]
    call f_Math__s_sin_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_AffineTransform__s_getTranslateInstance_2__hDD ; jsig II>I
    add rsp, 16
    mov [rbp-328], rax
    push qword [rbp-328]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L100
    jmp .L59
.L100:
    push qword [rbp-120]
    push qword [rbp-256]
    call f_jgetf_shadow__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig I>I
    add rsp, 8
    push rax
    call f_Color__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setColor_1__hO__xColor ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L101
    jmp .L59
.L101:
    push qword [rbp-120]
    push qword [rbp-328]
    push qword [rbp-288]
    call f_jm_createTransformedShape_1__hO__xShape ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_fill_1__hO ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L102
    jmp .L59
.L102:
    push qword [rbp-304]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L103
.L93:
    cmp qword [g_jexc], 0
    je .L104
    jmp .L59
.L104:
.L103:
    push qword [rbp-8]
    push qword [rbp-256]
    call f_jgetf_outline__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig I>I
    add rsp, 8
    test rax, rax
    setge al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L105
    push qword [rbp-120]
    push qword [rbp-256]
    call f_jgetf_outline__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iSpan ; jsig I>I
    add rsp, 8
    push rax
    call f_Color__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setColor_1__hO__xColor ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L106
    jmp .L59
.L106:
    push qword [rbp-120]
    push 1
    push qword [rbp-16]
    call f_jgetf_outlineWidth__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, 4611686018427387904 ; 2.0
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
    call f_BasicStroke__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setStroke_1__hO__xBasicStroke ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L107
    jmp .L59
.L107:
    push qword [rbp-120]
    push qword [rbp-288]
    call f_jm_draw_1__hO__xShape ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L108
    jmp .L59
.L108:
    jmp .L109
.L105:
    cmp qword [g_jexc], 0
    je .L110
    jmp .L59
.L110:
.L109:
    push qword [rbp-120]
    push 0
    call f_jm_setClip_1__hN ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L111
    jmp .L59
.L111:
    push qword [rbp-264]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L78
.L79:
    push qword [rbp-224]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L112
    jmp .L59
.L112:
    push qword [rbp-192]
    push qword [rbp-120]
    push qword [rbp-208]
    push qword [rbp-176]
    call f_jgetf_baseline__of_org_dallbinary_dgame_dinit_dGDSwtRichText_iLine ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jm_draw_3__hODD__xGraphics2D_float_float ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L113
    jmp .L59
.L113:
    push qword [rbp-184]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L64
.L65:
    push qword [rbp-144]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L114
    jmp .L59
.L114:
    jmp .L59
    jmp .L58
.L59:
    push qword [rbp-128]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L57
    jmp .L56
.L57:
    push qword [rbp-128]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    call f_jr_excTake ; jsig >I
    mov [rbp-144], rax
    push qword [rbp-144]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-120]
    call f_jm_dispose_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L115
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L115:
    push qword [rbp-144]
    call f_jr_excSet ; jsig I>I
    add rsp, 8
    push qword [rbp-128]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L116
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L116:
    push qword [rbp+40]
    push qword [rbp-112]
    call f_jm_getRaster_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getDataBuffer_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jcast_DataBufferInt ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getData_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSwtRichText_Frame__uset_pixels ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L117
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L117:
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
f_GDSwtRichText_Frame__new_3: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDSwtRichText_Frame__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDSwtRichText_Frame
    push jsize_GDSwtRichText_Frame
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDSwtRichText_Frame__init_3 ; jsig IIII>I
    add rsp, 32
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

