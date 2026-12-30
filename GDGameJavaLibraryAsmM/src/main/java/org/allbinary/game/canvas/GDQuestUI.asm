; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDQuestUI extends Object
; jfield GDQuestUI items enabled
; jreflect GDQuestUI items:18:LinkedHashMap enabled:0:boolean
; jprim GDQuestUI enabled
; jfref GDQuestUI items:LinkedHashMap
section .data
g_GDQuestUI__sinit: dq 0
section .text
f_GDQuestUI__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDQuestUI__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDQuestUI__sinit], 1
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
f_GDQuestUI__initFields: ; jsig I>I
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
    call f_LinkedHashMap__new_0 ; jsig >I
    push rax
    call f_GDQuestUI__uset_items ; jsig II>I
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
f_GDQuestUI__init_0: ; jsig I>I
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
    call f_GDQuestUI__initFields ; jsig I>I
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
f_GDQuestUI__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDQuestUI__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDQuestUI
    push jsize_GDQuestUI
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDQuestUI__init_0 ; jsig I>I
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
f_GDQuestUI__m_panel_5__pSSSII: ; jsig IIIIII>I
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
    call f_GDQuestUI__uset_enabled ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push qword [rbp+56]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    call f_Panel__new_6 ; jsig IIIIII>I
    add rsp, 48
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDQuestUI__m_reset_0: ; jsig I>I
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
    call f_GDQuestUI__uget_items ; jsig I>I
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
    call f_GDQuestUI__uset_enabled ; jsig II>I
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
; jstr e4884797b58f7d847f45 12 73 110 118 101 110 116 111 114 105 101 115 46
; jstr 270628ab0d80ee428b35 1 46
; jstr 9423149b66294720796c 6 46 67 111 117 110 116
f_GDQuestUI__m_quantity_4__pOSSI__xGDInstruction_String_String_int: ; jsig IIIII>I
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
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDQuestUI__uget_items ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+48]
    call f_GDQuestUI__uget_items ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push qword [rbp-32]
    push 0
    call f_GDQuestUI_Item__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_put_2__hSO__xString_GDQuestUI_Item ; jsig III>I
    add rsp, 24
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
    jmp .L3
.L1:
    cmp qword [g_jexc], 0
    je .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
.L3:
    push 0
    push qword [rbp-40]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
    push qword [rbp+48]
    call f_GDQuestUI__uget_items ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-48]
    call f_jsetf_count__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iItem ; jsig II>I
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
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_scene__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_e4884797b58f7d847f45]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_270628ab0d80ee428b35]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_9423149b66294720796c]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-48]
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_set_3__hOSO ; jsig IIII>I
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
; jstr 38241b3fdb46838b048f 23 73 110 118 101 110 116 111 114 121 85 73 58 58 68 101 102 105 110 101 73 116 101 109
; jstr 13da99bbd7fb126857f1 10 67 111 110 115 117 109 97 98 108 101
; jstr 5fbebb94a1d76f78379e 25 73 110 118 101 110 116 111 114 105 101 115 58 58 83 101 116 73 116 101 109 67 111 117 110 116
; jstr d470b9b017a31dbd443b 21 73 110 118 101 110 116 111 114 121 85 73 58 58 65 100 100 73 116 101 109 115
; jstr faeaa88a09aa70af6da7 23 73 110 118 101 110 116 111 114 105 101 115 58 58 82 101 109 111 118 101 73 116 101 109
; jstr a663d09a5436e2eafbda 10 82 101 109 111 118 101 73 116 101 109
; jstr 27c427fbb0728112442a 30 73 110 118 101 110 116 111 114 105 101 115 58 58 83 101 116 73 115 73 116 101 109 69 113 117 105 112 112 101 100
; jstr 228ba5e0f938357f38f5 3 121 101 115
; jstr 5eb445f26c7a13a09ad9 2 58 58
f_GDQuestUI__m_process_2__pOS__xGDInstruction_String: ; jsig III>I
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
    push qword [rbp-8]
    lea rax, [jlso_38241b3fdb46838b048f]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+32]
    call f_GDQuestUI__uget_items ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-16]
    push 1
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-16]
    push 2
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_13da99bbd7fb126857f1]
    shr rax, 3
    push rax
    push qword [rbp-16]
    push qword [rbp-16]
    push 5
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_GDQuestUI_Item__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_put_2__hSO__xString_GDQuestUI_Item ; jsig III>I
    add rsp, 24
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
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L3
.L1:
    cmp qword [g_jexc], 0
    je .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
.L3:
    push qword [rbp-8]
    lea rax, [jlso_5fbebb94a1d76f78379e]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp+32]
    push qword [rbp-16]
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
    push qword [rbp-16]
    push 2
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_quantity_4__hOSSI__xGDInstruction_String_String_int__of_org_dallbinary_dgame_dcanvas_dGDQuestUI ; jsig IIIII>I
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
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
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
    lea rax, [jlso_d470b9b017a31dbd443b]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L12
    lea rax, [jlso_faeaa88a09aa70af6da7]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_equals_1__hS ; jsig II>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    push qword [rbp-16]
    push qword [rbp-16]
    push 2
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp+32]
    call f_GDQuestUI__uget_items ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L14
    push qword [rbp+32]
    call f_GDQuestUI__uget_items ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_count__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iItem ; jsig I>I
    add rsp, 8
    jmp .L15
.L14:
    xor eax, eax
.L15:
    mov [rbp-48], rax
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
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-16]
    push qword [rbp-16]
    push 1
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-40]
    mov rax, [rbp-48]
    push rax
    push qword [rbp-24]
    lea rax, [jlso_a663d09a5436e2eafbda]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L17
    mov rax, -1
    jmp .L18
.L17:
    push qword [rbp-16]
    push 3
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
.L18:
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_quantity_4__hOSSI__xGDInstruction_String_String_int__of_org_dallbinary_dgame_dcanvas_dGDQuestUI ; jsig IIIII>I
    add rsp, 40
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
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L20
.L9:
    cmp qword [g_jexc], 0
    je .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L21:
.L20:
    push qword [rbp-8]
    lea rax, [jlso_27c427fbb0728112442a]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L22
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    push qword [rbp+32]
    call f_GDQuestUI__uget_items ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-16]
    push 2
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    cmp qword [rbp-40], 0
    jne .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
    push qword [rbp-40]
    lea rax, [jlso_228ba5e0f938357f38f5]
    shr rax, 3
    push rax
    push qword [rbp-16]
    push 3
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equalsIgnoreCase_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_equipped__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iItem ; jsig II>I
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
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L26
.L22:
    cmp qword [g_jexc], 0
    je .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L27:
.L26:
    push qword [rbp-16]
    push qword [rbp-16]
    push 0
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jgetf_selection__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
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
    xor eax, eax
    mov [rbp-32], rax
    push qword [rbp-24]
    push qword [rbp-24]
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_lastIndexOf_1__hS ; jsig II>I
    add rsp, 16
    add rax, 2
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
    jz .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L29:
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    push qword [rbp-16]
    call f_jgetf_selection__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-56]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
.L32:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L34
    jmp .L33
.L34:
    push qword [rbp-64]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_questPanel__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_Panel__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L36
    lea rax, [rbp-32]
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp-80]
    call f_jgetf_questPanel__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-80]
    push qword [rbp-40]
    call f_jm_process_3__hOOS__xGDInstruction_GDGameLayer_String__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iPanel ; jsig IIII>I
    add rsp, 32
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jasg ; jsig II>I
    add rsp, 16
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
    jmp .L38
.L36:
    cmp qword [g_jexc], 0
    je .L39
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L39:
.L38:
    jmp .L32
.L33:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L40
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L40:
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

; jclass GDQuestUI_Task extends Object
; jfield GDQuestUI_Task title target reward progress claimed
; jreflect GDQuestUI_Task title:16:String target:16:int reward:16:int progress:0:int claimed:0:boolean
; jprim GDQuestUI_Task target reward progress claimed
; jfref GDQuestUI_Task title:String
; jouter GDQuestUI_Task GDQuestUI
section .data
g_GDQuestUI_Task__sinit: dq 0
section .text
f_GDQuestUI_Task__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDQuestUI_Task__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDQuestUI_Task__sinit], 1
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
f_GDQuestUI_Task__initFields: ; jsig I>I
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
f_GDQuestUI_Task__init_3: ; jsig IIII>I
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
    call f_GDQuestUI_Task__initFields ; jsig I>I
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
    call f_GDQuestUI_Task__uset_title ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push 1
    push qword [rbp-24]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDQuestUI_Task__uset_target ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-32]
    call f_GDQuestUI_Task__uset_reward ; jsig II>I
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
f_GDQuestUI_Task__new_3: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDQuestUI_Task__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDQuestUI_Task
    push jsize_GDQuestUI_Task
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDQuestUI_Task__init_3 ; jsig IIII>I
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

; jclass GDQuestUI_Item extends Object
; jfield GDQuestUI_Item name consumable count equipped
; jreflect GDQuestUI_Item name:16:String consumable:16:boolean count:0:int equipped:0:boolean
; jprim GDQuestUI_Item consumable count equipped
; jfref GDQuestUI_Item name:String
; jouter GDQuestUI_Item GDQuestUI
section .data
g_GDQuestUI_Item__sinit: dq 0
section .text
f_GDQuestUI_Item__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDQuestUI_Item__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDQuestUI_Item__sinit], 1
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
f_GDQuestUI_Item__initFields: ; jsig I>I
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
f_GDQuestUI_Item__init_2: ; jsig III>I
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
    push qword [rbp+32]
    call f_GDQuestUI_Item__initFields ; jsig I>I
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
    push qword [rbp+32]
    push qword [rbp-16]
    call f_GDQuestUI_Item__uset_name ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDQuestUI_Item__uset_consumable ; jsig II>I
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
f_GDQuestUI_Item__new_2: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDQuestUI_Item__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDQuestUI_Item
    push jsize_GDQuestUI_Item
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDQuestUI_Item__init_2 ; jsig III>I
    add rsp, 24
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

; jclass Panel extends Object
; jfield Panel ui type title inventory width height tasks opened interactive closed used claimed sampled banner until previousScale markerX markerY pointing
; jreflect Panel ui:18:GDQuestUI type:18:String title:18:String inventory:18:String width:18:int height:18:int tasks:18:LinkedHashMap opened:2:boolean interactive:2:boolean closed:2:long used:2:long claimed:2:long sampled:2:long banner:2:String until:2:long previousScale:2:double markerX:2:int markerY:2:int pointing:2:boolean
; jprim Panel width height opened interactive closed used claimed sampled until previousScale markerX markerY pointing
; jfref Panel ui:GDQuestUI type:String title:String inventory:String tasks:LinkedHashMap banner:String
; jouter Panel GDQuestUI
section .data
g_Panel__sinit: dq 0
g_Panel__sv_EMPTY: dq 0
section .text
f_Panel__sget_EMPTY: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_Panel__clinit ; jsig >I
    push qword [g_Panel__sv_EMPTY]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_Panel__sset_EMPTY: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_Panel__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_Panel__sv_EMPTY]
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
; jstr d41d8cd98f00b204e980 0
f_Panel__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_Panel__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_Panel__sinit], 1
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
    lea rax, [g_Panel__sv_EMPTY]
    push rax
    call f_GDQuestUI__new_0 ; jsig >I
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    push 0
    push 0
    call f_Panel__new_6 ; jsig IIIIII>I
    add rsp, 48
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
f_Panel__initFields: ; jsig I>I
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
    call f_LinkedHashMap__new_0 ; jsig >I
    push rax
    call f_Panel__uset_tasks ; jsig II>I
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
    push 1
    call f_Panel__uset_interactive ; jsig II>I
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
    call f_Panel__uset_closed ; jsig II>I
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
    call f_Panel__uset_used ; jsig II>I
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
    call f_Panel__uset_claimed ; jsig II>I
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
    call f_Panel__uset_sampled ; jsig II>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_Panel__uset_banner ; jsig II>I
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
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Panel__uset_previousScale ; jsig II>I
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
f_Panel__init_6: ; jsig IIIIIII>I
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
    push qword [rbp+64]
    call f_Panel__initFields ; jsig I>I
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
    push qword [rbp+64]
    push qword [rbp-16]
    call f_Panel__uset_ui ; jsig II>I
    add rsp, 16
    push qword [rbp+64]
    push qword [rbp-24]
    call f_Panel__uset_type ; jsig II>I
    add rsp, 16
    push qword [rbp+64]
    push qword [rbp-32]
    call f_Panel__uset_title ; jsig II>I
    add rsp, 16
    push qword [rbp+64]
    push qword [rbp-40]
    call f_Panel__uset_inventory ; jsig II>I
    add rsp, 16
    push qword [rbp+64]
    push qword [rbp-48]
    call f_Panel__uset_width ; jsig II>I
    add rsp, 16
    push qword [rbp+64]
    push qword [rbp-56]
    call f_Panel__uset_height ; jsig II>I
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
f_Panel__new_6: ; jsig IIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_Panel__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_Panel
    push jsize_Panel
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+56]
    push qword [rbp+48]
    push qword [rbp+40]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_Panel__init_6 ; jsig IIIIIII>I
    add rsp, 56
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
; jstr 4225e257488d1c9ec2d4 11 80 97 117 115 101 68 105 97 108 111 103
f_Panel__m_show_2__pOZ__xGDInstructionState_boolean: ; jsig III>I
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
    call f_Panel__uget_opened ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-24]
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
.L1:
    push qword [rbp-8]
    lea rax, [jlso_4225e257488d1c9ec2d4]
    shr rax, 3
    push rax
    push qword [rbp+32]
    call f_Panel__uget_type ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    cmp qword [rbp-24], 0
    jz .L3
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jgetf_timeScale__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_Panel__uset_previousScale ; jsig II>I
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
.L3:
    push qword [rbp-16]
    cmp qword [rbp-24], 0
    jz .L5
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L6
.L5:
    push qword [rbp+32]
    call f_Panel__uget_previousScale ; jsig I>I
    add rsp, 8
.L6:
    push rax
    call f_jsetf_timeScale__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig II>I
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
    jmp .L8
.L2:
    cmp qword [g_jexc], 0
    je .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
.L8:
    push qword [rbp+32]
    push qword [rbp-24]
    call f_Panel__uset_opened ; jsig II>I
    add rsp, 16
    cmp qword [rbp-24], 0
    jnz .L10
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_frameIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Panel__uset_closed ; jsig II>I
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
.L10:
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
; jstr 0dfbd70cabbc29508306 6 69 115 99 97 112 101
; jstr 4225e257488d1c9ec2d4 11 80 97 117 115 101 68 105 97 108 111 103
; jstr 2e678ebd52a06314ae65 12 73 110 118 101 110 116 111 114 121 66 97 114
; jstr f39916ae354a253b873f 14 77 105 115 115 105 111 110 115 68 105 97 108 111 103
; jstr 4561ff8555993cacc554 13 67 108 97 105 109 101 100 65 109 111 117 110 116
; jstr 997ebb4ec367eee50edb 3 78 117 109
f_Panel__m_input_2__pOO__xGDInstruction_GDGameLayer: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 144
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
    call f_jgetf_state__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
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
    push qword [rbp-32]
    call f_jm_frameIndex_0 ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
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
    mov rax, [rbp-40]
    push rax
    push qword [rbp+32]
    call f_Panel__uget_sampled ; jsig I>I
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
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp+32]
    push qword [rbp-40]
    call f_Panel__uset_sampled ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push qword [rbp+32]
    call f_Panel__uget_opened ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-32]
    lea rax, [jlso_0dfbd70cabbc29508306]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    lea rax, [jlso_4225e257488d1c9ec2d4]
    shr rax, 3
    push rax
    push qword [rbp+32]
    call f_Panel__uget_type ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L5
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
    push qword [rbp+32]
    push qword [rbp-32]
    push 0
    call f_jm_show_2__hOZ__xGDInstructionState_boolean__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iPanel ; jsig III>I
    add rsp, 24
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
    jmp .L8
.L4:
    cmp qword [g_jexc], 0
    je .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
.L8:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_Panel__uget_opened ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L11
    lea rax, [jlso_2e678ebd52a06314ae65]
    shr rax, 3
    push rax
    push qword [rbp+32]
    call f_Panel__uget_type ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L11
    mov eax, 1
    jmp .L12
.L11:
    xor eax, eax
.L12:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L13
.L10:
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
    lea rax, [jlso_f39916ae354a253b873f]
    shr rax, 3
    push rax
    push qword [rbp+32]
    call f_Panel__uget_type ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L15
    xor eax, eax
    mov [rbp-48], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp+32]
    call f_Panel__uget_tasks ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_values_0 ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-64]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
.L18:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-72]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L20
    jmp .L19
.L20:
    push qword [rbp-72]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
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
    push qword [rbp-88]
    call f_jgetf_claimed__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iTask ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L23
    push qword [rbp-88]
    call f_jgetf_progress__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iTask ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    call f_jgetf_target__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iTask ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L23
    push qword [rbp-32]
    push qword [rbp-24]
    push 6
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp+32]
    call f_Panel__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-104]
    mov rcx, [rcx*8+8]
    mov [rcx*8+0], rax
    push qword [rbp+32]
    call f_Panel__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-104]
    mov rcx, [rcx*8+8]
    mov [rcx*8+8], rax
    mov rax, 12
    mov rcx, [rbp-104]
    mov rcx, [rcx*8+8]
    mov [rcx*8+16], rax
    mov rax, [rbp-48]
    imul rax, rax, 44
    movsxd rax, eax
    mov rcx, rax
    mov rax, 54
    add rax, rcx
    movsxd rax, eax
    mov rcx, [rbp-104]
    mov rcx, [rcx*8+8]
    mov [rcx*8+24], rax
    push qword [rbp+32]
    call f_Panel__uget_width ; jsig I>I
    add rsp, 8
    sub rax, 24
    movsxd rax, eax
    mov rcx, [rbp-104]
    mov rcx, [rcx*8+8]
    mov [rcx*8+32], rax
    mov rax, 40
    mov rcx, [rbp-104]
    mov rcx, [rcx*8+8]
    mov [rcx*8+40], rax
    mov rax, [rbp-104]
    push rax
    call f_jm_titleHit_2__hOA__xGDGameLayer_intA ; jsig III>I
    add rsp, 24
    test rax, rax
    jne .L23
    mov eax, 1
    jmp .L24
.L23:
    xor eax, eax
.L24:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L22
    push qword [rbp+32]
    push qword [rbp-40]
    call f_Panel__uset_claimed ; jsig II>I
    add rsp, 16
    push qword [rbp-88]
    push 1
    call f_jsetf_claimed__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iTask ; jsig II>I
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
    push qword [rbp-16]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_4561ff8555993cacc554]
    shr rax, 3
    push rax
    push qword [rbp-88]
    call f_jgetf_reward__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iTask ; jsig I>I
    add rsp, 8
    push rax
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_set_3__hOSO ; jsig IIII>I
    add rsp, 32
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
    jmp .L27
.L22:
    cmp qword [g_jexc], 0
    je .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L28:
.L27:
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    mov [rbp-48], rax
    jmp .L18
.L19:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L29:
    jmp .L30
.L15:
    cmp qword [g_jexc], 0
    je .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L32
.L31:
    push qword [rbp-8]
    lea rax, [jlso_4225e257488d1c9ec2d4]
    shr rax, 3
    push rax
    push qword [rbp+32]
    call f_Panel__uget_type ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L33
    push qword [rbp-8]
    push qword [rbp-32]
    push qword [rbp-24]
    push 6
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp+32]
    call f_Panel__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-48]
    mov rcx, [rcx*8+8]
    mov [rcx*8+0], rax
    push qword [rbp+32]
    call f_Panel__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-48]
    mov rcx, [rcx*8+8]
    mov [rcx*8+8], rax
    xor eax, eax
    mov rcx, [rbp-48]
    mov rcx, [rcx*8+8]
    mov [rcx*8+16], rax
    mov rax, 50
    mov rcx, [rbp-48]
    mov rcx, [rcx*8+8]
    mov [rcx*8+24], rax
    push qword [rbp+32]
    call f_Panel__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-48]
    mov rcx, [rcx*8+8]
    mov [rcx*8+32], rax
    push qword [rbp+32]
    call f_Panel__uget_height ; jsig I>I
    add rsp, 8
    sub rax, 50
    movsxd rax, eax
    mov rcx, [rbp-48]
    mov rcx, [rcx*8+8]
    mov [rcx*8+40], rax
    mov rax, [rbp-48]
    push rax
    call f_jm_titleHit_2__hOA__xGDGameLayer_intA ; jsig III>I
    add rsp, 24
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
    push qword [rbp+32]
    push qword [rbp-32]
    push 0
    call f_jm_show_2__hOZ__xGDInstructionState_boolean__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iPanel ; jsig III>I
    add rsp, 24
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
    jmp .L36
.L34:
    cmp qword [g_jexc], 0
    je .L37
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L37:
.L36:
    jmp .L38
.L33:
    cmp qword [g_jexc], 0
    je .L39
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L40
.L39:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_Panel__uget_interactive ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L41
    xor eax, eax
    mov [rbp-48], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp+32]
    call f_Panel__uget_ui ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_items__of_org_dallbinary_dgame_dcanvas_dGDQuestUI ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_keySet_0 ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-64]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    mov [rbp-80], rax
.L44:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-72]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L46
    jmp .L45
.L46:
    push qword [rbp-72]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    push qword [rbp+32]
    call f_Panel__uget_ui ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_items__of_org_dallbinary_dgame_dcanvas_dGDQuestUI ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-104]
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
    push qword [rbp-8]
    push qword [rbp-104]
    call f_jgetf_count__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iItem ; jsig I>I
    add rsp, 8
    cmp rax, 1
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L49
    jmp .L44
    jmp .L50
.L49:
    cmp qword [g_jexc], 0
    je .L51
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L51:
.L50:
    lea rax, [jlso_2e678ebd52a06314ae65]
    shr rax, 3
    push rax
    push qword [rbp+32]
    call f_Panel__uget_type ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L52
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L52:
    cmp qword [rbp-112], 0
    jz .L53
    mov rax, [rbp-48]
    imul rax, rax, 84
    movsxd rax, eax
    jmp .L54
.L53:
    mov rax, 12
.L54:
    mov [rbp-120], rax
    cmp qword [rbp-112], 0
    jz .L55
    mov rax, 8
    jmp .L56
.L55:
    mov rax, [rbp-48]
    imul rax, rax, 44
    movsxd rax, eax
    mov rcx, rax
    mov rax, 54
    add rax, rcx
    movsxd rax, eax
.L56:
    mov [rbp-128], rax
    cmp qword [rbp-112], 0
    jz .L57
    mov rax, 80
    jmp .L58
.L57:
    push qword [rbp+32]
    call f_Panel__uget_width ; jsig I>I
    add rsp, 8
    sub rax, 24
    movsxd rax, eax
.L58:
    mov [rbp-136], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-104]
    call f_jgetf_consumable__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iItem ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L60
    push qword [rbp-32]
    lea rax, [jlso_997ebb4ec367eee50edb]
    shr rax, 3
    push rax
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L62
    push qword [rbp-32]
    push qword [rbp-24]
    push 6
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp+32]
    call f_Panel__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-144]
    mov rcx, [rcx*8+8]
    mov [rcx*8+0], rax
    push qword [rbp+32]
    call f_Panel__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-144]
    mov rcx, [rcx*8+8]
    mov [rcx*8+8], rax
    mov rax, [rbp-120]
    mov rcx, [rbp-144]
    mov rcx, [rcx*8+8]
    mov [rcx*8+16], rax
    mov rax, [rbp-128]
    mov rcx, [rbp-144]
    mov rcx, [rcx*8+8]
    mov [rcx*8+24], rax
    mov rax, [rbp-136]
    mov rcx, [rbp-144]
    mov rcx, [rcx*8+8]
    mov [rcx*8+32], rax
    cmp qword [rbp-112], 0
    jz .L63
    mov rax, 88
    jmp .L64
.L63:
    mov rax, 40
.L64:
    mov rcx, [rbp-144]
    mov rcx, [rcx*8+8]
    mov [rcx*8+40], rax
    mov rax, [rbp-144]
    push rax
    call f_jm_titleHit_2__hOA__xGDGameLayer_intA ; jsig III>I
    add rsp, 24
    test rax, rax
    jne .L60
.L62:
    mov eax, 1
    jmp .L61
.L60:
    xor eax, eax
.L61:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L59
    push qword [rbp+32]
    call f_Panel__uget_ui ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp+32]
    call f_Panel__uget_inventory ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    push qword [rbp-104]
    call f_jgetf_count__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iItem ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_quantity_4__hOSSI__xGDInstruction_String_String_int__of_org_dallbinary_dgame_dcanvas_dGDQuestUI ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L65
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L65:
    push qword [rbp+32]
    push qword [rbp-40]
    call f_Panel__uset_used ; jsig II>I
    add rsp, 16
    jmp .L45
    jmp .L66
.L59:
    cmp qword [g_jexc], 0
    je .L67
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L67:
.L66:
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    mov [rbp-48], rax
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L44
.L45:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L68
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L68:
.L41:
.L40:
.L38:
.L32:
.L30:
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
; jstr 38008d5558b3ecc496f8 6 73 115 79 112 101 110
; jstr 3d8ccd9e565c08ae4480 9 87 97 115 67 108 111 115 101 100
; jstr d1098e34b5b72fe511d0 11 87 97 115 73 116 101 109 85 115 101 100
; jstr dfcb336622130893ae46 16 87 97 115 82 101 119 97 114 100 67 108 97 105 109 101 100
; jstr 22a4978774dd77e4e95c 6 84 111 103 103 108 101
; jstr 3f3e650713c6053a0c3b 4 79 112 101 110
; jstr f2ee1e61a1e0b1b23981 5 67 108 111 115 101
; jstr 8e0b7d235e074fd02b2b 14 83 101 116 73 110 116 101 114 97 99 116 105 118 101
; jstr 228ba5e0f938357f38f5 3 121 101 115
; jstr 0fba2bdd13cbd923b08c 12 83 116 97 114 116 77 105 115 115 105 111 110
; jstr b1fd2878ff416832200c 5 32 32 45 32 32
; jstr 1fa6b44187be5415ef3f 15 67 111 109 112 108 101 116 101 77 105 115 115 105 111 110
; jstr 56ce45e4b7a0394102bf 17 77 105 115 115 105 111 110 32 99 111 109 112 108 101 116 101 33
; jstr 018d1af0ff1ef4bcf688 10 65 100 100 77 105 115 115 105 111 110
; jstr b43c1858d5e14452d7d0 12 65 100 100 79 98 106 101 99 116 105 118 101
; jstr dc8aa19f9ef971d24c93 20 65 100 100 79 98 106 101 99 116 105 118 101 80 114 111 103 114 101 115 115
; jstr 83b1ded4932379c68ffb 17 67 111 109 112 108 101 116 101 79 98 106 101 99 116 105 118 101
; jstr 82cec5ed5dedc6dcb8a5 18 83 101 116 77 105 115 115 105 111 110 80 114 111 103 114 101 115 115
; jstr 3ce07df0599c7de4b973 18 65 100 100 77 105 115 115 105 111 110 80 114 111 103 114 101 115 115
; jstr 8a55a90843f59bfa231f 13 80 111 105 110 116 84 111 79 98 106 101 99 116
; jstr 7455cd4518236029b88d 11 67 108 101 97 114 84 97 114 103 101 116
f_Panel__m_process_3__pOOS__xGDInstruction_GDGameLayer_String: ; jsig IIII>I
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
    push qword [rbp-16]
    call f_jgetf_state__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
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
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_input_2__hOO__xGDInstruction_GDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iPanel ; jsig III>I
    add rsp, 24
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
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
.L3:
    push qword [rbp-32]
    call f_jr_unnull ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    push qword [rbp-56]
    lea rax, [jlso_38008d5558b3ecc496f8]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push qword [rbp+40]
    call f_Panel__uget_opened ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L7
.L6:
    push qword [rbp-56]
    lea rax, [jlso_3d8ccd9e565c08ae4480]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push qword [rbp+40]
    call f_Panel__uget_closed ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_frameIndex_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L9
.L8:
    push qword [rbp-56]
    lea rax, [jlso_d1098e34b5b72fe511d0]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push qword [rbp+40]
    call f_Panel__uget_used ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_frameIndex_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L11
.L10:
    push qword [rbp-56]
    lea rax, [jlso_dfcb336622130893ae46]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push qword [rbp+40]
    call f_Panel__uget_claimed ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_frameIndex_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L13
.L12:
    push qword [rbp-56]
    lea rax, [jlso_22a4978774dd77e4e95c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L14
    push qword [rbp+40]
    push qword [rbp-40]
    push qword [rbp+40]
    call f_Panel__uget_opened ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jm_show_2__hOZ__xGDInstructionState_boolean__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iPanel ; jsig III>I
    add rsp, 24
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
    jmp .L4
    jmp .L16
.L14:
    push qword [rbp-56]
    lea rax, [jlso_3f3e650713c6053a0c3b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L17
    push qword [rbp+40]
    push qword [rbp-40]
    push 1
    call f_jm_show_2__hOZ__xGDInstructionState_boolean__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iPanel ; jsig III>I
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
    jmp .L4
    jmp .L19
.L17:
    push qword [rbp-56]
    lea rax, [jlso_f2ee1e61a1e0b1b23981]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L20
    push qword [rbp+40]
    push qword [rbp-40]
    push 0
    call f_jm_show_2__hOZ__xGDInstructionState_boolean__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iPanel ; jsig III>I
    add rsp, 24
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
    jmp .L4
    jmp .L22
.L20:
    push qword [rbp-56]
    lea rax, [jlso_8e0b7d235e074fd02b2b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L23
    push qword [rbp+40]
    lea rax, [jlso_228ba5e0f938357f38f5]
    shr rax, 3
    push rax
    push qword [rbp-16]
    push 1
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equalsIgnoreCase_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_Panel__uset_interactive ; jsig II>I
    add rsp, 16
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
    jmp .L4
    jmp .L25
.L23:
    push qword [rbp-56]
    lea rax, [jlso_0fba2bdd13cbd923b08c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L26
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-16]
    push 1
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_b1fd2878ff416832200c]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-16]
    push 2
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_Panel__uset_banner ; jsig II>I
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
    push qword [rbp+40]
    call f_System__s_currentTimeMillis_0 ; jsig >I
    add rax, 4000
    push rax
    call f_Panel__uset_until ; jsig II>I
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
    jmp .L4
    jmp .L29
.L26:
    push qword [rbp-56]
    lea rax, [jlso_1fa6b44187be5415ef3f]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L30
    push qword [rbp+40]
    lea rax, [jlso_56ce45e4b7a0394102bf]
    shr rax, 3
    push rax
    call f_Panel__uset_banner ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    call f_System__s_currentTimeMillis_0 ; jsig >I
    add rax, 4000
    push rax
    call f_Panel__uset_until ; jsig II>I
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
    jmp .L4
    jmp .L32
.L30:
    push qword [rbp-56]
    lea rax, [jlso_018d1af0ff1ef4bcf688]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L34
    push qword [rbp-56]
    lea rax, [jlso_b43c1858d5e14452d7d0]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L33
.L34:
    push qword [rbp-32]
    lea rax, [jlso_018d1af0ff1ef4bcf688]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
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
    push qword [rbp+40]
    call f_Panel__uget_tasks ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-16]
    push 1
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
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
    cmp qword [rbp-64], 0
    jz .L36
    mov rax, 4
    jmp .L37
.L36:
    mov rax, 3
.L37:
    push rax
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    cmp qword [rbp-64], 0
    jz .L38
    push qword [rbp-16]
    push 5
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    jmp .L39
.L38:
    xor eax, eax
.L39:
    push rax
    call f_GDQuestUI_Task__new_3 ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_put_2__hSO__xString_GDQuestUI_Task ; jsig III>I
    add rsp, 24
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
    jmp .L4
    jmp .L41
.L33:
    push qword [rbp-56]
    lea rax, [jlso_dc8aa19f9ef971d24c93]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L43
    push qword [rbp-56]
    lea rax, [jlso_83b1ded4932379c68ffb]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L43
    push qword [rbp-56]
    lea rax, [jlso_82cec5ed5dedc6dcb8a5]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L43
    push qword [rbp-56]
    lea rax, [jlso_3ce07df0599c7de4b973]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L42
.L43:
    push qword [rbp+40]
    call f_Panel__uget_tasks ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-16]
    push 1
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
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
    cmp qword [rbp-64], 0
    jne .L45
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L45:
    push qword [rbp-8]
    push qword [rbp-32]
    lea rax, [jlso_83b1ded4932379c68ffb]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L46
    push qword [rbp-64]
    push qword [rbp-64]
    call f_jgetf_target__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iTask ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_progress__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iTask ; jsig II>I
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
    jmp .L48
.L46:
    cmp qword [g_jexc], 0
    je .L49
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L50
.L49:
    push qword [rbp-8]
    push qword [rbp-32]
    lea rax, [jlso_82cec5ed5dedc6dcb8a5]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L51
    push qword [rbp-64]
    push qword [rbp-16]
    push 2
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_progress__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iTask ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L52
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L52:
    jmp .L53
.L51:
    cmp qword [g_jexc], 0
    je .L54
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L55
.L54:
    push qword [rbp-64]
    push qword [rbp-64]
    call f_jgetf_progress__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iTask ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 2
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jsetf_progress__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iTask ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L56
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L56:
.L55:
.L53:
.L50:
.L48:
    jmp .L4
    jmp .L57
.L42:
    push qword [rbp-56]
    lea rax, [jlso_8a55a90843f59bfa231f]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L58
    call f_ArrayList__new_0 ; jsig >I
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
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
    push qword [rbp-16]
    push qword [rbp-16]
    push 2
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-64]
    call f_jm_collect_2__hSO__xString_ArrayList ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L60
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L60:
    push qword [rbp+40]
    push qword [rbp-64]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_Panel__uset_pointing ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L61
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L61:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_Panel__uget_pointing ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L62
    push qword [rbp+40]
    push qword [rbp-64]
    push 0
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_CenterX_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Panel__uset_markerX ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L63
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L63:
    push qword [rbp+40]
    push qword [rbp-64]
    push 0
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    sub rax, 16
    movsxd rax, eax
    push rax
    call f_Panel__uset_markerY ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L64
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L64:
.L62:
    jmp .L4
    jmp .L65
.L58:
    push qword [rbp-56]
    lea rax, [jlso_7455cd4518236029b88d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L66
    push qword [rbp+40]
    push 0
    call f_Panel__uset_pointing ; jsig II>I
    add rsp, 16
    jmp .L4
    jmp .L67
.L66:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L67:
.L65:
.L57:
.L41:
.L32:
.L29:
.L25:
.L22:
.L19:
.L16:
.L13:
.L11:
.L9:
.L7:
    jmp .L4
    jmp .L3
.L4:
    push qword [rbp-48]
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
; jstr 2939898c600cfe117a30 6 68 105 97 108 111 103
; jstr 11ad380221fa4c45627d 15 79 98 106 101 99 116 105 118 101 77 97 114 107 101 114
; jstr 138392f50417c2245974 1 86
; jstr 1f1a4d7c2304f3795f96 13 77 105 115 115 105 111 110 66 97 110 110 101 114
; jstr 4225e257488d1c9ec2d4 11 80 97 117 115 101 68 105 97 108 111 103
; jstr 9b73bb021594bdba0b55 6 82 101 115 117 109 101
; jstr 28c975b7f962cb0ce9ae 9 73 110 118 101 110 116 111 114 121
; jstr 2e678ebd52a06314ae65 12 73 110 118 101 110 116 111 114 121 66 97 114
; jstr 409abe90f6136e29fcf6 1 120
; jstr c0c313ad62e5a1afc68b 3 32 47 32
; jstr 7e80154847f88cf00be0 3 32 32 32
; jstr be275a7ffdb30edc8423 6 67 108 97 105 109 32
f_Panel__m_paint_3__pOII__xGraphics_int_int: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp-8]
    push qword [rbp+40]
    call f_Panel__uget_type ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_2939898c600cfe117a30]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp+40]
    call f_Panel__uget_opened ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L2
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
    jmp .L4
.L1:
    cmp qword [g_jexc], 0
    je .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
.L4:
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
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-16]
    call f_jm_getColor_0 ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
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
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    xor eax, eax
    mov [rbp-64], rax
.L8:
.L10:
    push qword [rbp-16]
    call f_Font__sget_FACE_SYSTEM ; jsig >I
    push rax
    call f_Font__sget_STYLE_BOLD ; jsig >I
    push rax
    push 16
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
    jmp .L11
.L12:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_Panel__uget_type ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_11ad380221fa4c45627d]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push qword [rbp+40]
    call f_Panel__uget_pointing ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L14
    push qword [rbp-16]
    lea rax, [jlso_138392f50417c2245974]
    shr rax, 3
    push rax
    push qword [rbp+40]
    call f_Panel__uget_markerX ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_Panel__uget_markerY ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSettingsDialog__s_center_4__hOSII__xGraphics_String_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L11
.L15:
.L14:
    mov qword [rbp-64], 3
    jmp .L9
    jmp .L16
.L13:
    cmp qword [g_jexc], 0
    je .L17
    jmp .L11
.L17:
.L16:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_Panel__uget_type ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_1f1a4d7c2304f3795f96]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L18
    push qword [rbp-8]
    call f_System__s_currentTimeMillis_0 ; jsig >I
    push rax
    push qword [rbp+40]
    call f_Panel__uget_until ; jsig I>I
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
    jz .L19
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp+40]
    call f_Panel__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push 46
    push 2506331
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L11
.L20:
    push qword [rbp-16]
    push qword [rbp+40]
    call f_Panel__uget_banner ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_Panel__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    add rax, 23
    movsxd rax, eax
    push rax
    call f_GDSettingsDialog__s_center_4__hOSII__xGraphics_String_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L11
.L21:
    jmp .L22
.L19:
    cmp qword [g_jexc], 0
    je .L23
    jmp .L11
.L23:
.L22:
    mov qword [rbp-64], 3
    jmp .L9
    jmp .L24
.L18:
    cmp qword [g_jexc], 0
    je .L25
    jmp .L11
.L25:
.L24:
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp+40]
    call f_Panel__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_Panel__uget_height ; jsig I>I
    add rsp, 8
    push rax
    push 1452096
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L26
    jmp .L11
.L26:
    push qword [rbp-16]
    push qword [rbp+40]
    call f_Panel__uget_title ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_Panel__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    add rax, 18
    movsxd rax, eax
    push rax
    call f_GDSettingsDialog__s_center_4__hOSII__xGraphics_String_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L27
    jmp .L11
.L27:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_Panel__uget_type ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_4225e257488d1c9ec2d4]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L28
    push qword [rbp-16]
    lea rax, [jlso_9b73bb021594bdba0b55]
    shr rax, 3
    push rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_Panel__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_Panel__uget_height ; jsig I>I
    add rsp, 8
    push rax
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
    jz .L29
    jmp .L11
.L29:
    jmp .L30
.L28:
    cmp qword [g_jexc], 0
    je .L31
    jmp .L11
    jmp .L32
.L31:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_Panel__uget_type ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_28c975b7f962cb0ce9ae]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L33
    xor eax, eax
    mov [rbp-72], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
    push qword [rbp+40]
    call f_Panel__uget_ui ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_items__of_org_dallbinary_dgame_dcanvas_dGDQuestUI ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_values_0 ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L34
    jmp .L11
.L34:
    push qword [rbp-88]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L35
    jmp .L11
.L35:
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
.L36:
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-96]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L38
    jmp .L37
.L38:
    push qword [rbp-96]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L39
    jmp .L11
.L39:
    push qword [rbp-8]
    push qword [rbp-112]
    call f_jgetf_count__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iItem ; jsig I>I
    add rsp, 8
    cmp rax, 1
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L40
    jmp .L36
    jmp .L41
.L40:
    cmp qword [g_jexc], 0
    je .L42
    jmp .L11
.L42:
.L41:
    push qword [rbp+40]
    call f_Panel__uget_type ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_2e678ebd52a06314ae65]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L43
    jmp .L11
.L43:
    cmp qword [rbp-120], 0
    jz .L44
    mov rax, [rbp-72]
    imul rax, rax, 84
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-24]
    add rax, rcx
    movsxd rax, eax
    add rax, 2
    movsxd rax, eax
    jmp .L45
.L44:
    mov rax, [rbp-24]
    add rax, 12
    movsxd rax, eax
.L45:
    mov [rbp-128], rax
    cmp qword [rbp-120], 0
    jz .L46
    mov rax, [rbp-32]
    add rax, 10
    movsxd rax, eax
    jmp .L47
.L46:
    mov rax, [rbp-32]
    add rax, 54
    movsxd rax, eax
    push rax
    mov rax, [rbp-72]
    imul rax, rax, 44
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
.L47:
    mov [rbp-136], rax
    cmp qword [rbp-120], 0
    jz .L48
    mov rax, 80
    jmp .L49
.L48:
    push qword [rbp+40]
    call f_Panel__uget_width ; jsig I>I
    add rsp, 8
    sub rax, 24
    movsxd rax, eax
.L49:
    mov [rbp-144], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-16]
    push qword [rbp-128]
    push qword [rbp-136]
    push qword [rbp-144]
    cmp qword [rbp-120], 0
    jz .L50
    mov rax, 86
    jmp .L51
.L50:
    mov rax, 40
.L51:
    push rax
    push qword [rbp-112]
    call f_jgetf_equipped__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iItem ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L52
    mov rax, 2322034
    jmp .L53
.L52:
    mov rax, 3428716
.L53:
    push rax
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L54
    jmp .L11
.L54:
    push qword [rbp-16]
    push qword [rbp-112]
    call f_jgetf_name__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iItem ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-128]
    push rax
    push qword [rbp-144]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    cmp qword [rbp-120], 0
    jz .L55
    mov rax, 26
    jmp .L56
.L55:
    mov rax, 20
.L56:
    mov rcx, rax
    mov rax, [rbp-136]
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_GDSettingsDialog__s_center_4__hOSII__xGraphics_String_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L57
    jmp .L11
.L57:
    cmp qword [rbp-120], 0
    jz .L58
    push qword [rbp-16]
    lea rax, [jlso_409abe90f6136e29fcf6]
    shr rax, 3
    push rax
    push qword [rbp-112]
    call f_jgetf_count__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iItem ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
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
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-136]
    add rax, 60
    movsxd rax, eax
    push rax
    call f_GDSettingsDialog__s_center_4__hOSII__xGraphics_String_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L59
    jmp .L11
.L59:
.L58:
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
    jmp .L36
.L37:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L60
    jmp .L11
.L60:
    jmp .L61
.L33:
    cmp qword [g_jexc], 0
    je .L62
    jmp .L11
    jmp .L63
.L62:
    xor eax, eax
    mov [rbp-72], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
    push qword [rbp+40]
    call f_Panel__uget_tasks ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_values_0 ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L64
    jmp .L11
.L64:
    push qword [rbp-88]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L65
    jmp .L11
.L65:
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
.L66:
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-96]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L68
    jmp .L67
.L68:
    push qword [rbp-96]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-120], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L69
    jmp .L11
.L69:
    call f_jr_lmark ; jsig >I
    mov [rbp-128], rax
    push qword [rbp-112]
    call f_jgetf_progress__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iTask ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-112]
    call f_jgetf_target__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iTask ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_c0c313ad62e5a1afc68b]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-112]
    call f_jgetf_target__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iTask ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    mov [rbp-136], rax
    push qword [rbp-136]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L70
    jmp .L11
.L70:
    push qword [rbp-112]
    call f_jgetf_progress__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iTask ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-112]
    call f_jgetf_target__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iTask ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setge al
    movzx eax, al
    mov [rbp-144], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L71
    jmp .L11
.L71:
    push qword [rbp-112]
    call f_jgetf_claimed__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iTask ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L72
    cmp qword [rbp-144], 0
    jz .L72
    push qword [rbp-112]
    call f_jgetf_reward__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iTask ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L72
    mov eax, 1
    jmp .L73
.L72:
    xor eax, eax
.L73:
    mov [rbp-152], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L74
    jmp .L11
.L74:
    push qword [rbp-16]
    push qword [rbp-112]
    call f_jgetf_title__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iTask ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_7e80154847f88cf00be0]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    cmp qword [rbp-152], 0
    jz .L75
    lea rax, [jlso_be275a7ffdb30edc8423]
    shr rax, 3
    push rax
    push qword [rbp-112]
    call f_jgetf_reward__of_org_dallbinary_dgame_dcanvas_dGDQuestUI_iTask ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    jmp .L76
.L75:
    mov rax, [rbp-136]
.L76:
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-24]
    add rax, 15
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_Panel__uget_opened ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L77
    mov rax, 44
    imul rax, [rbp-72]
    movsxd rax, eax
    mov rcx, rax
    mov rax, 74
    add rax, rcx
    movsxd rax, eax
    jmp .L78
.L77:
    mov rax, 25
    imul rax, [rbp-72]
    movsxd rax, eax
    mov rcx, rax
    mov rax, 45
    add rax, rcx
    movsxd rax, eax
.L78:
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    cmp qword [rbp-144], 0
    jz .L79
    mov rax, 9234090
    jmp .L80
.L79:
    mov rax, 15003124
.L80:
    push rax
    call f_GDSettingsDialog__s_text_5__hOSIII__xGraphics_String_int_int_int ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L81
    jmp .L11
.L81:
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
    push qword [rbp-128]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L66
.L67:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L82
    jmp .L11
.L82:
.L63:
.L61:
.L32:
.L30:
    jmp .L11
    jmp .L10
.L11:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L9
    jmp .L8
.L9:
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
    jz .L83
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L83:
    push qword [rbp-16]
    push qword [rbp-48]
    call f_jm_setColor_1__hI__xint ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L84
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L84:
    push qword [rbp-72]
    call f_jr_excSet ; jsig I>I
    add rsp, 8
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L85
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L85:
    cmp qword [rbp-64], 3
    jne .L86
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L86:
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

