; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDCharacterSelector extends Object
; jfield GDCharacterSelector cards labels bounds animations focused selected lockedChoice selectedFrame lockedFrame inputFrame
; jreflect GDCharacterSelector cards:18:ArrayList labels:18:String[] bounds:18:int[] animations:18:String[][] focused:2:int selected:2:String lockedChoice:2:String selectedFrame:2:long lockedFrame:2:long inputFrame:2:long
; jprim GDCharacterSelector focused selectedFrame lockedFrame inputFrame
; jfref GDCharacterSelector cards:ArrayList labels:String[] bounds:int[] animations:String[][] selected:String lockedChoice:String
section .data
g_GDCharacterSelector__sinit: dq 0
g_GDCharacterSelector__sv_EMPTY: dq 0
section .text
f_GDCharacterSelector__sget_EMPTY: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDCharacterSelector__clinit ; jsig >I
    push qword [g_GDCharacterSelector__sv_EMPTY]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDCharacterSelector__sset_EMPTY: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDCharacterSelector__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDCharacterSelector__sv_EMPTY]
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
f_GDCharacterSelector__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDCharacterSelector__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDCharacterSelector__sinit], 1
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
    lea rax, [g_GDCharacterSelector__sv_EMPTY]
    push rax
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_GDCharacterSelector__new_3 ; jsig III>I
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
; jstr d41d8cd98f00b204e980 0
f_GDCharacterSelector__initFields: ; jsig I>I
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
    call f_ArrayList__new_0 ; jsig >I
    push rax
    call f_GDCharacterSelector__uset_cards ; jsig II>I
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
    call f_GDCharacterSelector__uset_selected ; jsig II>I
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
    call f_GDCharacterSelector__uset_lockedChoice ; jsig II>I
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
    push -1
    call f_GDCharacterSelector__uset_selectedFrame ; jsig II>I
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
    push -1
    call f_GDCharacterSelector__uset_lockedFrame ; jsig II>I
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
    push -1
    call f_GDCharacterSelector__uset_inputFrame ; jsig II>I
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
f_GDCharacterSelector__init_3: ; jsig IIII>I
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
    call f_GDCharacterSelector__initFields ; jsig I>I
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
    call f_GDCharacterSelector__uset_labels ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-24]
    call f_GDCharacterSelector__uset_bounds ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-32]
    call f_GDCharacterSelector__uset_animations ; jsig II>I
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
f_GDCharacterSelector__new_3: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDCharacterSelector__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDCharacterSelector
    push jsize_GDCharacterSelector
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDCharacterSelector__init_3 ; jsig IIII>I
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
; jstr d41d8cd98f00b204e980 0
f_GDCharacterSelector__m_reset_0: ; jsig I>I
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
    call f_GDCharacterSelector__uget_cards ; jsig I>I
    add rsp, 8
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
    push 0
    call f_GDCharacterSelector__uset_focused ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDCharacterSelector__uset_selected ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDCharacterSelector__uset_lockedChoice ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push -1
    call f_GDCharacterSelector__uset_selectedFrame ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push -1
    call f_GDCharacterSelector__uset_lockedFrame ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push -1
    call f_GDCharacterSelector__uset_inputFrame ; jsig II>I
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
f_GDCharacterSelector__m_find_1__pS: ; jsig II>I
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
    xor eax, eax
    mov [rbp-24], rax
    mov rax, 1
    mov [rbp-32], rax
.L1:
    cmp qword [rbp-32], 0
    jnz .L3
    mov rax, [rbp-24]
    add rax, 1
    movsxd rax, eax
    mov [rbp-24], rax
.L3:
    mov qword [rbp-32], 0
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+24]
    call f_GDCharacterSelector__uget_cards ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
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
    jnz .L4
    jmp .L2
.L4:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDCharacterSelector__uget_cards ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_id__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L6
.L5:
    cmp qword [g_jexc], 0
    je .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
.L6:
    jmp .L1
.L2:
    cmp qword [g_jexc], 0
    je .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp-8]
    push -1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDCharacterSelector__m_add_2__pOO__xGDInstructionState_GDCharacterSelector_Card: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 80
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
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    push qword [rbp+32]
    call f_GDCharacterSelector__uget_animations ; jsig I>I
    add rsp, 8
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
    xor eax, eax
    mov [rbp-48], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
.L2:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    mov rax, [rbp-48]
    push rax
    push qword [rbp-40]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L4
    jmp .L3
.L4:
    push qword [rbp-40]
    push qword [rbp-48]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
    push qword [rbp-64]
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
    inc qword [rbp-48]
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    cmp rax, 1
    jle .L7
    push qword [rbp-64]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    call f_jgetf_animation__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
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
    push qword [rbp-24]
    push qword [rbp-64]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_images__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig II>I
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
    mov rax, 1
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L10:
    cmp qword [rbp-80], 0
    jnz .L12
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
.L12:
    mov qword [rbp-80], 0
    push qword [rbp-8]
    mov rax, [rbp-72]
    push rax
    push qword [rbp-64]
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
    jnz .L13
    jmp .L11
.L13:
    push qword [rbp-24]
    call f_jgetf_images__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-72]
    sub rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-16]
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_worldImage_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    jmp .L10
.L11:
    cmp qword [g_jexc], 0
    je .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
    jmp .L3
    jmp .L16
.L6:
    cmp qword [g_jexc], 0
    je .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
.L16:
    jmp .L2
.L3:
    push qword [rbp-32]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
    push qword [rbp+32]
    push qword [rbp-24]
    call f_jgetf_id__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_find_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector ; jsig II>I
    add rsp, 16
    mov [rbp-32], rax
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
    cmp qword [rbp-32], 0
    jge .L20
    push qword [rbp+32]
    call f_GDCharacterSelector__uget_cards ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_add_1__hO__xGDCharacterSelector_Card ; jsig II>I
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
    push qword [rbp+32]
    call f_GDCharacterSelector__uget_cards ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push qword [rbp-24]
    call f_jm_set_2__hIO__xint_GDCharacterSelector_Card ; jsig III>I
    add rsp, 24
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
f_GDCharacterSelector__m_confirm_2__pOL__xGDCharacterSelector_Card_long: ; jsig III>I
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
    push qword [rbp-16]
    call f_jgetf_locked__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jgetf_id__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    push rax
    call f_GDCharacterSelector__uset_lockedChoice ; jsig II>I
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
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDCharacterSelector__uset_lockedFrame ; jsig II>I
    add rsp, 16
    jmp .L3
.L1:
    cmp qword [g_jexc], 0
    je .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L5
.L4:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jgetf_id__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    push rax
    call f_GDCharacterSelector__uset_selected ; jsig II>I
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
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDCharacterSelector__uset_selectedFrame ; jsig II>I
    add rsp, 16
.L5:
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
; jstr 6861eefc7e645ef24ca7 4 76 101 102 116
; jstr 760f753576f2955b0074 1 97
; jstr f8241dd6e8e5f7836553 5 82 105 103 104 116
; jstr b5b7d0a2b302c16672d3 1 100
; jstr 83e8d9416fbf007aa22e 6 82 101 116 117 114 110
; jstr 86e6ced8edcc390af9a2 5 83 112 97 99 101
; jstr 386a5e7c27ed024c9efc 12 78 117 109 112 97 100 82 101 116 117 114 110
f_GDCharacterSelector__m_input_2__pOO__xGDInstructionState_GDGameLayer: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-16]
    call f_jm_frameIndex_0 ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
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
    call f_GDCharacterSelector__uget_inputFrame ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-32]
    je .L5
    push qword [rbp+32]
    call f_GDCharacterSelector__uget_cards ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L5
    push qword [rbp-24]
    call f_jm_isVisible_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L3
.L5:
    mov eax, 1
    jmp .L4
.L3:
    xor eax, eax
.L4:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L6
.L2:
    cmp qword [g_jexc], 0
    je .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
.L6:
    push qword [rbp+32]
    push qword [rbp-32]
    call f_GDCharacterSelector__uset_inputFrame ; jsig II>I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp+32]
    call f_GDCharacterSelector__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_titleHit_2__hOA ; jsig III>I
    add rsp, 24
    mov [rbp-40], rax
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
    cmp qword [rbp-40], 0
    je .L12
    push qword [rbp-16]
    lea rax, [jlso_6861eefc7e645ef24ca7]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L12
    push qword [rbp-16]
    lea rax, [jlso_760f753576f2955b0074]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
.L12:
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
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDCharacterSelector__uget_focused ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDCharacterSelector__uget_cards ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    sub rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    call f_GDCharacterSelector__uget_cards ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jirem ; jsig II>I
    add rsp, 16
    push rax
    call f_GDCharacterSelector__uset_focused ; jsig II>I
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
.L9:
    cmp qword [g_jexc], 0
    je .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L16
.L15:
    push qword [rbp-8]
    cmp qword [rbp-40], 1
    je .L20
    push qword [rbp-16]
    lea rax, [jlso_f8241dd6e8e5f7836553]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L20
    push qword [rbp-16]
    lea rax, [jlso_b5b7d0a2b302c16672d3]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L18
.L20:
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
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDCharacterSelector__uget_focused ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    call f_GDCharacterSelector__uget_cards ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jirem ; jsig II>I
    add rsp, 16
    push rax
    call f_GDCharacterSelector__uset_focused ; jsig II>I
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
.L17:
    cmp qword [g_jexc], 0
    je .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L23:
.L22:
.L16:
.L14:
    push qword [rbp-8]
    cmp qword [rbp-40], 2
    je .L27
    push qword [rbp-16]
    lea rax, [jlso_83e8d9416fbf007aa22e]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L27
    push qword [rbp-16]
    lea rax, [jlso_86e6ced8edcc390af9a2]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L27
    push qword [rbp-16]
    lea rax, [jlso_386a5e7c27ed024c9efc]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L25
.L27:
    mov eax, 1
    jmp .L26
.L25:
    xor eax, eax
.L26:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L24
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDCharacterSelector__uget_cards ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDCharacterSelector__uget_focused ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    call f_jm_confirm_2__hOL__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector ; jsig III>I
    add rsp, 24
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
    jmp .L29
.L24:
    cmp qword [g_jexc], 0
    je .L30
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L30:
.L29:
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
; jstr a2435f8fd1230d19c2ee 15 87 97 115 73 116 101 109 83 101 108 101 99 116 101 100
; jstr d1660b1b1405ef9dd44e 19 87 97 115 76 111 99 107 101 100 73 116 101 109 67 104 111 115 101 110
; jstr f20737229b1aa942b6d7 7 65 100 100 73 116 101 109
; jstr 2e16cd7e436dcefb093d 12 83 101 116 73 116 101 109 83 116 97 116 115
; jstr 149e926c0b060f27e754 8 76 111 99 107 73 116 101 109
; jstr 228ba5e0f938357f38f5 3 121 101 115
; jstr 9ca960a7ebf9165bd54f 4 116 114 117 101
; jstr fa405334ff9b52939f3d 10 83 101 108 101 99 116 73 116 101 109
; jstr cfd33840694124b9e255 9 70 111 99 117 115 73 116 101 109
; jstr c103b21cbe846c266df5 10 67 104 111 111 115 101 73 116 101 109
; jstr 4764b463d56da2f25747 12 73 115 73 116 101 109 76 111 99 107 101 100
f_GDCharacterSelector__m_process_3__pOOS__xGDInstruction_GDGameLayer_String: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 96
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
    push qword [rbp-16]
    call f_jgetf_state__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_frameIndex_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    lea rax, [jlso_a2435f8fd1230d19c2ee]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L5
    lea rax, [jlso_d1660b1b1405ef9dd44e]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
.L5:
    mov eax, 1
    jmp .L4
.L3:
    xor eax, eax
.L4:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp+40]
    push qword [rbp-16]
    call f_jgetf_state__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_input_2__hOO__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector ; jsig III>I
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
    push qword [rbp-8]
    lea rax, [jlso_a2435f8fd1230d19c2ee]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_selectedFrame ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-40]
    sete al
    movzx eax, al
    jmp .L8
.L7:
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_lockedFrame ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-40]
    sete al
    movzx eax, al
.L8:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L9
.L2:
    cmp qword [g_jexc], 0
    je .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
.L9:
    push qword [rbp-16]
    push qword [rbp-16]
    push 1
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    lea rax, [jlso_f20737229b1aa942b6d7]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp+40]
    push qword [rbp-16]
    call f_jgetf_state__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    push qword [rbp-16]
    push qword [rbp-16]
    push 2
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-16]
    push 3
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-16]
    push 4
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDCharacterSelector_Card__new_4 ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jm_add_2__hOO__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector ; jsig III>I
    add rsp, 24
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
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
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
    push qword [rbp+40]
    push qword [rbp-48]
    call f_jm_find_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector ; jsig II>I
    add rsp, 16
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
    cmp qword [rbp-56], 0
    jge .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_cards ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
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
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
.L19:
    push qword [rbp-32]
    call f_jr_unnull ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp-80]
    lea rax, [jlso_2e16cd7e436dcefb093d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L22
    xor eax, eax
    mov [rbp-88], rax
    mov rax, 1
    mov [rbp-96], rax
.L23:
    cmp qword [rbp-96], 0
    jnz .L25
    mov rax, [rbp-88]
    add rax, 1
    movsxd rax, eax
    mov [rbp-88], rax
.L25:
    mov qword [rbp-96], 0
    push qword [rbp-8]
    mov rax, [rbp-88]
    push rax
    push qword [rbp-64]
    call f_jgetf_stats__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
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
    jnz .L26
    jmp .L24
.L26:
    push qword [rbp-64]
    call f_jgetf_stats__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    push 0
    push 100
    push qword [rbp-16]
    mov rax, [rbp-88]
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    jmp .L23
.L24:
    cmp qword [g_jexc], 0
    je .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L28:
    jmp .L20
    jmp .L29
.L22:
    push qword [rbp-80]
    lea rax, [jlso_149e926c0b060f27e754]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L30
    push qword [rbp-64]
    lea rax, [jlso_228ba5e0f938357f38f5]
    shr rax, 3
    push rax
    push qword [rbp-16]
    push 2
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equalsIgnoreCase_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L33
    lea rax, [jlso_9ca960a7ebf9165bd54f]
    shr rax, 3
    push rax
    push qword [rbp-16]
    push 2
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equalsIgnoreCase_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L31
.L33:
    mov eax, 1
    jmp .L32
.L31:
    xor eax, eax
.L32:
    push rax
    call f_jsetf_locked__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig II>I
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
    push qword [rbp-64]
    push qword [rbp-16]
    push 3
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_price__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig II>I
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
    jmp .L20
    jmp .L36
.L30:
    push qword [rbp-80]
    lea rax, [jlso_fa405334ff9b52939f3d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L37
    push qword [rbp+40]
    push qword [rbp-48]
    call f_GDCharacterSelector__uset_selected ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-56]
    call f_GDCharacterSelector__uset_focused ; jsig II>I
    add rsp, 16
    jmp .L20
    jmp .L38
.L37:
    push qword [rbp-80]
    lea rax, [jlso_cfd33840694124b9e255]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L39
    push qword [rbp+40]
    push qword [rbp-56]
    call f_GDCharacterSelector__uset_focused ; jsig II>I
    add rsp, 16
    jmp .L20
    jmp .L40
.L39:
    push qword [rbp-80]
    lea rax, [jlso_c103b21cbe846c266df5]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L41
    push qword [rbp+40]
    push qword [rbp-64]
    push qword [rbp-40]
    call f_jm_confirm_2__hOL__xGDCharacterSelector_Card_long__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector ; jsig III>I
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
    jmp .L20
    jmp .L43
.L41:
    push qword [rbp-80]
    lea rax, [jlso_4764b463d56da2f25747]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L44
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jgetf_locked__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L45
.L44:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L45:
.L43:
.L40:
.L38:
.L36:
.L29:
    jmp .L20
    jmp .L19
.L20:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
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
f_GDCharacterSelector__m_selected_0: ; jsig I>I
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
    call f_GDCharacterSelector__uget_selected ; jsig I>I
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
f_GDCharacterSelector__m_lockedChoice_0: ; jsig I>I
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
    call f_GDCharacterSelector__uget_lockedChoice ; jsig I>I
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
; jstr d41d8cd98f00b204e980 0
f_GDCharacterSelector__m_focused_0: ; jsig I>I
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
    call f_GDCharacterSelector__uget_cards ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    jmp .L2
.L1:
    push qword [rbp+16]
    call f_GDCharacterSelector__uget_cards ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDCharacterSelector__uget_focused ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_id__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
.L2:
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDCharacterSelector__s_button_6__pOAIIIS: ; jsig IIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 96
    call f_GDCharacterSelector__clinit ; jsig >I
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
    mov rax, [rbp-32]
    imul rax, rax, 4
    movsxd rax, eax
    mov rcx, rax
    mov rax, 2
    add rax, rcx
    movsxd rax, eax
    mov [rbp-64], rax
    mov rax, [rbp-40]
    push rax
    push qword [rbp-24]
    push qword [rbp-64]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-72], rax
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
    mov rax, [rbp-48]
    push rax
    push qword [rbp-24]
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-80], rax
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
    mov rax, [rbp-64]
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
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
    mov rax, [rbp-64]
    add rax, 3
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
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
    push qword [rbp-72]
    push qword [rbp-80]
    push qword [rbp-88]
    push qword [rbp-96]
    push 3762080
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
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
    push qword [rbp-16]
    push qword [rbp-56]
    mov rax, [rbp-72]
    push rax
    push qword [rbp-88]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-80]
    push rax
    push qword [rbp-96]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_GDSettingsDialog__s_center_4__hOSII__xGraphics_String_int_int ; jsig IIII>I
    add rsp, 32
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
; jstr a6ccbd9f07424f424c52 1 60
; jstr 60f0933a262c16b7b738 1 62
f_GDCharacterSelector__m_paint_3__pOII__xGraphics_int_int: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 216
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
    call f_GDCharacterSelector__uget_cards ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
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
    push qword [rbp-16]
    call f_jm_getFont_0 ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    call f_jm_getColor_0 ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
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
    mov [rbp-56], rax
    xor eax, eax
    mov [rbp-64], rax
.L6:
.L8:
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L10
    jmp .L9
.L10:
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push 1320510
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L9
.L11:
    push qword [rbp-16]
    call f_Font__sget_FACE_SYSTEM ; jsig >I
    push rax
    call f_Font__sget_STYLE_BOLD ; jsig >I
    push rax
    push 32
    call f_Font__s_getFont_3__hIII__xint_int_int ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_setFont_1__hO__xFont ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L9
.L12:
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_labels ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-72]
    mov rax, [rbp-32]
    add rax, 66
    movsxd rax, eax
    push rax
    call f_GDSettingsDialog__s_center_4__hOSII__xGraphics_String_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L9
.L13:
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
    mov rax, -1
    mov [rbp-88], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L14:
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-104], 0
    jnz .L16
    mov rax, [rbp-88]
    add rax, 1
    movsxd rax, eax
    mov [rbp-88], rax
.L16:
    mov qword [rbp-104], 0
    cmp qword [rbp-88], 1
    jle .L17
    jmp .L15
.L17:
    call f_jr_lmark ; jsig >I
    mov [rbp-112], rax
    push qword [rbp-8]
    push qword [rbp-88]
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_cards ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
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
    jz .L18
    jmp .L14
    jmp .L19
.L18:
    cmp qword [g_jexc], 0
    je .L20
    jmp .L9
.L20:
.L19:
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_cards ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_focused ; jsig I>I
    add rsp, 8
    add rax, [rbp-88]
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_cards ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_floorMod_2__hII ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L9
.L21:
    mov rax, [rbp-88]
    imul rax, rax, 258
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-72]
    add rax, rcx
    movsxd rax, eax
    mov [rbp-128], rax
    mov rax, [rbp-32]
    add rax, 128
    movsxd rax, eax
    push rax
    mov rax, 28
    push rax
    push qword [rbp-88]
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-136], rax
    cmp qword [rbp-88], 0
    jne .L22
    mov rax, 268
    jmp .L23
.L22:
    mov rax, 190
.L23:
    mov [rbp-144], rax
    cmp qword [rbp-88], 0
    jne .L24
    mov rax, 362
    jmp .L25
.L24:
    mov rax, 304
.L25:
    mov [rbp-152], rax
    push qword [rbp-16]
    mov rax, [rbp-128]
    push rax
    push qword [rbp-144]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    sub rax, 3
    movsxd rax, eax
    push rax
    mov rax, [rbp-136]
    sub rax, 3
    movsxd rax, eax
    push rax
    mov rax, [rbp-144]
    add rax, 6
    movsxd rax, eax
    push rax
    mov rax, [rbp-152]
    add rax, 6
    movsxd rax, eax
    push rax
    cmp qword [rbp-88], 0
    jne .L26
    mov rax, 15319140
    jmp .L27
.L26:
    mov rax, 3426409
.L27:
    push rax
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L28
    jmp .L9
.L28:
    push qword [rbp-16]
    mov rax, [rbp-128]
    push rax
    push qword [rbp-144]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-136]
    push qword [rbp-144]
    push qword [rbp-152]
    push 2242903
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L29
    jmp .L9
.L29:
    push qword [rbp-8]
    push qword [rbp-120]
    call f_jgetf_images__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L30
    call f_jr_lmark ; jsig >I
    mov [rbp-160], rax
    push qword [rbp-120]
    call f_jgetf_images__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    push rax
    call f_System__s_currentTimeMillis_0 ; jsig >I
    push rax
    push 120
    call f_jldiv ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-120]
    call f_jgetf_images__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jlrem ; jsig II>I
    add rsp, 16
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-168], rax
    push qword [rbp-168]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L31
    jmp .L9
.L31:
    cmp qword [rbp-88], 0
    jne .L32
    mov rax, 128
    jmp .L33
.L32:
    mov rax, 92
.L33:
    mov [rbp-176], rax
    push qword [rbp-168]
    call f_jm_getSource_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I>I
    add rsp, 8
    mov [rbp-184], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L34
    jmp .L9
.L34:
    push qword [rbp-168]
    call f_jm_getSource_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getHeight_0 ; jsig I>I
    add rsp, 8
    mov [rbp-192], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L35
    jmp .L9
.L35:
    push 1
    push qword [rbp-184]
    push qword [rbp-192]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-200], rax
    mov rax, [rbp-184]
    imul rax, [rbp-176]
    movsxd rax, eax
    push rax
    push qword [rbp-200]
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov [rbp-208], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L36
    jmp .L9
.L36:
    mov rax, [rbp-192]
    imul rax, [rbp-176]
    movsxd rax, eax
    push rax
    push qword [rbp-200]
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov [rbp-216], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L37
    jmp .L9
.L37:
    push qword [rbp-168]
    push qword [rbp-16]
    mov rax, [rbp-128]
    push rax
    push qword [rbp-208]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-136]
    add rax, 20
    movsxd rax, eax
    push rax
    mov rax, [rbp-176]
    sub rax, [rbp-216]
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push 0
    push qword [rbp-208]
    push qword [rbp-216]
    call f_jm_draw_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIIII>I
    add rsp, 56
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L38
    jmp .L9
.L38:
    push qword [rbp-160]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L39
.L30:
    cmp qword [g_jexc], 0
    je .L40
    jmp .L9
.L40:
.L39:
    push qword [rbp-16]
    call f_Font__sget_FACE_SYSTEM ; jsig >I
    push rax
    call f_Font__sget_STYLE_BOLD ; jsig >I
    push rax
    push 21
    call f_Font__s_getFont_3__hIII__xint_int_int ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_setFont_1__hO__xFont ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L41
    jmp .L9
.L41:
    push qword [rbp-16]
    push qword [rbp-120]
    call f_jgetf_name__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    mov rax, [rbp-136]
    add rax, [rbp-152]
    movsxd rax, eax
    sub rax, 176
    movsxd rax, eax
    push rax
    call f_GDSettingsDialog__s_center_4__hOSII__xGraphics_String_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L42
    jmp .L9
.L42:
    push qword [rbp-16]
    call f_Font__sget_FACE_SYSTEM ; jsig >I
    push rax
    call f_Font__sget_STYLE_PLAIN ; jsig >I
    push rax
    push 15
    call f_Font__s_getFont_3__hIII__xint_int_int ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_setFont_1__hO__xFont ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L43
    jmp .L9
.L43:
    push qword [rbp-16]
    push qword [rbp-120]
    call f_jgetf_description__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    mov rax, [rbp-136]
    add rax, [rbp-152]
    movsxd rax, eax
    sub rax, 148
    movsxd rax, eax
    push rax
    call f_GDSettingsDialog__s_center_4__hOSII__xGraphics_String_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L44
    jmp .L9
.L44:
    xor eax, eax
    mov [rbp-160], rax
    mov rax, 1
    mov [rbp-168], rax
.L45:
    cmp qword [rbp-168], 0
    jnz .L47
    mov rax, [rbp-160]
    add rax, 1
    movsxd rax, eax
    mov [rbp-160], rax
.L47:
    mov qword [rbp-168], 0
    push qword [rbp-8]
    mov rax, [rbp-160]
    push rax
    push qword [rbp-120]
    call f_jgetf_stats__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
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
    jnz .L48
    jmp .L46
.L48:
    mov rax, [rbp-136]
    add rax, [rbp-152]
    movsxd rax, eax
    sub rax, 112
    movsxd rax, eax
    push rax
    mov rax, 27
    imul rax, [rbp-160]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-176], rax
    mov rax, [rbp-128]
    push rax
    push qword [rbp-144]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    add rax, 82
    movsxd rax, eax
    mov [rbp-184], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L49
    jmp .L9
.L49:
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_labels ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-160]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-128]
    push rax
    push qword [rbp-144]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    add rax, 44
    movsxd rax, eax
    push rax
    push qword [rbp-176]
    call f_GDSettingsDialog__s_center_4__hOSII__xGraphics_String_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L50
    jmp .L9
.L50:
    push qword [rbp-16]
    push qword [rbp-184]
    mov rax, [rbp-176]
    sub rax, 5
    movsxd rax, eax
    push rax
    mov rax, [rbp-144]
    sub rax, 100
    movsxd rax, eax
    push rax
    push 10
    push 1320510
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L51
    jmp .L9
.L51:
    push qword [rbp-16]
    push qword [rbp-184]
    mov rax, [rbp-176]
    sub rax, 5
    movsxd rax, eax
    push rax
    mov rax, [rbp-144]
    sub rax, 100
    movsxd rax, eax
    push rax
    push qword [rbp-120]
    call f_jgetf_stats__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-160]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push 100
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    push 10
    push 5297852
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L52
    jmp .L9
.L52:
    jmp .L45
.L46:
    cmp qword [g_jexc], 0
    je .L53
    jmp .L9
.L53:
    push qword [rbp-8]
    push qword [rbp-120]
    call f_jgetf_locked__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L57
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-120]
    call f_jgetf_id__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L55
.L57:
    mov eax, 1
    jmp .L56
.L55:
    xor eax, eax
.L56:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L54
    push qword [rbp-16]
    push qword [rbp-120]
    call f_jgetf_locked__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L58
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_labels ; jsig I>I
    add rsp, 8
    push rax
    push 6
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_9286618fe0b2c104a3fb]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-120]
    call f_jgetf_price__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    jmp .L59
.L58:
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_labels ; jsig I>I
    add rsp, 8
    push rax
    push 5
    call f_jr_aget ; jsig II>I
    add rsp, 16
.L59:
    push rax
    push qword [rbp-128]
    mov rax, [rbp-136]
    add rax, [rbp-152]
    movsxd rax, eax
    sub rax, 24
    movsxd rax, eax
    push rax
    call f_GDSettingsDialog__s_center_4__hOSII__xGraphics_String_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L60
    jmp .L9
.L60:
    jmp .L61
.L54:
    cmp qword [g_jexc], 0
    je .L62
    jmp .L9
.L62:
.L61:
    push qword [rbp-112]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L14
.L15:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-16]
    call f_Font__sget_FACE_SYSTEM ; jsig >I
    push rax
    call f_Font__sget_STYLE_BOLD ; jsig >I
    push rax
    push 23
    call f_Font__s_getFont_3__hIII__xint_int_int ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_setFont_1__hO__xFont ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L63
    jmp .L9
.L63:
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-24]
    push qword [rbp-32]
    lea rax, [jlso_a6ccbd9f07424f424c52]
    shr rax, 3
    push rax
    call f_GDCharacterSelector__s_button_6__hOAIIIS ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L64
    jmp .L9
.L64:
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 1
    push qword [rbp-24]
    push qword [rbp-32]
    lea rax, [jlso_60f0933a262c16b7b738]
    shr rax, 3
    push rax
    call f_GDCharacterSelector__s_button_6__hOAIIIS ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L65
    jmp .L9
.L65:
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 2
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_cards ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_focused ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_locked__of_org_dallbinary_dgame_dcanvas_dGDCharacterSelector_iCard ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L66
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_labels ; jsig I>I
    add rsp, 8
    push rax
    push 6
    call f_jr_aget ; jsig II>I
    add rsp, 16
    jmp .L67
.L66:
    push qword [rbp+40]
    call f_GDCharacterSelector__uget_labels ; jsig I>I
    add rsp, 8
    push rax
    push 4
    call f_jr_aget ; jsig II>I
    add rsp, 16
.L67:
    push rax
    call f_GDCharacterSelector__s_button_6__hOAIIIS ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L68
    jmp .L9
.L68:
    jmp .L9
    jmp .L8
.L9:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L7
    jmp .L6
.L7:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    call f_jr_excTake ; jsig >I
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_setFont_1__hO__xFont ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L69
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L69:
    push qword [rbp-16]
    push qword [rbp-48]
    call f_jm_setColor_1__hI__xint ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L70
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L70:
    push qword [rbp-72]
    call f_jr_excSet ; jsig I>I
    add rsp, 8
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L71
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L71:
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

; jclass GDCharacterSelector_Card extends Object
; jfield GDCharacterSelector_Card id name description animation stats images locked price
; jreflect GDCharacterSelector_Card id:16:String name:16:String description:16:String animation:16:String stats:16:int[] images:0:GDWorldImage[] locked:0:boolean price:0:int
; jprim GDCharacterSelector_Card locked price
; jfref GDCharacterSelector_Card id:String name:String description:String animation:String stats:int[] images:GDWorldImage[]
; jouter GDCharacterSelector_Card GDCharacterSelector
section .data
g_GDCharacterSelector_Card__sinit: dq 0
section .text
f_GDCharacterSelector_Card__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDCharacterSelector_Card__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDCharacterSelector_Card__sinit], 1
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
f_GDCharacterSelector_Card__initFields: ; jsig I>I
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
    push 3
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDCharacterSelector_Card__uset_stats ; jsig II>I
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
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_GDCharacterSelector_Card__uset_images ; jsig II>I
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
f_GDCharacterSelector_Card__init_4: ; jsig IIIII>I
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
    call f_GDCharacterSelector_Card__initFields ; jsig I>I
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
    call f_GDCharacterSelector_Card__uset_id ; jsig II>I
    add rsp, 16
    push qword [rbp+48]
    push qword [rbp-24]
    call f_GDCharacterSelector_Card__uset_name ; jsig II>I
    add rsp, 16
    push qword [rbp+48]
    push qword [rbp-32]
    call f_GDCharacterSelector_Card__uset_description ; jsig II>I
    add rsp, 16
    push qword [rbp+48]
    push qword [rbp-40]
    call f_GDCharacterSelector_Card__uset_animation ; jsig II>I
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
f_GDCharacterSelector_Card__new_4: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDCharacterSelector_Card__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDCharacterSelector_Card
    push jsize_GDCharacterSelector_Card
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+40]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDCharacterSelector_Card__init_4 ; jsig IIIII>I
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

