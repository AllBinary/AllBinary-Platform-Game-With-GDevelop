; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDExtensionExpression extends GDNode
; jfield GDExtensionExpression game registry names result
; jreflect GDExtensionExpression game:18:GDGlobals registry:18:Any names:18:String[] result:2:Any
; jfref GDExtensionExpression game:GDGlobals registry:Any names:String[] result:Any
section .data
g_GDExtensionExpression__sinit: dq 0
section .text
f_GDExtensionExpression__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDExtensionExpression__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDExtensionExpression__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    call f_GDNode__clinit ; jsig >I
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
f_GDExtensionExpression__initFields: ; jsig I>I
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
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDExtensionExpression__uset_result ; jsig II>I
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
f_GDExtensionExpression__init_4: ; jsig IIIII>I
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
    push qword [rbp-16]
    call f_GDNode__init_1 ; jsig II>I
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
    push qword [rbp+48]
    call f_GDExtensionExpression__initFields ; jsig I>I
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
    push qword [rbp-24]
    call f_GDExtensionExpression__uset_game ; jsig II>I
    add rsp, 16
    push qword [rbp+48]
    push qword [rbp-40]
    call f_GDExtensionExpression__uset_names ; jsig II>I
    add rsp, 16
    push qword [rbp+48]
    push qword [rbp-32]
    call f_GDExtensionExpression__uset_registry ; jsig II>I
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
f_GDExtensionExpression__new_4: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDExtensionExpression__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDExtensionExpression
    push jsize_GDExtensionExpression
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+40]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDExtensionExpression__init_4 ; jsig IIIII>I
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
f_GDExtensionExpression__m_processExtensionParams_4__pAAAA__xAnyA_intA_longA_floatA: ; jsig IIIII>I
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
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    call f_GDSceneGlobals__s_current_0 ; jsig >I
    push rax
    push qword [rbp+48]
    call f_GDExtensionExpression__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDExtensionExpression__uget_registry ; jsig I>I
    add rsp, 8
    push rax
    call f_GDExtensionExpression_Frame__new_3 ; jsig III>I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-8]
    cmp qword [rbp-16], 0
    je .L3
    push qword [rbp-16]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L3
    push qword [rbp-16]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_HashMap
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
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
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-16]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_HashMap ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_entrySet_0 ; jsig I>I
    add rsp, 8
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
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
.L7:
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
    jnz .L9
    jmp .L8
.L9:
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
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp-8]
    push qword [rbp-88]
    call f_jm_getValue_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDGameLayer
    call f_jisa ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    push qword [rbp-48]
    push qword [rbp-88]
    call f_jm_getKey_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    call f_jm_getValue_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_bind_2__hSU ; jsig III>I
    add rsp, 24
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
    jmp .L7
.L8:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
    jmp .L16
.L2:
    cmp qword [g_jexc], 0
    je .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
.L16:
    mov rax, 1
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L18:
    cmp qword [rbp-64], 0
    jnz .L20
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L20:
    mov qword [rbp-64], 0
    push qword [rbp-8]
    mov rax, [rbp-56]
    push rax
    push qword [rbp+48]
    call f_GDExtensionExpression__uget_names ; jsig I>I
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
    jnz .L21
    jmp .L19
.L21:
    push qword [rbp-8]
    cmp qword [rbp-16], 0
    je .L23
    mov rax, [rbp-56]
    push rax
    push qword [rbp-16]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L23
    push qword [rbp-16]
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    test rax, rax
    je .L23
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
    push qword [rbp-48]
    push qword [rbp+48]
    call f_GDExtensionExpression__uget_names ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_bind_2__hSO ; jsig III>I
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
    jmp .L26
.L22:
    cmp qword [g_jexc], 0
    je .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L28
.L27:
    push qword [rbp-8]
    cmp qword [rbp-24], 0
    je .L30
    mov rax, [rbp-56]
    push rax
    push qword [rbp-24]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L30
    mov eax, 1
    jmp .L31
.L30:
    xor eax, eax
.L31:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L29
    push qword [rbp-48]
    push qword [rbp+48]
    call f_GDExtensionExpression__uget_names ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_bind_2__hSO ; jsig III>I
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
    jmp .L33
.L29:
    cmp qword [g_jexc], 0
    je .L34
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L34:
.L33:
.L28:
.L26:
    jmp .L18
.L19:
    cmp qword [g_jexc], 0
    je .L35
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L35:
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
.L36:
    push qword [rbp-8]
    cmp qword [rbp-16], 0
    je .L39
    push qword [rbp-16]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L39
    push qword [rbp-16]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_JArray
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L39
    mov eax, 1
    jmp .L40
.L39:
    xor eax, eax
.L40:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L38
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    push qword [rbp-16]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_JArray ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L41
    jmp .L37
.L41:
    xor eax, eax
    mov [rbp-80], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-88], rax
.L42:
    push qword [rbp-88]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    mov rax, [rbp-80]
    push rax
    push qword [rbp-72]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L44
    jmp .L43
.L44:
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L45
    jmp .L37
.L45:
    inc qword [rbp-80]
    push qword [rbp-48]
    push qword [rbp-96]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-96]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-96]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_defaultValue_3__hSSS__xString_String_String ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L46
    jmp .L37
.L46:
    jmp .L42
.L43:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L47
    jmp .L37
.L47:
    jmp .L48
.L38:
    cmp qword [g_jexc], 0
    je .L49
    jmp .L37
.L49:
.L48:
    push qword [rbp+48]
    push qword [rbp-48]
    call f_jm_evaluate_1__hO__xGDExtensionExpression_Frame ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L50
    jmp .L37
.L50:
    push qword [rbp+48]
    push qword [rbp-48]
    call f_jgetf_hasReturn__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L51
    push qword [rbp-48]
    call f_jgetf_returned__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig I>I
    add rsp, 8
    jmp .L52
.L51:
    push qword [rbp-48]
    call f_jgetf_result__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig I>I
    add rsp, 8
    push rax
    call f_Double__s_valueOf_1__hD ; jsig I>I
    add rsp, 8
.L52:
    push rax
    call f_GDExtensionExpression__uset_result ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L53
    jmp .L37
.L53:
    mov rax, 1
    mov [rbp-64], rax
    cmp qword [g_jexc], 0
    je .L54
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    jmp .L37
.L54:
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L37
    jmp .L36
.L37:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L55
    push jcid_Exception
    call f_jr_catch ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L55
    call f_jr_excTake ; jsig >I
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-64]
    call f_IllegalStateException__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I>I
    add rsp, 8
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
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L55:
    cmp qword [g_jexc], 0
    je .L57
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L57:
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
f_GDExtensionExpression__m_applyTo_3__pOOA__xGDInstruction_GDGameLayer_StringAA: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp+40]
    call f_GDExtensionExpression__uget_names ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-48]
    push 0
    push qword [rbp-40]
    call f_jr_aset ; jsig III>I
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
    push qword [rbp-48]
    push 1
    push qword [rbp-24]
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    push qword [rbp-48]
    push 2
    push qword [rbp-16]
    push 1
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    mov [rbp-56], rax
    mov rax, 3
    mov [rbp-64], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L5:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-80], 0
    jnz .L7
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    mov [rbp-64], rax
.L7:
    mov qword [rbp-80], 0
    push qword [rbp-8]
    mov rax, [rbp-64]
    push rax
    push qword [rbp-48]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-88], rax
    push qword [rbp-16]
    mov rax, [rbp-64]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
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
    push qword [rbp+40]
    push qword [rbp-64]
    call f_jm_numericParameter_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp-48]
    push qword [rbp-64]
    push qword [rbp-16]
    mov rax, [rbp-64]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_Double__s_valueOf_1__hD ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    jmp .L12
.L10:
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L14
.L13:
    push qword [rbp-48]
    push qword [rbp-64]
    push qword [rbp-96]
    call f_jr_aset ; jsig III>I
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
.L14:
.L12:
    push qword [rbp-88]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L5
.L6:
    push qword [rbp-56]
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
    push qword [rbp+40]
    push qword [rbp-48]
    push qword [rbp-48]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_processExtensionParams_4__hAAAA__xAnyA_intA_longA_floatA ; jsig IIIII>I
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
; jstr de16f7826504111eef92 31 111 98 106 101 99 116 76 105 115 116 79 114 69 109 112 116 121 73 102 74 117 115 116 68 101 99 108 97 114 101 100
; jstr 6eb5f8976b54c782fb82 10 111 98 106 101 99 116 76 105 115 116
; jstr 98436d4d16620616303b 10 101 120 112 114 101 115 115 105 111 110
; jstr 4983bcc9659f99112f61 5 86 97 108 117 101
; jstr f83ba479f0a70ee12b70 1 61
f_GDExtensionExpression__m_processBehavior_6__pOAAIAA__xGDSceneGlobals_StringA_StringA_int_GDGameLayerA_GDExtensionObjectList: ; jsig IIIIIII>I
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
    push qword [rbp-16]
    push qword [rbp+64]
    call f_GDExtensionExpression__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDExtensionExpression__uget_registry ; jsig I>I
    add rsp, 8
    push rax
    call f_GDExtensionExpression_Frame__new_3 ; jsig III>I
    add rsp, 24
    mov [rbp-64], rax
    push qword [rbp-64]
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
    call f_ArrayList__new_0 ; jsig >I
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jsetf_context__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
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
    push qword [rbp-64]
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-72]
    call f_jm_collect_2__hSO__xString_ArrayList ; jsig III>I
    add rsp, 24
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
    mov [rbp-80], rax
    xor eax, eax
    mov [rbp-88], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L5:
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-104], 0
    jnz .L7
    mov rax, [rbp-88]
    add rax, 1
    movsxd rax, eax
    mov [rbp-88], rax
.L7:
    mov qword [rbp-104], 0
    push qword [rbp-8]
    mov rax, [rbp-88]
    push rax
    push qword [rbp-72]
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
    jnz .L8
    jmp .L6
.L8:
    call f_jr_lmark ; jsig >I
    mov [rbp-112], rax
    push qword [rbp-72]
    push qword [rbp-88]
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    cmp qword [rbp-40], 0
    jl .L10
    mov rax, [rbp-88]
    cmp rax, [rbp-40]
    je .L10
    jmp .L5
.L10:
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L12
    push qword [rbp-48]
    push qword [rbp-120]
    call f_GDExtensionExpression__s_contains_2__hAO__xGDGameLayerA_GDGameLayer ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L12
    push qword [rbp-48]
    push qword [rbp-72]
    call f_GDExtensionExpression__s_hasSelection_2__hAO__xGDGameLayerA_ArrayList ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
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
    jmp .L5
    jmp .L14
.L11:
    cmp qword [g_jexc], 0
    je .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
.L14:
    push qword [rbp+64]
    call f_GDExtensionExpression__uget_names ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-136], rax
    push qword [rbp-136]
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
    push qword [rbp-136]
    push 1
    push qword [rbp-120]
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    mov rax, 1
    mov [rbp-144], rax
    mov rax, 1
    mov [rbp-152], rax
.L18:
    cmp qword [rbp-152], 0
    jnz .L20
    mov rax, [rbp-144]
    add rax, 1
    movsxd rax, eax
    mov [rbp-144], rax
.L20:
    mov qword [rbp-152], 0
    push qword [rbp-8]
    mov rax, [rbp-144]
    push rax
    push qword [rbp-32]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L22
    mov rax, [rbp-144]
    push rax
    push qword [rbp-24]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L22
    mov eax, 1
    jmp .L23
.L22:
    xor eax, eax
.L23:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L21
    jmp .L19
.L21:
    push qword [rbp-8]
    lea rax, [jlso_de16f7826504111eef92]
    shr rax, 3
    push rax
    push qword [rbp-32]
    push qword [rbp-144]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L27
    lea rax, [jlso_6eb5f8976b54c782fb82]
    shr rax, 3
    push rax
    push qword [rbp-32]
    push qword [rbp-144]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L25
.L27:
    push qword [rbp-56]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L25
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
    push qword [rbp-136]
    mov rax, [rbp-144]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-56]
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
    jmp .L31
.L30:
    push qword [rbp-8]
    lea rax, [jlso_98436d4d16620616303b]
    shr rax, 3
    push rax
    push qword [rbp-32]
    push qword [rbp-144]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L32
    push qword [rbp-136]
    mov rax, [rbp-144]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-64]
    push qword [rbp-24]
    push qword [rbp-144]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Double__s_valueOf_1__hD ; jsig I>I
    add rsp, 8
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
.L32:
    cmp qword [g_jexc], 0
    je .L35
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L36
.L35:
    push qword [rbp-136]
    mov rax, [rbp-144]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-64]
    push qword [rbp-24]
    push qword [rbp-144]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
.L36:
.L34:
.L31:
.L29:
    jmp .L18
.L19:
    cmp qword [g_jexc], 0
    je .L38
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L38:
    push qword [rbp-8]
    push qword [rbp-136]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    add rax, 2
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L40
    lea rax, [jlso_4983bcc9659f99112f61]
    shr rax, 3
    push rax
    push qword [rbp+64]
    call f_GDExtensionExpression__uget_names ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDExtensionExpression__uget_names ; jsig I>I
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
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L40
    push qword [rbp-24]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jle .L40
    mov eax, 1
    jmp .L41
.L40:
    xor eax, eax
.L41:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L39
    lea rax, [jlso_f83ba479f0a70ee12b70]
    shr rax, 3
    push rax
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L42
    push qword [rbp-32]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    jmp .L43
.L42:
    push qword [rbp-32]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
.L43:
    mov [rbp-144], rax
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
    mov rax, [rbp-144]
    push rax
    push qword [rbp-24]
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
    jz .L45
    push qword [rbp-136]
    push qword [rbp-136]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-64]
    push qword [rbp-24]
    push qword [rbp-144]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    jmp .L49
.L39:
    cmp qword [g_jexc], 0
    je .L50
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L50:
.L49:
    push qword [rbp+64]
    push qword [rbp-136]
    push qword [rbp-136]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-136]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-136]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_processExtensionParams_4__hAAAA__xAnyA_intA_longA_floatA ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L51
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L51:
    push qword [rbp-112]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L5
.L6:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L52
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L52:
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
f_GDExtensionExpression__s_contains_2__pAO: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 72
    call f_GDExtensionExpression__clinit ; jsig >I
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
    push qword [rbp-24]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
    mov rax, [rbp-16]
    mov [rbp-48], rax
    push qword [rbp-48]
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
    mov [rbp-56], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
.L2:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    mov rax, [rbp-56]
    push rax
    push qword [rbp-48]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L4
    jmp .L3
.L4:
    push qword [rbp-48]
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-72]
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
    inc qword [rbp-56]
    mov rax, [rbp-72]
    cmp rax, [rbp-24]
    jne .L6
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    jmp .L2
.L3:
    push qword [rbp-40]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L7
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
f_GDExtensionExpression__s_hasSelection_2__pAO: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 64
    call f_GDExtensionExpression__clinit ; jsig >I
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
    mov rax, [rbp-16]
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
    push qword [rbp-24]
    push qword [rbp-64]
    call f_jm_contains_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L7
.L6:
    cmp qword [g_jexc], 0
    je .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
.L7:
    jmp .L2
.L3:
    push qword [rbp-32]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L9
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
; jstr 01ae7d0ee83f7d0975e8 11 95 95 98 101 104 97 118 105 111 114 46
; jstr 76a65954cf0551fa0e32 14 46 95 95 105 110 105 116 105 97 108 105 122 101 100
f_GDExtensionExpression__m_initializeBehavior_3__pOSA__xBasicArrayList_String_StringAA: ; jsig IIII>I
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
    call f_GDSceneGlobals__s_current_0 ; jsig >I
    push rax
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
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
    lea rax, [jlso_01ae7d0ee83f7d0975e8]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_76a65954cf0551fa0e32]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    xor eax, eax
    mov [rbp-64], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L2:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-80], 0
    jnz .L4
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    mov [rbp-64], rax
.L4:
    mov qword [rbp-80], 0
    push qword [rbp-8]
    mov rax, [rbp-64]
    push rax
    push qword [rbp-16]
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
    jnz .L5
    jmp .L3
.L5:
    call f_jr_lmark ; jsig >I
    mov [rbp-88], rax
    push qword [rbp-16]
    push qword [rbp-64]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp-40]
    push qword [rbp-96]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_has_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    jmp .L2
    jmp .L8
.L7:
    cmp qword [g_jexc], 0
    je .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
.L8:
    push 3
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-112]
    push 0
    mov rax, [rbp-32]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-112]
    push 1
    mov rax, [rbp-96]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-112]
    push 2
    mov rax, [rbp-24]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-112]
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
    push qword [rbp+40]
    push qword [rbp-112]
    push 3
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    push 3
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    push 3
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_processExtensionParams_4__hAAAA__xAnyA_intA_longA_floatA ; jsig IIIII>I
    add rsp, 40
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
    push qword [rbp-96]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    push 1
    call f_Boolean__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_set_3__hOSO ; jsig IIII>I
    add rsp, 32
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
    push qword [rbp-88]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L2
.L3:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L13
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
f_GDExtensionExpression__m_stepBehavior_3__pOSA__xBasicArrayList_String_StringAA: ; jsig IIII>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
    xor eax, eax
    mov [rbp-48], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L1:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-64], 0
    jnz .L3
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    mov [rbp-48], rax
.L3:
    mov qword [rbp-64], 0
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp-16]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    push qword [rbp-16]
    push qword [rbp-48]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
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
    call f_GDSceneGlobals__s_current_0 ; jsig >I
    push rax
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    push qword [rbp-24]
    call f_jm_enabled_2__hOS__xGDGameLayer_String ; jsig III>I
    add rsp, 24
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    jmp .L1
    jmp .L7
.L6:
    cmp qword [g_jexc], 0
    je .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
.L7:
    push 3
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-96]
    push 0
    mov rax, [rbp-32]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-96]
    push 1
    mov rax, [rbp-80]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-96]
    push 2
    mov rax, [rbp-24]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-96]
    mov [rbp-96], rax
    push qword [rbp-96]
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
    push qword [rbp+40]
    push qword [rbp-96]
    push 3
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    push 3
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    push 3
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_processExtensionParams_4__hAAAA__xAnyA_intA_longA_floatA ; jsig IIIII>I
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
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L1
.L2:
    push qword [rbp-40]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L11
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
; jstr d41d8cd98f00b204e980 0
f_GDExtensionExpression__m_operatorGetter_0: ; jsig I>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDExtensionExpression__m_numericParameter_1__pI: ; jsig II>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 4f020b1337ad658a4708 23 77 105 115 115 105 110 103 32 101 120 112 114 101 115 115 105 111 110 32 98 111 100 121
f_GDExtensionExpression__m_evaluate_1__pO__xGDExtensionExpression_Frame: ; jsig II>I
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
    lea rax, [jlso_4f020b1337ad658a4708]
    shr rax, 3
    push rax
    call f_UnsupportedOperationException__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I>I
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
f_GDExtensionExpression__m_getReturnValue_0: ; jsig I>I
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
    call f_GDExtensionExpression__uget_result ; jsig I>I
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

; jclass GDExtensionExpression_Frame extends GDInstructionOperands
; jfield GDExtensionExpression_Frame groups factories iterationCount result returned hasReturn receiverDeleted registry extension behaviorType opacity outlineOpacity outlineWidth fillColor outlineColor
; jreflect GDExtensionExpression_Frame groups:18:HashMap factories:18:HashMap iterationCount:2:int result:2:double returned:2:Any hasReturn:2:boolean receiverDeleted:2:boolean registry:18:Any extension:1:String behaviorType:1:String opacity:2:int outlineOpacity:2:int outlineWidth:2:int fillColor:2:String outlineColor:2:String
; jprim GDExtensionExpression_Frame iterationCount result hasReturn receiverDeleted opacity outlineOpacity outlineWidth
; jfref GDExtensionExpression_Frame groups:HashMap factories:HashMap returned:Any registry:Any extension:String behaviorType:String fillColor:String outlineColor:String
; jouter GDExtensionExpression_Frame GDExtensionExpression
section .data
g_GDExtensionExpression_Frame__sinit: dq 0
section .text
f_GDExtensionExpression_Frame__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDExtensionExpression_Frame__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDExtensionExpression_Frame__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    call f_GDInstructionOperands__clinit ; jsig >I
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
; jstr d41d8cd98f00b204e980 0
; jstr d55c049a98d64724743e 11 50 53 53 59 50 53 53 59 50 53 53
; jstr cc3579290c3c732db5e5 5 48 59 48 59 48
f_GDExtensionExpression_Frame__initFields: ; jsig I>I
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
    call f_HashMap__new_0 ; jsig >I
    push rax
    call f_GDExtensionExpression_Frame__uset_groups ; jsig II>I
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
    call f_HashMap__new_0 ; jsig >I
    push rax
    call f_GDExtensionExpression_Frame__uset_factories ; jsig II>I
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
    push 0
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDExtensionExpression_Frame__uset_returned ; jsig II>I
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
    call f_GDExtensionExpression_Frame__uset_extension ; jsig II>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDExtensionExpression_Frame__uset_behaviorType ; jsig II>I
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
    push 255
    call f_GDExtensionExpression_Frame__uset_opacity ; jsig II>I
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
    push 255
    call f_GDExtensionExpression_Frame__uset_outlineOpacity ; jsig II>I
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
    lea rax, [jlso_d55c049a98d64724743e]
    shr rax, 3
    push rax
    call f_GDExtensionExpression_Frame__uset_fillColor ; jsig II>I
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
    lea rax, [jlso_cc3579290c3c732db5e5]
    shr rax, 3
    push rax
    call f_GDExtensionExpression_Frame__uset_outlineColor ; jsig II>I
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
; jstr 36ada16c5332f4a324db 29 69 120 116 101 110 115 105 111 110 32 108 111 111 112 32 100 105 100 32 110 111 116 32 102 105 110 105 115 104
f_GDExtensionExpression_Frame__m_canContinue_0: ; jsig I>I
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
    push qword [rbp+16]
    call f_GDExtensionExpression_Frame__uget_iterationCount ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    call f_GDExtensionExpression_Frame__uset_iterationCount ; jsig II>I
    add rsp, 16
    cmp rax, 1000000
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    lea rax, [jlso_36ada16c5332f4a324db]
    shr rax, 3
    push rax
    call f_IllegalStateException__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I>I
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
.L1:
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
f_GDExtensionExpression_Frame__m_repetitions_1__pS: ; jsig II>I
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
    push 0
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 0fa27bfddda7840c8d4c 20 71 101 116 65 114 103 117 109 101 110 116 65 115 83 116 114 105 110 103 40
f_GDExtensionExpression_Frame__m_indexedPath_1__pS: ; jsig II>I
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
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-16]
    push 91
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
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
    cmp qword [rbp-32], 0
    jge .L2
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-16]
    push 0
    push qword [rbp-32]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_StringBuilder__new_1 ; jsig I>I
    add rsp, 8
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
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
.L4:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-32], 0
    jge .L6
    jmp .L5
.L6:
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-16]
    push 93
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_String__m_indexOfChar_2 ; jsig III>I
    add rsp, 24
    mov [rbp-64], rax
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
    cmp qword [rbp-64], 0
    jge .L8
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
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
.L8:
    push qword [rbp-16]
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-64]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp-72]
    lea rax, [jlso_0fa27bfddda7840c8d4c]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    push qword [rbp-40]
    push 46
    call f_jr_strOfChar ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1 ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_append_1__hS ; jsig II>I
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
    jmp .L15
.L14:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_String
    call f_jisa ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp-40]
    push 46
    call f_jr_strOfChar ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1 ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1 ; jsig II>I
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
    jmp .L18
.L16:
    cmp qword [g_jexc], 0
    je .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L20
.L19:
    push qword [rbp-40]
    push 46
    call f_jr_strOfChar ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1 ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1 ; jsig II>I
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
.L20:
.L18:
.L15:
.L13:
    lea rax, [rbp-32]
    push rax
    push qword [rbp-16]
    push 91
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_String__m_indexOfChar_2 ; jsig III>I
    add rsp, 24
    push rax
    call f_jasg ; jsig II>I
    add rsp, 16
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
    push qword [rbp-40]
    push qword [rbp-16]
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    push rax
    cmp qword [rbp-32], 0
    jge .L23
    push qword [rbp-16]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    jmp .L24
.L23:
    mov rax, [rbp-32]
.L24:
    push rax
    call f_jm_append_3__hSII ; jsig IIII>I
    add rsp, 32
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
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L4
.L5:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-40]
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
f_GDExtensionExpression_Frame__init_3: ; jsig IIII>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    call f_GDInstructionOperands__init_2 ; jsig III>I
    add rsp, 24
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
    call f_GDExtensionExpression_Frame__initFields ; jsig I>I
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
    push qword [rbp-32]
    call f_GDExtensionExpression_Frame__uset_registry ; jsig II>I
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
f_GDExtensionExpression_Frame__new_3: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDExtensionExpression_Frame__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDExtensionExpression_Frame
    push jsize_GDExtensionExpression_Frame
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDExtensionExpression_Frame__init_3 ; jsig IIII>I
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
f_GDExtensionExpression_Frame__m_bind_2__pSO__xString_Any: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    call f_ArrayList__new_0 ; jsig >I
    mov [rbp-48], rax
    push qword [rbp-48]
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
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDExtensionObjectList
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-32]
    call f_jcast_GDExtensionObjectList ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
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
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_factories ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-64]
    call f_jm_put_2__hSO__xString_GDExtensionObjectList ; jsig III>I
    add rsp, 24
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
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-64]
    call f_jgetf_instances__of_org_dallbinary_dgame_dcanvas_dGDExtensionObjectList ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_bind_2__hSO ; jsig III>I
    add rsp, 24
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_BasicArrayList
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-32]
    call f_jcast_BasicArrayList ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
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
    xor eax, eax
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L8:
    cmp qword [rbp-80], 0
    jnz .L10
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
.L10:
    mov qword [rbp-80], 0
    push qword [rbp-8]
    mov rax, [rbp-72]
    push rax
    push qword [rbp-64]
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
    jnz .L11
    jmp .L9
.L11:
    push qword [rbp-48]
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hO__xGDGameLayer ; jsig II>I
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
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L14
.L6:
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_JArray
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L15
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-32]
    call f_jcast_JArray ; jsig I>I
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
    xor eax, eax
    mov [rbp-72], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
.L17:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    mov rax, [rbp-72]
    push rax
    push qword [rbp-64]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L19
    jmp .L18
.L19:
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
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
    inc qword [rbp-72]
    cmp qword [rbp-88], 0
    je .L21
    push qword [rbp-48]
    push qword [rbp-88]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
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
.L21:
    jmp .L17
.L18:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L23:
    jmp .L24
.L15:
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDGameLayer
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L25
    push qword [rbp-48]
    push qword [rbp-32]
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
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
.L25:
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jm_put_2__hSO__xString_Any ; jsig III>I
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L27:
.L24:
.L14:
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_groups ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-48]
    call f_jm_put_2__hSO__xString_ArrayList ; jsig III>I
    add rsp, 24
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
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L30
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-48]
    push 0
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_select_2__hSO ; jsig III>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 7658faf3af9884c412c5 19 78 111 32 111 98 106 101 99 116 32 97 114 103 117 109 101 110 116 32
f_GDExtensionExpression_Frame__m_layers_1__pS: ; jsig II>I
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
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_groups ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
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
    lea rax, [jlso_7658faf3af9884c412c5]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jr_concat ; jsig II>I
    add rsp, 16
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_groups ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDExtensionExpression_Frame__m_snapshot_1__pS: ; jsig II>I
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
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_layers_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_ArrayList__new_c_1 ; jsig I>I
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
f_GDExtensionExpression_Frame__m_select_2__pSO__xString_GDGameLayer: ; jsig III>I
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
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jm_put_2__hSO__xString_GDGameLayer ; jsig III>I
    add rsp, 24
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
f_GDExtensionExpression_Frame__m_collect_2__pSO__xString_ArrayList: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_groups ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-32]
    call f_jm_clear_0 ; jsig I>I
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
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDGameLayer
    call f_jisa ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp-32]
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hO__xGDGameLayer ; jsig II>I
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
    jmp .L7
.L1:
    cmp qword [g_jexc], 0
    je .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L9
.L8:
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-32]
    call f_GDInstructionOperands__m_collect_2__hSO__xString_ArrayList ; jsig III>I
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
.L9:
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
f_GDExtensionExpression_Frame__m_countInstances_2__pSZ: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_groups ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_groups ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-32]
    call f_GDInstructionOperands__m_countInstances_2__hSZ__xString_boolean ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDExtensionExpression_Frame__m_childKeys_1__pS: ; jsig II>I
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
    call f_ArrayList__new_0 ; jsig >I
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
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_scene ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_2__hOS ; jsig III>I
    add rsp, 24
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
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Map
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
    push qword [rbp-32]
    call f_jcast_Map ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_keySet_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp-48]
    call f_jm_iterator_0 ; jsig I>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
.L6:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-56]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L8
    jmp .L7
.L8:
    push qword [rbp-56]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp-24]
    push qword [rbp-72]
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hS ; jsig II>I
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
    jmp .L6
.L7:
    push qword [rbp-40]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    jmp .L12
.L3:
    push qword [rbp-8]
    push qword [rbp-32]
    call f_Object__m_getClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isArray_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    xor eax, eax
    mov [rbp-40], rax
    mov rax, 1
    mov [rbp-48], rax
.L14:
    cmp qword [rbp-48], 0
    jnz .L16
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
.L16:
    mov qword [rbp-48], 0
    push qword [rbp-8]
    mov rax, [rbp-40]
    push rax
    push qword [rbp-32]
    call f_Array__s_getLength_1__hO__xAny ; jsig I>I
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
    jnz .L17
    jmp .L15
.L17:
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hS ; jsig II>I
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
    jmp .L14
.L15:
    cmp qword [g_jexc], 0
    je .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
    jmp .L20
.L13:
    cmp qword [g_jexc], 0
    je .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L21:
.L20:
.L12:
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDExtensionExpression_Frame__m_bindChild_4__pSSSS: ; jsig IIIII>I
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
    push qword [rbp+48]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDExtensionExpression_Frame__uget_scene ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_2__hOS ; jsig III>I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-48]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Map
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-48]
    call f_jcast_Map ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    jmp .L3
.L2:
    push qword [rbp-48]
    push qword [rbp-24]
    call f_Integer__s_parseInt_1__hS ; jsig I>I
    add rsp, 8
    push rax
    call f_Array__s_get_2__hOI__xAny_int ; jsig II>I
    add rsp, 16
.L3:
    mov [rbp-56], rax
    push qword [rbp-56]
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
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp+48]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push qword [rbp-24]
    call f_jm_put_2__hSS ; jsig III>I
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
    jz .L9
    push qword [rbp+48]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    push qword [rbp-56]
    call f_jm_put_2__hSO__xString_Any ; jsig III>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr cf09b780270de81b3335 6 79 98 106 101 99 116
; jstr 72479f2fea2a21bf4ede 5 67 108 111 110 101
; jstr dbd86ac92ba0f554a5bc 11 67 108 111 110 101 115 67 111 117 110 116
; jstr 6807467422a72698e70d 9 70 114 97 109 101 115 71 97 112
; jstr 88f735f958bb477dd723 12 79 112 97 99 105 116 121 83 116 97 114 116
; jstr 23943c6ae8d8e1d97e8a 10 79 112 97 99 105 116 121 69 110 100
; jstr 679598c78618dc164121 8 83 99 97 108 101 69 110 100
; jstr efc5dd9afa5141ed1f0c 11 77 97 116 99 104 83 99 97 108 101 88
; jstr 14b98cf87d9445025ada 11 77 97 116 99 104 83 99 97 108 101 89
; jstr 34fbc619ef76dba1ae09 10 77 97 116 99 104 65 110 103 108 101
; jstr b6b2d97bffce1c0c6b94 14 77 97 116 99 104 65 110 105 109 97 116 105 111 110
; jstr 7440326951b1f4384940 19 77 97 116 99 104 65 110 105 109 97 116 105 111 110 70 114 97 109 101
; jstr d95ab059af8cdaec7987 19 77 97 116 99 104 72 111 114 105 122 111 110 116 97 108 70 108 105 112
; jstr 70d533d71d0f0a2eb545 17 77 97 116 99 104 86 101 114 116 105 99 97 108 70 108 105 112
f_GDExtensionExpression_Frame__m_animateClones_0: ; jsig I>I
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
    push qword [rbp+16]
    lea rax, [jlso_cf09b780270de81b3335]
    shr rax, 3
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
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
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_isDestroyed_0 ; jsig I>I
    add rsp, 8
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
    jmp .L3
.L2:
    cmp qword [g_jexc], 0
    je .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
.L3:
    push qword [rbp+16]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_shadows__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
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
    cmp qword [rbp-24], 0
    jne .L6
    push qword [rbp-32]
    lea rax, [rbp-24]
    push rax
    push qword [rbp-16]
    call f_GDShadowClones__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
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
    push qword [rbp+16]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_shadows__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_put_2__hOO__xGDGameLayer_GDShadowClones ; jsig III>I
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
.L6:
    push qword [rbp-24]
    push qword [rbp+16]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDExtensionExpression_Frame__uget_factories ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_72479f2fea2a21bf4ede]
    shr rax, 3
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+16]
    lea rax, [jlso_dbd86ac92ba0f554a5bc]
    shr rax, 3
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    lea rax, [jlso_6807467422a72698e70d]
    shr rax, 3
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    lea rax, [jlso_88f735f958bb477dd723]
    shr rax, 3
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+16]
    lea rax, [jlso_23943c6ae8d8e1d97e8a]
    shr rax, 3
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+16]
    lea rax, [jlso_679598c78618dc164121]
    shr rax, 3
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Boolean__sget_TRUE ; jsig >I
    push rax
    push qword [rbp+16]
    lea rax, [jlso_efc5dd9afa5141ed1f0c]
    shr rax, 3
    push rax
    call f_jm_behaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_Boolean__sget_TRUE ; jsig >I
    push rax
    push qword [rbp+16]
    lea rax, [jlso_14b98cf87d9445025ada]
    shr rax, 3
    push rax
    call f_jm_behaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_Boolean__sget_TRUE ; jsig >I
    push rax
    push qword [rbp+16]
    lea rax, [jlso_34fbc619ef76dba1ae09]
    shr rax, 3
    push rax
    call f_jm_behaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_Boolean__sget_TRUE ; jsig >I
    push rax
    push qword [rbp+16]
    lea rax, [jlso_b6b2d97bffce1c0c6b94]
    shr rax, 3
    push rax
    call f_jm_behaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_Boolean__sget_TRUE ; jsig >I
    push rax
    push qword [rbp+16]
    lea rax, [jlso_7440326951b1f4384940]
    shr rax, 3
    push rax
    call f_jm_behaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_Boolean__sget_TRUE ; jsig >I
    push rax
    push qword [rbp+16]
    lea rax, [jlso_d95ab059af8cdaec7987]
    shr rax, 3
    push rax
    call f_jm_behaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_Boolean__sget_TRUE ; jsig >I
    push rax
    push qword [rbp+16]
    lea rax, [jlso_70d533d71d0f0a2eb545]
    shr rax, 3
    push rax
    call f_jm_behaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_animate_14__hOOIIDDDZZZZZZZ ; jsig IIIIIIIIIIIIIII>I
    add rsp, 120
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
; jstr 7cc2a07d92cdb028ff8e 9 67 101 108 108 87 105 100 116 104
; jstr b19de7868928671214f8 10 67 101 108 108 72 101 105 103 104 116
; jstr 7e11fe270e6fb2b3459a 7 79 102 102 115 101 116 88
; jstr 728dd7e8f146ed5a4799 7 79 102 102 115 101 116 89
; jstr cf09b780270de81b3335 6 79 98 106 101 99 116
f_GDExtensionExpression_Frame__m_snapPointyGrid_0: ; jsig I>I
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
    push qword [rbp+16]
    lea rax, [jlso_7cc2a07d92cdb028ff8e]
    shr rax, 3
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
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
    lea rax, [jlso_b19de7868928671214f8]
    shr rax, 3
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-24], rax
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
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-16]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jae .L4
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-24]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L3
.L4:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp+16]
    lea rax, [jlso_7e11fe270e6fb2b3459a]
    shr rax, 3
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-32], rax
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
    lea rax, [jlso_728dd7e8f146ed5a4799]
    shr rax, 3
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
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
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    push qword [rbp+16]
    lea rax, [jlso_cf09b780270de81b3335]
    shr rax, 3
    push rax
    call f_jm_layers_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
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
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
.L9:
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
    jnz .L11
    jmp .L10
.L11:
    push qword [rbp-64]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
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
    push qword [rbp-80]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 4
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 3
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-96], rax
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
    push qword [rbp-80]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, [rbp-96]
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
    mov [rbp-104], rax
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
    mov rax, [rbp-104]
    btc rax, 63
    mov rcx, [rbp-96]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-112], rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    mov rax, [rbp-104]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_floor_1 ; jsig I>I
    add rsp, 8
    mov [rbp-120], rax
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
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    mov rax, [rbp-96]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_floor_1 ; jsig I>I
    add rsp, 8
    mov [rbp-128], rax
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
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    mov rax, [rbp-112]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_floor_1 ; jsig I>I
    add rsp, 8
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
    mov rax, [rbp-120]
    mov rcx, [rbp-104]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov [rbp-144], rax
    mov rax, [rbp-136]
    mov rcx, [rbp-112]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov [rbp-152], rax
    mov rax, [rbp-128]
    mov rcx, [rbp-96]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov [rbp-160], rax
    mov rax, [rbp-144]
    mov rcx, [rbp-152]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L18
    mov rax, [rbp-144]
    mov rcx, [rbp-160]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L18
    mov rax, [rbp-136]
    btc rax, 63
    mov rcx, [rbp-128]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-120], rax
    jmp .L19
.L18:
    mov rax, [rbp-152]
    mov rcx, [rbp-160]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L20
    mov rax, [rbp-120]
    btc rax, 63
    mov rcx, [rbp-136]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-128], rax
.L20:
.L19:
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    mov rax, [rbp-128]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-120]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    mov [rbp-168], rax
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
    mov rax, 4604930618986332160 ; 0.75
    mov rcx, rax
    mov rax, [rbp-128]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    mov [rbp-176], rax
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
    push qword [rbp-80]
    push qword [rbp-168]
    push qword [rbp-176]
    push qword [rbp-80]
    call f_jm_getZP_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setPosition_3__hIII__xint_int_int ; jsig IIII>I
    add rsp, 32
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
    push qword [rbp-80]
    push 0
    call f_jm_updateGDObject_1__hL__xlong ; jsig II>I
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
    jmp .L9
.L10:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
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
; jstr 885bf69dc0168f362443 1 47
; jstr 592c302e6d5e0a590462 4 78 97 109 101
; jstr d777d2a256f01cf5f6a2 9 70 114 101 113 117 101 110 99 121
f_GDExtensionExpression_Frame__m_setNoiseFrequency_0: ; jsig I>I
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
    push qword [rbp+16]
    call f_GDExtensionExpression_Frame__uget_extension ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_885bf69dc0168f362443]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+16]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_592c302e6d5e0a590462]
    shr rax, 3
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp+16]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_noiseFrequencies__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_d777d2a256f01cf5f6a2]
    shr rax, 3
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    call f_Double__s_parseDouble_1__hS ; jsig I>I
    add rsp, 8
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_put_2__hSO__xString_double ; jsig III>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 885bf69dc0168f362443 1 47
; jstr 592c302e6d5e0a590462 4 78 97 109 101
f_GDExtensionExpression_Frame__m_readNoiseFrequency_0: ; jsig I>I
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
    push qword [rbp+16]
    call f_GDExtensionExpression_Frame__uget_extension ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_885bf69dc0168f362443]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+16]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_592c302e6d5e0a590462]
    shr rax, 3
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_noiseFrequencies__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    xor eax, eax
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getOrDefault_2__hSO ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    push rax
    call f_GDExtensionExpression_Frame__uset_result ; jsig II>I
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
f_GDExtensionExpression_Frame__m_assign_3__pSSS: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_scene ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-16]
    call f_jm_indexedPath_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push qword [rbp-40]
    call f_jm_assign_4__hOSSS__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig IIIII>I
    add rsp, 40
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
; jstr f83ba479f0a70ee12b70 1 61
; jstr 737b90d3e23fc1f9df7c 1 43
; jstr 910f29381ac9dd248a19 1 45
; jstr 198059bc3f390a853002 1 42
; jstr 885bf69dc0168f362443 1 47
; jstr 5b982e58c5578613458b 11 65 115 115 105 103 110 109 101 110 116 32
f_GDExtensionExpression_Frame__m_assign_4__pOSSS__xAny_String_String_String: ; jsig IIIII>I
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
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    mov rax, [rbp+24]
    mov [rbp-40], rax
    mov rax, [rbp+16]
    mov [rbp-48], rax
    push qword [rbp+48]
    push qword [rbp-48]
    call f_jm_number_1__hS__xString ; jsig II>I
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
    push qword [rbp-8]
    lea rax, [jlso_f83ba479f0a70ee12b70]
    shr rax, 3
    push rax
    push qword [rbp-40]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp+48]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-56]
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_set_3__hOSO__xAny_String_DOUBLE ; jsig IIII>I
    add rsp, 32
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
    jmp .L4
.L2:
    cmp qword [g_jexc], 0
    je .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
.L4:
    push qword [rbp+48]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L6
    push qword [rbp+48]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jcast_Number ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_doubleValue_0 ; jsig I>I
    add rsp, 8
    jmp .L7
.L6:
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
.L7:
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
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
.L9:
    push qword [rbp-40]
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
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp-80]
    lea rax, [jlso_737b90d3e23fc1f9df7c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp+48]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    mov rax, [rbp-64]
    mov rcx, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_set_3__hOSO ; jsig IIII>I
    add rsp, 32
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
    jmp .L10
    jmp .L14
.L12:
    push qword [rbp-80]
    lea rax, [jlso_910f29381ac9dd248a19]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L15
    push qword [rbp+48]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    mov rax, [rbp-64]
    mov rcx, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_set_3__hOSO ; jsig IIII>I
    add rsp, 32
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
    jmp .L10
    jmp .L17
.L15:
    push qword [rbp-80]
    lea rax, [jlso_198059bc3f390a853002]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L18
    push qword [rbp+48]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    mov rax, [rbp-64]
    mov rcx, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_set_3__hOSO ; jsig IIII>I
    add rsp, 32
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
    jmp .L10
    jmp .L20
.L18:
    push qword [rbp-80]
    lea rax, [jlso_885bf69dc0168f362443]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L21
    push qword [rbp+48]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    mov rax, [rbp-64]
    mov rcx, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_set_3__hOSO ; jsig IIII>I
    add rsp, 32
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
    jmp .L10
    jmp .L23
.L21:
    lea rax, [jlso_5b982e58c5578613458b]
    shr rax, 3
    push rax
    push qword [rbp-40]
    call f_jr_concat ; jsig II>I
    add rsp, 16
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
    jz .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
.L23:
.L20:
.L17:
.L14:
    jmp .L10
    jmp .L9
.L10:
    push qword [rbp-72]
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
; jstr cf09b780270de81b3335 6 79 98 106 101 99 116
; jstr 0088cfcb855ff3c47238 8 66 101 104 97 118 105 111 114
; jstr 84f0c5d038628639f46e 9 102 105 114 115 116 83 116 101 112
f_GDExtensionExpression_Frame__m_firstStep_1__pS: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    lea rax, [jlso_cf09b780270de81b3335]
    shr rax, 3
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I>I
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_0088cfcb855ff3c47238]
    shr rax, 3
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_84f0c5d038628639f46e]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_propertyPath_2__hSS__xString_String__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig III>I
    add rsp, 24
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_has_2__hOS ; jsig III>I
    add rsp, 24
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
    jmp .L4
.L3:
    cmp qword [g_jexc], 0
    je .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
.L4:
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_Boolean__sget_TRUE ; jsig >I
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
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDExtensionExpression_Frame__m_timerSeconds_1__pA__xStringA: ; jsig II>I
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
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-16]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-16]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_objectSeconds_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 5eb445f26c7a13a09ad9 2 58 58
; jstr 05dcb25e648069dd2f1a 2 95 95
; jstr a750da6c93b42332d267 6 71 68 78 111 100 101
; jstr 24008b64fab36e904c51 14 58 58 116 104 105 115 46 103 100 85 116 105 108 46
; jstr f83ba479f0a70ee12b70 1 61
; jstr 737b90d3e23fc1f9df7c 1 43
; jstr 910f29381ac9dd248a19 1 45
; jstr 198059bc3f390a853002 1 42
; jstr 885bf69dc0168f362443 1 47
; jstr 49d8473bf678dcda34b0 21 85 110 115 117 112 112 111 114 116 101 100 32 111 112 101 114 97 116 111 114 32
f_GDExtensionExpression_Frame__m_dispatch_2__pSA__xString_StringA: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 168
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
    call f_GDExtensionExpression_Frame__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    lea rax, [jlso_05dcb25e648069dd2f1a]
    shr rax, 3
    push rax
    call f_jm_replace_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_a750da6c93b42332d267]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_registry ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_extensionNode_2__hSO ; jsig III>I
    add rsp, 24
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
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDExtensionExpression
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-16]
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_lastIndexOf_1__hS ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L2
    push qword [rbp-24]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jcast_GDExtensionExpression ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_names__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jle .L2
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDGameLayer
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    mov eax, 1
    jmp .L3
.L2:
    xor eax, eax
.L3:
    mov [rbp-40], rax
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
    push qword [rbp-24]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L5
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L7
    cmp qword [rbp-40], 0
    jz .L5
.L7:
    mov rax, 1
    jmp .L6
.L5:
    xor eax, eax
.L6:
    mov [rbp-48], rax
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
    push qword [rbp-24]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    mov rax, [rbp-48]
    mov [rbp-72], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L10:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-88], 0
    jnz .L12
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
.L12:
    mov qword [rbp-88], 0
    push qword [rbp-8]
    mov rax, [rbp-72]
    push rax
    push qword [rbp-24]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    push qword [rbp-24]
    push qword [rbp-72]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-104]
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
    push qword [rbp-104]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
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
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_factories ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp-56]
    mov rax, [rbp-72]
    sub rax, [rbp-48]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_factories ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    jmp .L18
.L16:
    cmp qword [g_jexc], 0
    je .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L20
.L19:
    push qword [rbp-8]
    cmp qword [rbp-112], 0
    jle .L22
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push 0
    push qword [rbp-112]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Map
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L22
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
    mov rax, [rbp-72]
    sub rax, [rbp-48]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push 0
    push qword [rbp-112]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-104]
    mov rax, [rbp-112]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_get_2__hOS ; jsig III>I
    add rsp, 24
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
    jmp .L25
.L21:
    cmp qword [g_jexc], 0
    je .L26
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L27
.L26:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L28
    push qword [rbp-56]
    mov rax, [rbp-72]
    sub rax, [rbp-48]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    jmp .L30
.L28:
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
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDExtensionExpression
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
    push qword [rbp-32]
    call f_jcast_GDExtensionExpression ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-72]
    sub rax, [rbp-48]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_numericParameter_1__hI__xint ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
    push qword [rbp-104]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L34
    mov eax, 1
    jmp .L35
.L34:
    xor eax, eax
.L35:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L33
    push qword [rbp-56]
    mov rax, [rbp-72]
    sub rax, [rbp-48]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    push qword [rbp-104]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
.L33:
    cmp qword [g_jexc], 0
    je .L38
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L39
.L38:
    push qword [rbp-8]
    push qword [rbp-104]
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L40
    push qword [rbp-56]
    mov rax, [rbp-72]
    sub rax, [rbp-48]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    push qword [rbp-104]
    lea rax, [jlso_24008b64fab36e904c51]
    shr rax, 3
    push rax
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_replace_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_property_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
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
    jmp .L42
.L40:
    cmp qword [g_jexc], 0
    je .L43
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L44
.L43:
    push qword [rbp-56]
    mov rax, [rbp-72]
    sub rax, [rbp-48]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    push qword [rbp-104]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L45
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L45:
.L44:
.L42:
.L39:
.L37:
.L32:
.L30:
.L27:
.L25:
.L20:
.L18:
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L10
.L11:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L46
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L46:
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDExtensionExpression
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L47
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    push qword [rbp-32]
    call f_jcast_GDExtensionExpression ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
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
    push qword [rbp-72]
    call f_jm_operatorGetter_0 ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp-88]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L51
    push qword [rbp-56]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    cmp rax, 2
    jle .L51
    push qword [rbp-24]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-48]
    add rax, 2
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L51
    mov eax, 1
    jmp .L52
.L51:
    xor eax, eax
.L52:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L50
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    push qword [rbp-24]
    push qword [rbp-48]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp+32]
    push qword [rbp-24]
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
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
    push qword [rbp-72]
    call f_jgetf_names__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    mov [rbp-120], rax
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
    push qword [rbp-56]
    push 3
    push qword [rbp-56]
    push 1
    mov rax, [rbp-120]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_arraycopy ; jsig IIIII>I
    add rsp, 40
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
    mov rax, [rbp-112]
    mov [rbp-128], rax
    push qword [rbp-8]
    lea rax, [jlso_f83ba479f0a70ee12b70]
    shr rax, 3
    push rax
    push qword [rbp-104]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L57
    call f_jr_lmark ; jsig >I
    mov [rbp-136], rax
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_registry ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_extensionNode_2__hSO ; jsig III>I
    add rsp, 24
    mov [rbp-144], rax
    push qword [rbp-144]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L58
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L58:
    push qword [rbp-144]
    push qword [rbp-56]
    push qword [rbp-56]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_processExtensionParams_4__hAAAA__xAnyA_intA_longA_floatA ; jsig IIIII>I
    add rsp, 40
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
    push qword [rbp-144]
    call f_jm_getReturnValue_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jcast_Number ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_doubleValue_0 ; jsig I>I
    add rsp, 8
    mov [rbp-152], rax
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
    call f_jr_lmark ; jsig >I
    mov [rbp-160], rax
.L61:
    push qword [rbp-104]
    call f_jr_unnull ; jsig I>I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-168]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-168]
    lea rax, [jlso_737b90d3e23fc1f9df7c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L64
    mov rax, [rbp-152]
    mov rcx, [rbp-112]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-128], rax
    jmp .L62
    jmp .L65
.L64:
    push qword [rbp-168]
    lea rax, [jlso_910f29381ac9dd248a19]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L66
    mov rax, [rbp-152]
    mov rcx, [rbp-112]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-128], rax
    jmp .L62
    jmp .L67
.L66:
    push qword [rbp-168]
    lea rax, [jlso_198059bc3f390a853002]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L68
    mov rax, [rbp-152]
    mov rcx, [rbp-112]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-128], rax
    jmp .L62
    jmp .L69
.L68:
    push qword [rbp-168]
    lea rax, [jlso_885bf69dc0168f362443]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L70
    mov rax, [rbp-152]
    mov rcx, [rbp-112]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-128], rax
    jmp .L62
    jmp .L71
.L70:
    lea rax, [jlso_49d8473bf678dcda34b0]
    shr rax, 3
    push rax
    push qword [rbp-104]
    call f_jr_concat ; jsig II>I
    add rsp, 16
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
    jz .L72
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L72:
.L71:
.L69:
.L67:
.L65:
    jmp .L62
    jmp .L61
.L62:
    push qword [rbp-160]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-136]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L73
.L57:
    cmp qword [g_jexc], 0
    je .L74
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L74:
.L73:
    push qword [rbp-56]
    push qword [rbp-120]
    push qword [rbp-128]
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L75
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L75:
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L76
.L50:
    cmp qword [g_jexc], 0
    je .L77
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L77:
.L76:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L47:
    push qword [rbp-32]
    push qword [rbp-56]
    push qword [rbp-56]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_processExtensionParams_4__hAAAA__xAnyA_intA_longA_floatA ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L78
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L78:
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jm_getReturnValue_0 ; jsig I>I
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
; jstr adb44a87a4453883a236 31 80 108 97 121 105 110 103 67 97 114 100 58 58 80 108 97 121 105 110 103 67 97 114 100 58 58 67 104 101 99 107
; jstr b00f787ec9e7a77b7cf1 12 71 108 111 98 97 108 86 111 108 117 109 101
; jstr cafdb20022bfae9babd2 58 83 112 114 105 116 101 84 111 103 103 108 101 83 119 105 116 99 104 58 58 83 112 114 105 116 101 84 111 103 103 108 101 83 119 105 116 99 104 58 58 72 97 115 74 117 115 116 66 101 101 110 67 104 101 99 107 101 100
; jstr a03add945ffc53807e6d 60 83 112 114 105 116 101 84 111 103 103 108 101 83 119 105 116 99 104 58 58 83 112 114 105 116 101 84 111 103 103 108 101 83 119 105 116 99 104 58 58 72 97 115 74 117 115 116 66 101 101 110 85 110 99 104 101 99 107 101 100
; jstr 9246bfd04ec4aad439ca 11 66 101 101 110 67 104 101 99 107 101 100
; jstr 9e722c64da666ff48daf 49 83 112 114 105 116 101 84 111 103 103 108 101 83 119 105 116 99 104 58 58 83 112 114 105 116 101 84 111 103 103 108 101 83 119 105 116 99 104 58 58 73 115 72 111 118 101 114 101 100
; jstr 1ab64a38714e0ab8a5d1 11 79 98 106 101 99 116 84 105 109 101 114
; jstr 4d5b99f0743f2ee8c1b6 18 67 111 109 112 97 114 101 79 98 106 101 99 116 84 105 109 101 114
; jstr 25477aeda85435193e54 9 86 97 114 71 108 111 98 97 108
; jstr 64bd65190d38756fd9a2 14 78 117 109 98 101 114 86 97 114 105 97 98 108 101
; jstr 0ffd35a3e7498f24f55e 41 66 117 105 108 116 105 110 67 111 109 109 111 110 73 110 115 116 114 117 99 116 105 111 110 115 58 58 67 111 109 112 97 114 101 78 117 109 98 101 114 115
; jstr 03d829fbd41a05e665f6 17 66 101 104 97 118 105 111 114 65 99 116 105 118 97 116 101 100
; jstr 03e3ccfb6ffaefbde224 5 83 112 101 101 100
; jstr c24a4e891a9b811900a2 7 86 105 116 101 115 115 101
; jstr 395e51bb242c8a7d1cae 18 77 111 117 115 101 66 117 116 116 111 110 80 114 101 115 115 101 100
; jstr b4b75f597077e1f71741 16 73 115 67 117 114 115 111 114 79 110 79 98 106 101 99 116
; jstr e34facedf4c0e94043c0 17 67 111 109 112 97 114 101 79 98 106 101 99 116 84 101 120 116
; jstr 4817760fbe5ba247ee9e 18 84 101 120 116 79 98 106 101 99 116 58 58 83 116 114 105 110 103
; jstr c01565085ec7748a758c 8 86 97 114 79 98 106 101 116
; jstr bd748aa13d8cb6abfa5d 20 86 97 114 105 97 98 108 101 67 104 105 108 100 69 120 105 115 116 115 50
; jstr 04384e23f7c025e78c07 15 66 111 111 108 101 97 110 86 97 114 105 97 98 108 101
; jstr a885273c8732bd3ba5db 1 91
; jstr 5cd0b426464248c86908 14 83 116 114 105 110 103 86 97 114 105 97 98 108 101
; jstr 28db05d3ced2923f43ce 23 67 111 109 112 97 114 101 65 114 103 117 109 101 110 116 65 115 83 116 114 105 110 103
; jstr d41d8cd98f00b204e980 0
; jstr 0a9765f4d771b607be3d 26 84 105 108 101 100 83 112 114 105 116 101 79 98 106 101 99 116 58 58 79 112 97 99 105 116 121
; jstr cd97abdd0721e51525f5 22 83 99 101 110 101 86 97 114 105 97 98 108 101 65 115 66 111 111 108 101 97 110
; jstr 26299b47a42a87bd0bc8 11 68 101 112 97 114 116 83 99 101 110 101
; jstr 81c23ae40df1f54263e9 18 75 101 121 70 114 111 109 84 101 120 116 80 114 101 115 115 101 100
; jstr 83eacb84751ef2b87d48 19 75 101 121 70 114 111 109 84 101 120 116 82 101 108 101 97 115 101 100
; jstr 4200460174c142c10caa 11 67 111 108 108 105 115 105 111 110 78 80
; jstr 9bd51d87662936947ddc 48 70 108 105 112 112 97 98 108 101 67 97 112 97 98 105 108 105 116 121 58 58 70 108 105 112 112 97 98 108 101 66 101 104 97 118 105 111 114 58 58 70 108 105 112 112 101 100 89
; jstr d4fb18a2e415a20e54c1 8 70 108 105 112 112 101 100 89
; jstr 56c40d7772eeffb04675 48 70 108 105 112 112 97 98 108 101 67 97 112 97 98 105 108 105 116 121 58 58 70 108 105 112 112 97 98 108 101 66 101 104 97 118 105 111 114 58 58 70 108 105 112 112 101 100 88
; jstr 2ace752fc9e9cc5f840a 8 70 108 105 112 112 101 100 88
; jstr c387546a63ecdb4e38a5 8 68 105 115 116 97 110 99 101
; jstr d0b691a7255e0889d1e6 10 46 67 101 110 116 101 114 88 40 41
; jstr 919985fe6e8ea2d2ec43 10 46 67 101 110 116 101 114 89 40 41
; jstr e254aad078d054c4e6d3 23 79 98 106 101 99 116 86 97 114 105 97 98 108 101 65 115 66 111 111 108 101 97 110
; jstr 40eb3b6e287dec82f365 4 80 111 115 88
; jstr fa0e1c9388cb88409e38 4 80 111 115 89
; jstr 270628ab0d80ee428b35 1 46
; jstr 89a38f5d376055a30069 2 40 41
; jstr b034835e412287ab6e29 18 66 111 117 110 100 105 110 103 66 111 120 67 101 110 116 101 114 88
; jstr df45de37ed2f298d29a9 15 66 111 117 110 100 105 110 103 66 111 120 76 101 102 116
; jstr 080aa3efaf23e8bad30e 16 66 111 117 110 100 105 110 103 66 111 120 82 105 103 104 116
; jstr 743995b9d2b36ff949f5 18 66 111 117 110 100 105 110 103 66 111 120 67 101 110 116 101 114 89
; jstr 4d2dea0fefc1565f3ae3 14 66 111 117 110 100 105 110 103 66 111 120 84 111 112
; jstr 5f3bf32227703a04856f 17 66 111 117 110 100 105 110 103 66 111 120 66 111 116 116 111 109
; jstr d6d46f432c47d2b0b55f 20 80 105 99 107 101 100 73 110 115 116 97 110 99 101 115 67 111 117 110 116
; jstr 18ef6aad14bc71d799e5 63 80 108 97 116 102 111 114 109 66 101 104 97 118 105 111 114 58 58 80 108 97 116 102 111 114 109 101 114 79 98 106 101 99 116 66 101 104 97 118 105 111 114 58 58 73 115 77 111 118 105 110 103 69 118 101 110 65 76 105 116 116 108 101
; jstr 60ebe8714e4662613728 25 80 108 97 116 102 111 114 109 66 101 104 97 118 105 111 114 58 58 67 97 110 74 117 109 112
; jstr 3bf0c6190f0c3bdb90ac 27 80 108 97 116 102 111 114 109 66 101 104 97 118 105 111 114 58 58 73 115 74 117 109 112 105 110 103
; jstr 1fa7b80c4b36a1a2ba37 20 71 101 116 65 114 103 117 109 101 110 116 65 115 66 111 111 108 101 97 110
; jstr 1af7165be86cb2cdc362 12 76 97 121 101 114 86 105 115 105 98 108 101
; jstr cf09b780270de81b3335 6 79 98 106 101 99 116
; jstr c58e67ad84654c01dd18 7 86 105 115 105 98 108 101
; jstr c729da1967b233351a73 7 83 111 117 114 105 115 88
; jstr e859eb54428564ceb3ff 7 83 111 117 114 105 115 89
; jstr aa7732d4f4981d7a6b7f 12 83 111 117 114 105 115 66 111 117 116 111 110
; jstr 0e30d82993c34415ee8f 4 69 103 97 108
; jstr f6a0875ddb8008db38b5 10 58 58 80 114 111 112 101 114 116 121
; jstr 5eb445f26c7a13a09ad9 2 58 58
; jstr ff8b024ad42ad11d4fc2 8 86 97 114 83 99 101 110 101
; jstr d368224758b103b0bb2e 1 93
; jstr bd44cb9b95969428837a 5 65 110 103 108 101
f_GDExtensionExpression_Frame__m_condition_3__pSZA__xString_boolean_StringA: ; jsig IIII>I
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
    call f_GDExtensionExpression_Frame__uget_receiverDeleted ; jsig I>I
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
    push qword [rbp-16]
    lea rax, [jlso_adb44a87a4453883a236]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_getOrDefault_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_checkCard_4__hOSSS ; jsig IIIII>I
    add rsp, 40
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L3
.L2:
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
    lea rax, [jlso_b00f787ec9e7a77b7cf1]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_game ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_masterVolume_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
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
    push qword [rbp-8]
    lea rax, [jlso_cafdb20022bfae9babd2]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L11
    lea rax, [jlso_a03add945ffc53807e6d]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
.L11:
    mov eax, 1
    jmp .L10
.L9:
    xor eax, eax
.L10:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    lea rax, [jlso_9246bfd04ec4aad439ca]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_justSwitched_2__hOZ ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L12
.L8:
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
.L12:
    push qword [rbp-8]
    lea rax, [jlso_9e722c64da666ff48daf]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L14
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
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
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp-48]
    call f_jm_isVisible_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L16
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_MouseX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_MouseY_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_hovered_3__hOII__xGDGameLayer_int_int ; jsig IIII>I
    add rsp, 32
    test rax, rax
    jz .L16
    mov eax, 1
    jmp .L17
.L16:
    xor eax, eax
.L17:
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L18
.L14:
    cmp qword [g_jexc], 0
    je .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
.L18:
    push qword [rbp-8]
    lea rax, [jlso_1ab64a38714e0ab8a5d1]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L20
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    call f_jm_timerSeconds_1__hA__xStringA__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L21
    mov eax, 1
    jmp .L22
.L21:
    xor eax, eax
.L22:
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L23
.L20:
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
.L23:
    push qword [rbp-8]
    lea rax, [jlso_4d5b99f0743f2ee8c1b6]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L25
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    call f_jm_timerSeconds_1__hA__xStringA__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L26
.L25:
    cmp qword [g_jexc], 0
    je .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L27:
.L26:
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
.L28:
    push qword [rbp-16]
    call f_jr_unnull ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    xor eax, eax
    mov [rbp-56], rax
    push qword [rbp-48]
    lea rax, [jlso_25477aeda85435193e54]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L31
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_indexedPath_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_numericVariable_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L32
.L31:
    push qword [rbp-48]
    lea rax, [jlso_64bd65190d38756fd9a2]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L34
    push qword [rbp-48]
    lea rax, [jlso_0ffd35a3e7498f24f55e]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L33
.L34:
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L35
.L33:
    push qword [rbp-48]
    lea rax, [jlso_03d829fbd41a05e665f6]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L36
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_getOrDefault_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_enabled_2__hOS ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L37
.L36:
    push qword [rbp-48]
    lea rax, [jlso_03e3ccfb6ffaefbde224]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L39
    push qword [rbp-48]
    lea rax, [jlso_c24a4e891a9b811900a2]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L38
.L39:
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_eventForces__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_speed_1__hO ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L40
.L38:
    push qword [rbp-48]
    lea rax, [jlso_395e51bb242c8a7d1cae]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L41
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_pointerDown_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L42
.L41:
    push qword [rbp-48]
    lea rax, [jlso_b4b75f597077e1f71741]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L43
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_MouseX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_MouseY_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_hovered_3__hOII ; jsig IIII>I
    add rsp, 32
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L44
.L43:
    push qword [rbp-48]
    lea rax, [jlso_e34facedf4c0e94043c0]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L46
    push qword [rbp-48]
    lea rax, [jlso_4817760fbe5ba247ee9e]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L45
.L46:
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_Text_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L47
.L45:
    push qword [rbp-48]
    lea rax, [jlso_c01565085ec7748a758c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L48
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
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
    jz .L49
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L49:
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_indexedPath_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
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
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_has_2__hOS ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L51
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_get_2__hOS ; jsig III>I
    add rsp, 24
    jmp .L52
.L51:
    push 0
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
.L52:
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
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
    push qword [rbp-96]
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_trim_0 ; jsig I>I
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
    jz .L54
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L54:
    push qword [rbp-112]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L55
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L56
.L55:
    push qword [rbp-112]
    call f_Double__s_parseDouble_1__hS ; jsig I>I
    add rsp, 8
.L56:
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L57
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L57:
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp-56]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L58
.L48:
    push qword [rbp-48]
    lea rax, [jlso_bd748aa13d8cb6abfa5d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L59
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L60
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_has_2__hOS ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L61
.L60:
    cmp qword [g_jexc], 0
    je .L62
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L62:
.L61:
    jmp .L29
    jmp .L63
.L59:
    push qword [rbp-48]
    lea rax, [jlso_04384e23f7c025e78c07]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L64
    push qword [rbp-8]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_a885273c8732bd3ba5db]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L65
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    call f_Boolean__sget_TRUE ; jsig >I
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_scene ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_indexedPath_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_get_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_equals_1__hO ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_truth_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L66
.L65:
    cmp qword [g_jexc], 0
    je .L67
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L67:
.L66:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L68
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_truth_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_truth_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L69
.L68:
    cmp qword [g_jexc], 0
    je .L70
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L70:
.L69:
    push qword [rbp-8]
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_hasBehaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L71
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    call f_Boolean__sget_TRUE ; jsig >I
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_behaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hO ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_truth_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L72
.L71:
    cmp qword [g_jexc], 0
    je .L73
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L73:
.L72:
    jmp .L29
    jmp .L74
.L64:
    push qword [rbp-48]
    lea rax, [jlso_5cd0b426464248c86908]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L75
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L79
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_hasBehaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L77
.L79:
    mov eax, 1
    jmp .L78
.L77:
    xor eax, eax
.L78:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L76
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L80
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    jmp .L81
.L80:
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_behaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
.L81:
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L82
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L82:
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp-72]
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L83
.L76:
    cmp qword [g_jexc], 0
    je .L84
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L84:
.L83:
    jmp .L29
    jmp .L85
.L75:
    push qword [rbp-48]
    lea rax, [jlso_28db05d3ced2923f43ce]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L86
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jm_getOrDefault_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L87
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L87:
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp-64]
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L88
.L86:
    push qword [rbp-48]
    lea rax, [jlso_0a9765f4d771b607be3d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L89
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_opacity__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L90
.L89:
    push qword [rbp-48]
    lea rax, [jlso_cd97abdd0721e51525f5]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L91
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    call f_Boolean__sget_TRUE ; jsig >I
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_scene ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_get_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_equals_1__hO ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_truth_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L92
.L91:
    push qword [rbp-48]
    lea rax, [jlso_26299b47a42a87bd0bc8]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L93
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_sceneStarted__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L94
.L93:
    push qword [rbp-48]
    lea rax, [jlso_81c23ae40df1f54263e9]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L95
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_held_1__hS__xString ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L96
.L95:
    push qword [rbp-48]
    lea rax, [jlso_83eacb84751ef2b87d48]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L97
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_justReleased_1__hS__xString ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L98
.L97:
    push qword [rbp-48]
    lea rax, [jlso_4200460174c142c10caa]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L99
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_collides_2__hSS__xString_String__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L100
.L99:
    push qword [rbp-48]
    lea rax, [jlso_9bd51d87662936947ddc]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L102
    push qword [rbp-48]
    lea rax, [jlso_d4fb18a2e415a20e54c1]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L101
.L102:
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_scaleY__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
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
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L103
    mov eax, 1
    jmp .L104
.L103:
    xor eax, eax
.L104:
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L105
.L101:
    push qword [rbp-48]
    lea rax, [jlso_56c40d7772eeffb04675]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L107
    push qword [rbp-48]
    lea rax, [jlso_2ace752fc9e9cc5f840a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L106
.L107:
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_scaleX__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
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
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L108
    mov eax, 1
    jmp .L109
.L108:
    xor eax, eax
.L109:
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L110
.L106:
    push qword [rbp-48]
    lea rax, [jlso_c387546a63ecdb4e38a5]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L111
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_d0b691a7255e0889d1e6]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_d0b691a7255e0889d1e6]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L112
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L112:
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_919985fe6e8ea2d2ec43]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_919985fe6e8ea2d2ec43]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L113
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L113:
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L114
    mov eax, 1
    jmp .L115
.L114:
    xor eax, eax
.L115:
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L116
.L111:
    push qword [rbp-48]
    lea rax, [jlso_e254aad078d054c4e6d3]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L117
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_get_2__hOS ; jsig III>I
    add rsp, 24
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L118
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L118:
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    call f_Boolean__sget_TRUE ; jsig >I
    push rax
    push qword [rbp-64]
    call f_jm_equals_1__hO__xAny ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_truth_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L119
.L117:
    push qword [rbp-48]
    lea rax, [jlso_40eb3b6e287dec82f365]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L121
    push qword [rbp-48]
    lea rax, [jlso_fa0e1c9388cb88409e38]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L120
.L121:
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_270628ab0d80ee428b35]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push 3
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_89a38f5d376055a30069]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L122
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L122:
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp-64]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L123
.L120:
    push qword [rbp-48]
    lea rax, [jlso_b034835e412287ab6e29]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L125
    push qword [rbp-48]
    lea rax, [jlso_df45de37ed2f298d29a9]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L125
    push qword [rbp-48]
    lea rax, [jlso_080aa3efaf23e8bad30e]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L125
    push qword [rbp-48]
    lea rax, [jlso_743995b9d2b36ff949f5]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L125
    push qword [rbp-48]
    lea rax, [jlso_4d2dea0fefc1565f3ae3]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L125
    push qword [rbp-48]
    lea rax, [jlso_5f3bf32227703a04856f]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L124
.L125:
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_GDInstructionOperands__s_property_2__hOS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L126
.L124:
    push qword [rbp-48]
    lea rax, [jlso_d6d46f432c47d2b0b55f]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L127
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_layers_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L128
.L127:
    push qword [rbp-48]
    lea rax, [jlso_18ef6aad14bc71d799e5]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L129
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_scene ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_platforms__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_moving_1__hO ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L130
.L129:
    push qword [rbp-48]
    lea rax, [jlso_60ebe8714e4662613728]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L131
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_platforms__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_canJump_1__hO ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L132
.L131:
    push qword [rbp-48]
    lea rax, [jlso_3bf0c6190f0c3bdb90ac]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L133
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_platforms__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_jumping_1__hO ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L134
.L133:
    push qword [rbp-48]
    lea rax, [jlso_1fa7b80c4b36a1a2ba37]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L135
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_unquote_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_truth_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L136
.L135:
    jmp .L29
.L136:
.L134:
.L132:
.L130:
.L128:
.L126:
.L123:
.L119:
.L116:
.L110:
.L105:
.L100:
.L98:
.L96:
.L94:
.L92:
.L90:
.L88:
.L85:
.L74:
.L63:
.L58:
.L47:
.L44:
.L42:
.L40:
.L37:
.L35:
.L32:
    jmp .L29
    jmp .L28
.L29:
    push qword [rbp-40]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-16]
    lea rax, [jlso_1af7165be86cb2cdc362]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L137
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    push qword [rbp+40]
    lea rax, [jlso_cf09b780270de81b3335]
    shr rax, 3
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L138
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L138:
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp-56]
    call f_jm_isVisible_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L139
    push qword [rbp-56]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_gdLayerName__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L139
    mov eax, 1
    jmp .L140
.L139:
    xor eax, eax
.L140:
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L141
.L137:
    cmp qword [g_jexc], 0
    je .L142
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L142:
.L141:
    push qword [rbp-8]
    push qword [rbp-16]
    lea rax, [jlso_c58e67ad84654c01dd18]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L143
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_isVisible_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L144
.L143:
    cmp qword [g_jexc], 0
    je .L145
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L145:
.L144:
    push qword [rbp-8]
    push qword [rbp-16]
    lea rax, [jlso_c729da1967b233351a73]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L149
    push qword [rbp-16]
    lea rax, [jlso_e859eb54428564ceb3ff]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L147
.L149:
    mov eax, 1
    jmp .L148
.L147:
    xor eax, eax
.L148:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L146
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L150
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L150:
    push qword [rbp-16]
    lea rax, [jlso_c729da1967b233351a73]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L151
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_MouseX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_cameraLeft_1__hS__xString ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    jmp .L152
.L151:
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_MouseY_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_cameraTop_1__hS__xString ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
.L152:
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L153
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L153:
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp-72]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L154
.L146:
    cmp qword [g_jexc], 0
    je .L155
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L155:
.L154:
    push qword [rbp-8]
    push qword [rbp-16]
    lea rax, [jlso_aa7732d4f4981d7a6b7f]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L156
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_touchStarted__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L157
.L156:
    cmp qword [g_jexc], 0
    je .L158
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L158:
.L157:
    push qword [rbp-8]
    push qword [rbp-16]
    lea rax, [jlso_0e30d82993c34415ee8f]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L159
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L160
.L159:
    cmp qword [g_jexc], 0
    je .L161
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L161:
.L160:
    push qword [rbp-16]
    lea rax, [jlso_f6a0875ddb8008db38b5]
    shr rax, 3
    push rax
    call f_jm_lastIndexOf_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L162
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L162:
    cmp qword [rbp-48], 0
    jle .L163
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    mov rax, [rbp-48]
    add rax, 10
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_propertyPath_2__hSS__xString_String__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig III>I
    add rsp, 24
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L164
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L164:
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jm_get_2__hOS ; jsig III>I
    add rsp, 24
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L165
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L165:
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    cmp rax, 2
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L166
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    call f_Boolean__sget_TRUE ; jsig >I
    push rax
    push qword [rbp-80]
    call f_jm_equals_1__hO__xAny ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L167
.L166:
    cmp qword [g_jexc], 0
    je .L168
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L168:
.L167:
    push qword [rbp-80]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_String
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L169
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp-80]
    call f_jcast_String ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L169:
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp-80]
    call f_jcast_Number ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_doubleValue_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L163:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_extension ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L170
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    call f_Boolean__sget_TRUE ; jsig >I
    push rax
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jm_dispatch_2__hSA__xString_StringA__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_equals_1__hO ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L171
.L170:
    cmp qword [g_jexc], 0
    je .L172
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L172:
.L171:
    push qword [rbp-8]
    lea rax, [jlso_ff8b024ad42ad11d4fc2]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L173
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-8]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_d368224758b103b0bb2e]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L174
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L175
.L174:
    cmp qword [g_jexc], 0
    je .L176
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L176:
.L175:
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_indexedPath_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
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
    jz .L177
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L177:
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_scene ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jm_has_2__hOS ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L178
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_scene ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jm_get_2__hOS ; jsig III>I
    add rsp, 24
    jmp .L179
.L178:
    push 0
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
.L179:
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L180
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L180:
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp-80]
    call f_jcast_Number ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_doubleValue_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L181
.L173:
    cmp qword [g_jexc], 0
    je .L182
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L182:
.L181:
    push qword [rbp-8]
    lea rax, [jlso_bd44cb9b95969428837a]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L183
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L184
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L184:
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp-64]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Angle_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L185
.L183:
    cmp qword [g_jexc], 0
    je .L186
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L186:
.L185:
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_scene ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_GDInstruction__new_6 ; jsig IIIIII>I
    add rsp, 48
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L187
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L187:
    push qword [rbp-56]
    call f_jgetf_arguments__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_putAll_1__hO ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L188
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L188:
    push qword [rbp-8]
    push qword [rbp-56]
    call f_jm_execute_0 ; jsig I>I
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
; jstr 9ca960a7ebf9165bd54f 4 116 114 117 101
; jstr 228ba5e0f938357f38f5 3 121 101 115
; jstr e4390eb627e0ef7a50aa 1 49
f_GDExtensionExpression_Frame__m_truth_1__pS: ; jsig II>I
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
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-8]
    lea rax, [jlso_9ca960a7ebf9165bd54f]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equalsIgnoreCase_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L3
    lea rax, [jlso_228ba5e0f938357f38f5]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equalsIgnoreCase_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L3
    lea rax, [jlso_e4390eb627e0ef7a50aa]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
.L3:
    mov eax, 1
    jmp .L2
.L1:
    xor eax, eax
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
f_GDExtensionExpression_Frame__m_overlap_2__pOO__xGDGameLayer_GDGameLayer: ; jsig III>I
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
    mov rax, [rbp-16]
    cmp rax, [rbp-24]
    je .L1
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_X2_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L1
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_X2_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jle .L1
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Y2_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L1
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Y2_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jle .L1
    mov eax, 1
    jmp .L2
.L1:
    xor eax, eax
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
f_GDExtensionExpression_Frame__m_collides_2__pSS: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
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
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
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
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
    push qword [rbp+32]
    push qword [rbp-24]
    call f_jm_layers_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-48]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
.L7:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-56]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L9
    jmp .L8
.L9:
    push qword [rbp-56]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp+32]
    push qword [rbp-32]
    push qword [rbp-72]
    call f_jm_overlap_2__hOO__xGDGameLayer_GDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L12
.L11:
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
.L12:
    jmp .L7
.L8:
    push qword [rbp-40]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L14:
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
f_GDExtensionExpression_Frame__m_separate_2__pOO__xGDGameLayer_GDGameLayer: ; jsig III>I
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
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_overlap_2__hOO__xGDGameLayer_GDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig III>I
    add rsp, 24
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
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_X2_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-32], rax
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
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_X2_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-40], rax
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
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Y2_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-48], rax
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
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Y2_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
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
    push qword [rbp-32]
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L8
    mov rax, [rbp-32]
    jmp .L9
.L8:
    mov rax, [rbp-40]
.L9:
    mov [rbp-64], rax
    push qword [rbp-48]
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L10
    mov rax, [rbp-48]
    jmp .L11
.L10:
    mov rax, [rbp-56]
.L11:
    mov [rbp-72], rax
    push qword [rbp-64]
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setl al
    movzx eax, al
    mov [rbp-80], rax
    push qword [rbp-16]
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    push rax
    cmp qword [rbp-80], 0
    jz .L12
    mov rax, [rbp-64]
    jmp .L13
.L12:
    xor eax, eax
.L13:
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    push rax
    cmp qword [rbp-80], 0
    jz .L14
    xor eax, eax
    jmp .L15
.L14:
    mov rax, [rbp-72]
.L15:
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-16]
    call f_jm_getZP_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setPosition_3__hIII__xint_int_int ; jsig IIII>I
    add rsp, 32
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
    push qword [rbp-16]
    push 0
    call f_jm_updateGDObject_1__hL__xlong ; jsig II>I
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
; jstr 19a07b109be0ec7ef7d2 15 77 105 115 115 105 110 103 32 111 98 106 101 99 116 32
f_GDExtensionExpression_Frame__m_target_1__pS: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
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
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDGameLayer
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L2
    lea rax, [jlso_19a07b109be0ec7ef7d2]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jr_concat ; jsig II>I
    add rsp, 16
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
.L2:
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jcast_GDGameLayer ; jsig I>I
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
; jstr 01ae7d0ee83f7d0975e8 11 95 95 98 101 104 97 118 105 111 114 46
; jstr 270628ab0d80ee428b35 1 46
f_GDExtensionExpression_Frame__m_propertyPath_2__pSS: ; jsig III>I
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
    lea rax, [jlso_01ae7d0ee83f7d0975e8]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_270628ab0d80ee428b35]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 0088cfcb855ff3c47238 8 66 101 104 97 118 105 111 114
; jstr cf09b780270de81b3335 6 79 98 106 101 99 116
; jstr 02dee8f744e47e63772c 6 78 117 109 98 101 114
; jstr 129e89bc488590dc96ad 7 66 111 111 108 101 97 110
f_GDExtensionExpression_Frame__m_defaultValue_3__pSSS: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_0088cfcb855ff3c47238]
    shr rax, 3
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_propertyPath_2__hSS__xString_String__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig III>I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I>I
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
    push qword [rbp+40]
    lea rax, [jlso_cf09b780270de81b3335]
    shr rax, 3
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
    push qword [rbp-64]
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
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_has_2__hOS ; jsig III>I
    add rsp, 24
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    xor eax, eax
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_02dee8f744e47e63772c]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-88]
    lea rax, [rbp-80]
    push rax
    push qword [rbp-32]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    xor eax, eax
    jmp .L6
.L5:
    push qword [rbp-32]
    push 44
    push 46
    call f_String__m_replaceChar_2 ; jsig III>I
    add rsp, 24
    push rax
    call f_Double__s_parseDouble_1__hS ; jsig I>I
    add rsp, 8
.L6:
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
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
    jmp .L10
.L9:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_129e89bc488590dc96ad]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    push qword [rbp-88]
    lea rax, [rbp-80]
    push rax
    push qword [rbp-32]
    call f_Boolean__s_valueOfString_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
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
    jmp .L15
.L14:
    push qword [rbp-88]
    lea rax, [rbp-80]
    push rax
    push qword [rbp-32]
    call f_jr_lset ; jsig III>I
    add rsp, 24
.L15:
.L13:
.L10:
.L8:
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    push qword [rbp-80]
    call f_jm_set_3__hOSO ; jsig IIII>I
    add rsp, 32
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
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L17
.L3:
    cmp qword [g_jexc], 0
    je .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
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
; jstr 0088cfcb855ff3c47238 8 66 101 104 97 118 105 111 114
f_GDExtensionExpression_Frame__m_fieldPath_1__pS: ; jsig II>I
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
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_0088cfcb855ff3c47238]
    shr rax, 3
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_propertyPath_2__hSS__xString_String__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 0088cfcb855ff3c47238 8 66 101 104 97 118 105 111 114
; jstr cf09b780270de81b3335 6 79 98 106 101 99 116
f_GDExtensionExpression_Frame__m_hasBehaviorField_1__pS: ; jsig II>I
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
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_0088cfcb855ff3c47238]
    shr rax, 3
    push rax
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_cf09b780270de81b3335]
    shr rax, 3
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDGameLayer
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    lea rax, [jlso_cf09b780270de81b3335]
    shr rax, 3
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_fieldPath_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_has_2__hOS ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L1
    mov eax, 1
    jmp .L2
.L1:
    xor eax, eax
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
; jstr cf09b780270de81b3335 6 79 98 106 101 99 116
f_GDExtensionExpression_Frame__m_behaviorField_1__pS: ; jsig II>I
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
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    lea rax, [jlso_cf09b780270de81b3335]
    shr rax, 3
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_fieldPath_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_get_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 5eb445f26c7a13a09ad9 2 58 58
; jstr 89a38f5d376055a30069 2 40 41
; jstr 24008b64fab36e904c51 14 58 58 116 104 105 115 46 103 100 85 116 105 108 46
f_GDExtensionExpression_Frame__m_text_1__pS: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-16]
    call f_jm_trim_0 ; jsig I>I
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L3
    push qword [rbp+24]
    push qword [rbp-32]
    call f_jm_hasBehaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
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
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
    push qword [rbp+24]
    push qword [rbp-32]
    call f_jm_behaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-48]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_String
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jcast_String ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-40]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L7
.L2:
    cmp qword [g_jexc], 0
    je .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
.L7:
    push qword [rbp-32]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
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
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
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
    cmp qword [rbp-40], 0
    jle .L12
    mov rax, [rbp-48]
    cmp rax, [rbp-40]
    jle .L12
    push qword [rbp-32]
    lea rax, [jlso_89a38f5d376055a30069]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp-32]
    push 40
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    sub rax, 2
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L12
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 0
    push qword [rbp-40]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDGameLayer
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp-32]
    push 32
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    test rax, rax
    jge .L12
    push qword [rbp-32]
    push 43
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    test rax, rax
    jge .L12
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
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-32]
    lea rax, [jlso_24008b64fab36e904c51]
    shr rax, 3
    push rax
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_replace_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_property_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L14
.L11:
    cmp qword [g_jexc], 0
    je .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
.L14:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-16]
    call f_GDInstructionOperands__m_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 5eb445f26c7a13a09ad9 2 58 58
; jstr d2422d5bd0787fd27c6b 11 80 108 97 121 105 110 103 67 97 114 100
; jstr 0088cfcb855ff3c47238 8 66 101 104 97 118 105 111 114
; jstr 4983bcc9659f99112f61 5 86 97 108 117 101
; jstr ab802ded732569a8a332 7 83 117 105 116 101 73 100
; jstr d0f755131205d35b7b1a 2 73 100
; jstr 6dbe68075a3e994adab5 8 77 97 120 83 112 101 101 100
; jstr 921ef2aa4b258e47ddb2 8 80 114 111 112 101 114 116 121
; jstr 05dcb25e648069dd2f1a 2 95 95
; jstr a750da6c93b42332d267 6 71 68 78 111 100 101
f_GDExtensionExpression_Frame__m_property_1__pS: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    push 46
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
    push qword [rbp-16]
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-32], rax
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
    mov rax, [rbp-24]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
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
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    push qword [rbp-40]
    call f_jm_getOrDefault_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    push qword [rbp+24]
    push qword [rbp-16]
    push 0
    push qword [rbp-24]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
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
    push qword [rbp-16]
    mov rax, [rbp-32]
    add rax, 2
    movsxd rax, eax
    push rax
    push qword [rbp-16]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    sub rax, 2
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp-8]
    lea rax, [jlso_d2422d5bd0787fd27c6b]
    shr rax, 3
    push rax
    push qword [rbp-56]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L10
    lea rax, [jlso_0088cfcb855ff3c47238]
    shr rax, 3
    push rax
    push qword [rbp-40]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    lea rax, [jlso_d2422d5bd0787fd27c6b]
    shr rax, 3
    push rax
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_behaviorType ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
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
    lea rax, [jlso_4983bcc9659f99112f61]
    shr rax, 3
    push rax
    push qword [rbp-72]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L14
    lea rax, [jlso_ab802ded732569a8a332]
    shr rax, 3
    push rax
    push qword [rbp-72]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L14
    lea rax, [jlso_d0f755131205d35b7b1a]
    shr rax, 3
    push rax
    push qword [rbp-72]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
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
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-64]
    push qword [rbp-56]
    call f_jm_cardId_2__hOS__xGDGameLayer_String ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp-72]
    call f_GDInstructionOperands__s_cardNumber_2__hDS__xdouble_String ; jsig II>I
    add rsp, 16
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L15
.L11:
    cmp qword [g_jexc], 0
    je .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
.L15:
    jmp .L17
.L7:
    cmp qword [g_jexc], 0
    je .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
.L17:
    push qword [rbp-8]
    push qword [rbp-72]
    lea rax, [jlso_6dbe68075a3e994adab5]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L19
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_platforms__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jm_maximumSpeed_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L20
.L19:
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
    push qword [rbp-72]
    lea rax, [jlso_921ef2aa4b258e47ddb2]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L22
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-56]
    push qword [rbp-72]
    push 8
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_propertyPath_2__hSS__xString_String__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_get_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L23
.L22:
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
.L23:
    lea rax, [jlso_0088cfcb855ff3c47238]
    shr rax, 3
    push rax
    push qword [rbp-40]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L25
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_behaviorType ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L25
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_behaviorType ; jsig I>I
    add rsp, 8
    jmp .L26
.L25:
    mov rax, [rbp-56]
.L26:
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_extension ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_05dcb25e648069dd2f1a]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-80]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_05dcb25e648069dd2f1a]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-72]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_a750da6c93b42332d267]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_registry ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_extensionNode_2__hSO ; jsig III>I
    add rsp, 24
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-88]
    push 3
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-96]
    push 0
    mov rax, [rbp+24]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-96]
    push 1
    mov rax, [rbp-64]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-96]
    push 2
    mov rax, [rbp-56]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-96]
    push rax
    push 3
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    push 3
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    push 3
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_processExtensionParams_4__hAAAA__xAnyA_intA_longA_floatA ; jsig IIIII>I
    add rsp, 40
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
    push qword [rbp-8]
    push qword [rbp-88]
    call f_jm_getReturnValue_0 ; jsig I>I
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
; jstr 24008b64fab36e904c51 14 58 58 116 104 105 115 46 103 100 85 116 105 108 46
; jstr 5eb445f26c7a13a09ad9 2 58 58
; jstr 99cb2c482234520f49e0 12 116 104 105 115 46 103 100 85 116 105 108 46
; jstr d41d8cd98f00b204e980 0
; jstr 5e7aaa5e144ca9a89adc 13 80 108 97 121 105 110 103 67 97 114 100 58 58
; jstr 3103c167c6f0ee7bf489 12 73 110 118 101 110 116 111 114 105 101 115 91
; jstr 47a13286b3c3d175e42d 6 114 111 117 110 100 40
; jstr bd89b0f8193f8c54fe2f 1 41
; jstr 65c763a1f4455d9853df 19 82 97 110 100 111 109 70 108 111 97 116 73 110 82 97 110 103 101 40
; jstr 13edf26cbccaba686359 1 44
; jstr c9f399a865d68095f115 4 109 97 120 40
; jstr 89a38f5d376055a30069 2 40 41
f_GDExtensionExpression_Frame__m_number_1__pS: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_24008b64fab36e904c51]
    shr rax, 3
    push rax
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_replace_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_99cb2c482234520f49e0]
    shr rax, 3
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jm_replace_2__hSS ; jsig III>I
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
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_5e7aaa5e144ca9a89adc]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-24]
    call f_GDInstructionOperands__m_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L3
.L2:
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
    push qword [rbp+24]
    push qword [rbp-24]
    call f_jm_hasBehaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp+24]
    push qword [rbp-24]
    call f_jm_behaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Number
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    mov eax, 1
    jmp .L7
.L6:
    xor eax, eax
.L7:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-24]
    call f_jm_behaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_Number ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_doubleValue_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L8
.L5:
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
    push qword [rbp-24]
    lea rax, [jlso_3103c167c6f0ee7bf489]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp+24]
    push qword [rbp-24]
    call f_jm_structurePath_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__m_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L11
.L10:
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
    push qword [rbp-24]
    lea rax, [jlso_47a13286b3c3d175e42d]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L14
    push qword [rbp-24]
    lea rax, [jlso_bd89b0f8193f8c54fe2f]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L14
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
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-24]
    push 6
    push qword [rbp-24]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L16
.L13:
    cmp qword [g_jexc], 0
    je .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
.L16:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_65c763a1f4455d9853df]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L19
    push qword [rbp-24]
    lea rax, [jlso_bd89b0f8193f8c54fe2f]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L19
    mov eax, 1
    jmp .L20
.L19:
    xor eax, eax
.L20:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L18
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    push qword [rbp-24]
    push 19
    push qword [rbp-24]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp-40]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_util ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-40]
    push 0
    push qword [rbp-48]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-40]
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_RandomFloatInRange_2__hDD__xdouble_double ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L23
.L18:
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
.L23:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_c9f399a865d68095f115]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L26
    push qword [rbp-24]
    lea rax, [jlso_bd89b0f8193f8c54fe2f]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L26
    mov eax, 1
    jmp .L27
.L26:
    xor eax, eax
.L27:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L25
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    push qword [rbp-24]
    push 4
    push qword [rbp-24]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-40]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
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
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-40]
    push 0
    push qword [rbp-48]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-40]
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L30
.L25:
    cmp qword [g_jexc], 0
    je .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L31:
.L30:
    push qword [rbp-24]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-32], rax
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
    push qword [rbp-8]
    cmp qword [rbp-32], 0
    jle .L34
    push qword [rbp-24]
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    cmp rax, [rbp-32]
    jle .L34
    push qword [rbp+24]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    push qword [rbp-32]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDGameLayer
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
    push qword [rbp-24]
    lea rax, [jlso_89a38f5d376055a30069]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
    push qword [rbp-24]
    push 40
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    sub rax, 2
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L34
    push qword [rbp-24]
    push 42
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    test rax, rax
    jge .L34
    push qword [rbp-24]
    push 47
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    test rax, rax
    jge .L34
    push qword [rbp-24]
    push 43
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    test rax, rax
    jge .L34
    push qword [rbp-24]
    push 45
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    test rax, rax
    jge .L34
    mov eax, 1
    jmp .L35
.L34:
    xor eax, eax
.L35:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L33
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-24]
    call f_jm_property_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_Number ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_doubleValue_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L36
.L33:
    cmp qword [g_jexc], 0
    je .L37
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L37:
.L36:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-24]
    call f_GDInstructionOperands__m_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDExtensionExpression_Frame__m_paintColor_3__pOSI__xGDPrimitiveDrawing_String_int: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp-24]
    push 59
    call f_String__m_indexOfChar_1 ; jsig II>I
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
    push qword [rbp-24]
    push 59
    call f_String__m_lastIndexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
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
    push 0
    push qword [rbp-40]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_Integer__s_parseInt_1__hS ; jsig I>I
    add rsp, 8
    imul rax, rax, 65536
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-48]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_Integer__s_parseInt_1__hS ; jsig I>I
    add rsp, 8
    imul rax, rax, 256
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_Integer__s_parseInt_1__hS ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-56], rax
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
    call f_BasicColorFactory__s_getInstance_0 ; jsig >I
    push rax
    push qword [rbp-32]
    push 24
    call f_jishl ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-56]
    call f_jm_createInstanceA_2__hII__xint_int ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_addFillColor_1__hO ; jsig II>I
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
; jstr dca99ab4124a20fccdec 11 70 105 108 108 79 112 97 99 105 116 121
; jstr 6750a1f6c642e3105472 14 79 117 116 108 105 110 101 79 112 97 99 105 116 121
; jstr 97967abb9ea5ec1b4bc2 11 79 117 116 108 105 110 101 83 105 122 101
; jstr 64177723ecc3ce342964 9 70 105 108 108 67 111 108 111 114
; jstr 00e6b46a8eb3014ab29a 12 79 117 116 108 105 110 101 67 111 108 111 114
; jstr 385a4ae912c2186c4015 9 82 101 99 116 97 110 103 108 101
; jstr f0031df98c5cd49f7222 6 67 105 114 99 108 101
; jstr d0694833b04c01120a8b 18 80 114 105 109 105 116 105 118 101 32 100 114 97 119 105 110 103 32
f_GDExtensionExpression_Frame__m_draw_2__pSA__xString_StringA: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_primitiveDrawing__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jcast_GDPrimitiveDrawing ; jsig I>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
.L2:
    push qword [rbp-16]
    call f_jr_unnull ; jsig I>I
    add rsp, 8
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
    push qword [rbp-48]
    lea rax, [jlso_dca99ab4124a20fccdec]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp+32]
    push qword [rbp+32]
    push qword [rbp-24]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_GDExtensionExpression_Frame__uset_opacity ; jsig II>I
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
    jmp .L7
.L5:
    push qword [rbp-48]
    lea rax, [jlso_6750a1f6c642e3105472]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp+32]
    push qword [rbp+32]
    push qword [rbp-24]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_GDExtensionExpression_Frame__uset_outlineOpacity ; jsig II>I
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
    jmp .L10
.L8:
    push qword [rbp-48]
    lea rax, [jlso_97967abb9ea5ec1b4bc2]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    push qword [rbp+32]
    push qword [rbp+32]
    push qword [rbp-24]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_GDExtensionExpression_Frame__uset_outlineWidth ; jsig II>I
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L13
.L11:
    push qword [rbp-48]
    lea rax, [jlso_64177723ecc3ce342964]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L14
    push qword [rbp+32]
    push qword [rbp+32]
    push qword [rbp-24]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_color_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_GDExtensionExpression_Frame__uset_fillColor ; jsig II>I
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L16
.L14:
    push qword [rbp-48]
    lea rax, [jlso_00e6b46a8eb3014ab29a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L17
    push qword [rbp+32]
    push qword [rbp+32]
    push qword [rbp-24]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_color_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_GDExtensionExpression_Frame__uset_outlineColor ; jsig II>I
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L19
.L17:
    push qword [rbp-48]
    lea rax, [jlso_385a4ae912c2186c4015]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L20
    push qword [rbp+32]
    push qword [rbp-24]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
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
    push qword [rbp+32]
    push qword [rbp-24]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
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
    push qword [rbp+32]
    push qword [rbp-24]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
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
    push qword [rbp+32]
    push qword [rbp-24]
    push 4
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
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
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_outlineWidth ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    cmp qword [rbp-88], 0
    jle .L25
    push qword [rbp+32]
    push qword [rbp-32]
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_outlineColor ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_outlineOpacity ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_paintColor_3__hOSI__xGDPrimitiveDrawing_String_int__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig IIII>I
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
    push qword [rbp-32]
    push qword [rbp-56]
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_addFillRectangle_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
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
.L25:
    push qword [rbp+32]
    push qword [rbp-32]
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_fillColor ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_opacity ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_paintColor_3__hOSI__xGDPrimitiveDrawing_String_int__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig IIII>I
    add rsp, 32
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
    push qword [rbp-32]
    mov rax, [rbp-56]
    add rax, [rbp-88]
    movsxd rax, eax
    push rax
    mov rax, [rbp-64]
    add rax, [rbp-88]
    movsxd rax, eax
    push rax
    mov rax, [rbp-72]
    sub rax, [rbp-88]
    movsxd rax, eax
    push rax
    mov rax, [rbp-80]
    sub rax, [rbp-88]
    movsxd rax, eax
    push rax
    call f_jm_addFillRectangle_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L30
.L20:
    push qword [rbp-48]
    lea rax, [jlso_f0031df98c5cd49f7222]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L31
    push qword [rbp+32]
    push qword [rbp-24]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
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
    push qword [rbp+32]
    push qword [rbp-24]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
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
    push qword [rbp+32]
    push qword [rbp-24]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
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
    push qword [rbp+32]
    push qword [rbp-32]
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_fillColor ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDExtensionExpression_Frame__uget_opacity ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_paintColor_3__hOSI__xGDPrimitiveDrawing_String_int__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig IIII>I
    add rsp, 32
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
    xor eax, eax
    sub rax, [rbp-72]
    movsxd rax, eax
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L36:
    cmp qword [rbp-88], 0
    jnz .L38
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L38:
    mov qword [rbp-88], 0
    mov rax, [rbp-80]
    cmp rax, [rbp-72]
    jle .L39
    jmp .L37
.L39:
    mov rax, [rbp-72]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-72]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-80]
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
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_sqrt_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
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
    push qword [rbp-32]
    mov rax, [rbp-56]
    sub rax, [rbp-96]
    movsxd rax, eax
    push rax
    mov rax, [rbp-64]
    add rax, [rbp-80]
    movsxd rax, eax
    push rax
    mov rax, [rbp-56]
    add rax, [rbp-96]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    mov rax, [rbp-64]
    add rax, [rbp-80]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_addFillRectangle_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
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
    jmp .L36
.L37:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L42
.L31:
    lea rax, [jlso_d0694833b04c01120a8b]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_UnsupportedOperationException__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I>I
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
.L42:
.L30:
.L19:
.L16:
.L13:
.L10:
.L7:
    jmp .L3
    jmp .L2
.L3:
    push qword [rbp-40]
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
; jstr 5eb445f26c7a13a09ad9 2 58 58
; jstr 24008b64fab36e904c51 14 58 58 116 104 105 115 46 103 100 85 116 105 108 46
f_GDExtensionExpression_Frame__m_color_1__pS: ; jsig II>I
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
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+24]
    push qword [rbp-16]
    lea rax, [jlso_24008b64fab36e904c51]
    shr rax, 3
    push rax
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_replace_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_property_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    jmp .L2
.L1:
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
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
; jstr b3b51a5d5cf39b711bf0 35 80 108 97 121 105 110 103 67 97 114 100 58 58 80 108 97 121 105 110 103 67 97 114 100 58 58 83 101 116 67 97 114 100 73 100
; jstr 1b612cde55e82d6a80ee 42 84 119 101 101 110 58 58 84 119 101 101 110 66 101 104 97 118 105 111 114 58 58 65 100 100 79 98 106 101 99 116 87 105 100 116 104 84 119 101 101 110 50
; jstr 073c3154ccd4a2ce3636 43 84 119 101 101 110 58 58 84 119 101 101 110 66 101 104 97 118 105 111 114 58 58 65 100 100 79 98 106 101 99 116 72 101 105 103 104 116 84 119 101 101 110 50
; jstr 054a51040d3a3a38d153 11 87 105 100 116 104 84 119 101 101 110 50
; jstr b77a2a55554be4007670 23 84 101 120 116 79 98 106 101 99 116 58 58 67 104 97 110 103 101 67 111 108 111 114
; jstr 15d688f776fc83ce0e2d 22 84 101 120 116 79 98 106 101 99 116 58 58 83 104 111 119 83 104 97 100 111 119
; jstr 228ba5e0f938357f38f5 3 121 101 115
; jstr 5daa8d1eff566882451d 22 84 101 120 116 79 98 106 101 99 116 58 58 83 101 116 79 117 116 108 105 110 101
; jstr babecbfccf182204e622 21 84 101 120 116 79 98 106 101 99 116 58 58 83 101 116 83 104 97 100 111 119
; jstr f2a3d811a7462e95dfd4 29 84 101 120 116 79 98 106 101 99 116 58 58 84 101 120 116 58 58 83 101 116 70 111 110 116 83 105 122 101
; jstr 4817760fbe5ba247ee9e 18 84 101 120 116 79 98 106 101 99 116 58 58 83 116 114 105 110 103
; jstr 737b90d3e23fc1f9df7c 1 43
; jstr 0a9765f4d771b607be3d 26 84 105 108 101 100 83 112 114 105 116 101 79 98 106 101 99 116 58 58 79 112 97 99 105 116 121
; jstr 800ab2e6ff5d124ad4cf 4 83 101 116 88
; jstr e494412f006bcdcb733f 4 83 101 116 89
; jstr 2375c9a69df7d70b4dbb 7 77 101 116 116 114 101 88
; jstr 08b06ec676d04cf9b0ab 7 77 101 116 116 114 101 89
; jstr 3e5b3a17816eda3b11f4 7 79 112 97 99 105 116 121
; jstr 7b3b2247c3f101030c3c 17 82 111 116 97 116 101 84 111 119 97 114 100 65 110 103 108 101
; jstr e53f8f47a23b09c64b9e 8 83 101 116 65 110 103 108 101
; jstr 6b09be45ed9fcee8af2a 22 65 100 100 70 111 114 99 101 84 111 119 97 114 100 80 111 115 105 116 105 111 110
; jstr 7d6a75c144ca6ad6ab02 20 82 111 116 97 116 101 84 111 119 97 114 100 80 111 115 105 116 105 111 110
; jstr 57d1b451a011560a6b9c 10 65 100 100 70 111 114 99 101 65 76
; jstr 21cda9ef5e73758adde8 11 67 108 101 97 114 70 111 114 99 101 115
; jstr 09346a84e4e8684e79c4 7 65 114 114 101 116 101 114
; jstr 2fa6d97344064d9133c8 17 83 101 116 78 117 109 98 101 114 86 97 114 105 97 98 108 101
; jstr cf09b780270de81b3335 6 79 98 106 101 99 116
; jstr 9c3d6fdc58c94ebbfbcd 18 83 101 116 66 111 111 108 101 97 110 86 97 114 105 97 98 108 101
; jstr 33f651fd5f739b9bb0f6 17 83 101 116 83 116 114 105 110 103 86 97 114 105 97 98 108 101
; jstr f83ba479f0a70ee12b70 1 61
; jstr d41d8cd98f00b204e980 0
; jstr fe73a14e460d224716b6 9 80 108 97 121 83 111 117 110 100
; jstr 562ac32ae0760e805f6e 23 83 99 101 110 101 86 97 114 105 97 98 108 101 80 117 115 104 78 117 109 98 101 114
; jstr fb9d5f8d8d834ab5c4a1 21 83 99 101 110 101 86 97 114 105 97 98 108 101 82 101 109 111 118 101 65 116
; jstr 87c999a002b320d31aa7 22 71 108 111 98 97 108 86 97 114 105 97 98 108 101 82 101 109 111 118 101 65 116
; jstr 019c2be0183a13323ae7 24 71 108 111 98 97 108 86 97 114 105 97 98 108 101 80 117 115 104 83 116 114 105 110 103
; jstr c28101f1acd767f74a41 26 80 117 115 104 83 116 114 105 110 103 84 111 79 98 106 101 99 116 86 97 114 105 97 98 108 101
; jstr 4bdba0d4905a7c2b3e50 22 67 111 112 121 86 97 114 105 97 98 108 101 84 111 65 114 103 117 109 101 110 116
; jstr 6998c2fa33b6c6b4654a 23 67 111 112 121 86 97 114 105 97 98 108 101 84 111 65 114 103 117 109 101 110 116 50
; jstr d549826baace0dccfa61 22 67 111 112 121 65 114 103 117 109 101 110 116 84 111 86 97 114 105 97 98 108 101
; jstr a9791a9f08ad9e88f5a0 23 67 111 112 121 65 114 103 117 109 101 110 116 84 111 86 97 114 105 97 98 108 101 50
; jstr 3fe6e62e5360c8013321 9 83 101 116 90 79 114 100 101 114
; jstr b57ea095bef0820b7190 19 86 97 114 105 97 98 108 101 82 101 109 111 118 101 67 104 105 108 100
; jstr 4b20d7c8b668a51e0d47 10 82 101 115 101 116 84 105 109 101 114
; jstr 628e03c3f1fae11dd712 11 82 101 109 111 118 101 84 105 109 101 114
; jstr 647327d7ab9744fa89be 12 77 111 100 86 97 114 71 108 111 98 97 108
; jstr e315186aa5a44ad07d0e 15 77 111 100 86 97 114 71 108 111 98 97 108 84 120 116
; jstr 70159c405eb49ce92abb 26 83 101 116 71 108 111 98 97 108 86 97 114 105 97 98 108 101 65 115 66 111 111 108 101 97 110
; jstr 2eb3f00dd04285d07ef1 16 82 101 115 101 116 79 98 106 101 99 116 84 105 109 101 114
; jstr bf5ecdd538aa5e3b55db 17 82 101 109 111 118 101 79 98 106 101 99 116 84 105 109 101 114
; jstr 84e94f553969f76920bb 16 83 101 116 82 101 116 117 114 110 66 111 111 108 101 97 110
; jstr 101fd5defa9a947bf4b8 15 83 101 116 82 101 116 117 114 110 83 116 114 105 110 103
; jstr 6824f0e1d2895e8800ea 12 69 110 97 98 108 101 69 102 102 101 99 116
; jstr 12d1c47baf2db270658d 24 83 101 116 69 102 102 101 99 116 83 116 114 105 110 103 80 97 114 97 109 101 116 101 114
; jstr fb2cef35f352ded2b000 25 83 101 116 83 99 101 110 101 86 97 114 105 97 98 108 101 65 115 66 111 111 108 101 97 110
; jstr 1a74a86b468ebe0e2837 6 67 114 101 97 116 101
; jstr b6a502973f54c94607fd 24 78 111 32 99 114 101 97 116 105 111 110 32 98 105 110 100 105 110 103 32 102 111 114 32
; jstr ee084ebc7dde5788db2b 11 67 104 97 110 103 101 87 105 100 116 104
; jstr c61c76ab28af473cac76 12 67 104 97 110 103 101 72 101 105 103 104 116
; jstr 9286618fe0b2c104a3fb 1 32
; jstr c4e50c49ffe8a0dad2db 6 68 101 108 101 116 101
; jstr 0088cfcb855ff3c47238 8 66 101 104 97 118 105 111 114
; jstr a653ed12f0bcfa634e98 40 84 111 112 68 111 119 110 77 111 118 101 109 101 110 116 66 101 104 97 118 105 111 114 58 58 83 105 109 117 108 97 116 101 76 101 102 116 75 101 121
; jstr ec00d5cfb19b01dd8f1a 41 84 111 112 68 111 119 110 77 111 118 101 109 101 110 116 66 101 104 97 118 105 111 114 58 58 83 105 109 117 108 97 116 101 82 105 103 104 116 75 101 121
; jstr 61a88e1fc523e801a92d 38 84 111 112 68 111 119 110 77 111 118 101 109 101 110 116 66 101 104 97 118 105 111 114 58 58 83 105 109 117 108 97 116 101 85 112 75 101 121
; jstr 6f051d193814776d5b2a 40 84 111 112 68 111 119 110 77 111 118 101 109 101 110 116 66 101 104 97 118 105 111 114 58 58 83 105 109 117 108 97 116 101 68 111 119 110 75 101 121
; jstr 05e5fcd9b486d7ab83eb 10 58 58 83 105 109 117 108 97 116 101
; jstr f25ad75d4bbaa7445001 34 80 108 97 116 102 111 114 109 66 101 104 97 118 105 111 114 58 58 83 105 109 117 108 97 116 101 82 105 103 104 116 75 101 121
; jstr 54949d201857288128d0 33 80 108 97 116 102 111 114 109 66 101 104 97 118 105 111 114 58 58 83 105 109 117 108 97 116 101 76 101 102 116 75 101 121
; jstr d0b448f3321295eca6e3 8 82 105 103 104 116 75 101 121
; jstr f8241dd6e8e5f7836553 5 82 105 103 104 116
; jstr 6861eefc7e645ef24ca7 4 76 101 102 116
; jstr dcabb2f817a7850e74cd 26 80 108 97 116 102 111 114 109 66 101 104 97 118 105 111 114 58 58 77 97 120 83 112 101 101 100
; jstr 6afad8def38820439c9c 39 80 108 97 116 102 111 114 109 66 101 104 97 118 105 111 114 58 58 73 103 110 111 114 101 68 101 102 97 117 108 116 67 111 110 116 114 111 108 115
; jstr db5be27494e2b6fb7a8c 36 80 108 97 116 102 111 114 109 66 101 104 97 118 105 111 114 58 58 67 104 97 110 103 101 80 108 97 116 102 111 114 109 84 121 112 101
; jstr 4a59f20757dda51ec277 8 74 117 109 112 116 104 114 117
; jstr d4aebf13cbf7e8e6e9f6 24 83 101 116 66 111 111 108 101 97 110 79 98 106 101 99 116 86 97 114 105 97 98 108 101
; jstr 9cd14272bf9844536d57 26 83 101 116 79 98 106 101 99 116 86 97 114 105 97 98 108 101 65 115 66 111 111 108 101 97 110
; jstr 7d7926a3a2cec281bd0b 19 83 101 112 97 114 97 116 101 70 114 111 109 79 98 106 101 99 116 115
; jstr 6075da03f393f96624b1 23 83 101 116 83 116 114 105 110 103 79 98 106 101 99 116 86 97 114 105 97 98 108 101
; jstr c5dfdad8c4980fd5194c 23 83 101 116 78 117 109 98 101 114 79 98 106 101 99 116 86 97 114 105 97 98 108 101
; jstr c61bda1e76f6d60ab641 11 77 111 100 86 97 114 79 98 106 101 116
; jstr 62c7e3957324abe8ff1c 18 80 114 105 109 105 116 105 118 101 68 114 97 119 105 110 103 58 58
; jstr d3a30ff9e5c7d2afa951 6 77 111 110 116 114 101
; jstr 51f37cc46d0ce9bf664a 5 67 97 99 104 101
; jstr 545817db22b07e45f6d7 4 83 104 111 119
; jstr 951d6c0151f8c1a47df3 4 72 105 100 101
; jstr 5eb445f26c7a13a09ad9 2 58 58
; jstr 6c020cb3be6925c6efa6 11 83 101 116 80 114 111 112 101 114 116 121
; jstr 05dcb25e648069dd2f1a 2 95 95
; jstr a750da6c93b42332d267 6 71 68 78 111 100 101
; jstr 166705714e8ea853b922 17 69 120 116 101 110 115 105 111 110 32 97 99 116 105 111 110 32
f_GDExtensionExpression_Frame__m_action_3__pSZA__xString_boolean_StringA: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_receiverDeleted ; jsig I>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
.L2:
    push qword [rbp-16]
    call f_jr_unnull ; jsig I>I
    add rsp, 8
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
    xor eax, eax
    mov [rbp-56], rax
    push 0
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-48]
    lea rax, [jlso_b3b51a5d5cf39b711bf0]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp+40]
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_getOrDefault_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_setCardId_3__hOSD ; jsig IIII>I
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
    jmp .L7
.L5:
    push qword [rbp-48]
    lea rax, [jlso_1b612cde55e82d6a80ee]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L9
    push qword [rbp-48]
    lea rax, [jlso_073c3154ccd4a2ce3636]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
.L9:
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_tweens__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    lea rax, [jlso_054a51040d3a3a38d153]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 4
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sceneTime_0 ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 1000
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 5
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2l ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 6
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_truth_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_startSize_8__hOSZDSLLZ ; jsig IIIIIIIII>I
    add rsp, 72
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L11
.L8:
    push qword [rbp-48]
    lea rax, [jlso_b77a2a55554be4007670]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_textStyle_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDRichText__s_rgb_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_color__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig II>I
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L14
.L12:
    push qword [rbp-48]
    lea rax, [jlso_15d688f776fc83ce0e2d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L15
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_textStyle_0 ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_228ba5e0f938357f38f5]
    shr rax, 3
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L18
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_Boolean__s_parseBoolean_1__hS ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L16
.L18:
    mov eax, 1
    jmp .L17
.L16:
    xor eax, eax
.L17:
    push rax
    call f_jsetf_shadow__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig II>I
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L20
.L15:
    push qword [rbp-48]
    lea rax, [jlso_5daa8d1eff566882451d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L21
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_textStyle_0 ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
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
    push qword [rbp-72]
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDRichText__s_rgb_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_outline__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig II>I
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
    push qword [rbp-72]
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_outlineWidth__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig II>I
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L25
.L21:
    push qword [rbp-48]
    lea rax, [jlso_babecbfccf182204e622]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L26
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_textStyle_0 ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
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
    push qword [rbp-72]
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDRichText__s_rgb_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_shadowColor__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig II>I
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
    push qword [rbp-72]
    push qword [rbp+40]
    push qword [rbp-32]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_distance__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig II>I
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
    push qword [rbp-72]
    push qword [rbp+40]
    push qword [rbp-32]
    push 4
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_direction__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig II>I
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L31
.L26:
    push qword [rbp-48]
    lea rax, [jlso_f2a3d811a7462e95dfd4]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L32
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_textStyle_0 ; jsig I>I
    add rsp, 8
    push rax
    push 1
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_size__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig II>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L34
.L32:
    push qword [rbp-48]
    lea rax, [jlso_4817760fbe5ba247ee9e]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L35
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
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
    jz .L36
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L36:
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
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
    lea rax, [jlso_737b90d3e23fc1f9df7c]
    shr rax, 3
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L38
    push qword [rbp-72]
    call f_jm_Text_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    jmp .L39
.L38:
    mov rax, [rbp-88]
.L39:
    push rax
    call f_jm_setText_1__hS__xString ; jsig II>I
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L41
.L35:
    push qword [rbp-48]
    lea rax, [jlso_0a9765f4d771b607be3d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L43
    push qword [rbp-48]
    lea rax, [jlso_800ab2e6ff5d124ad4cf]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L43
    push qword [rbp-48]
    lea rax, [jlso_e494412f006bcdcb733f]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L42
.L43:
    push qword [rbp-16]
    lea rax, [jlso_800ab2e6ff5d124ad4cf]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L44
    lea rax, [jlso_2375c9a69df7d70b4dbb]
    shr rax, 3
    jmp .L45
.L44:
    push qword [rbp-16]
    lea rax, [jlso_e494412f006bcdcb733f]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L46
    lea rax, [jlso_08b06ec676d04cf9b0ab]
    shr rax, 3
    jmp .L47
.L46:
    push qword [rbp-16]
    lea rax, [jlso_0a9765f4d771b607be3d]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L48
    lea rax, [jlso_3e5b3a17816eda3b11f4]
    shr rax, 3
    jmp .L49
.L48:
    mov rax, [rbp-16]
.L49:
.L47:
.L45:
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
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
    push qword [rbp-32]
    push qword [rbp-32]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_Arrays__s_copyOf_2__hAI__xStringA_int ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L51
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L51:
    push qword [rbp-8]
    push qword [rbp-16]
    lea rax, [jlso_800ab2e6ff5d124ad4cf]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L55
    push qword [rbp-16]
    lea rax, [jlso_e494412f006bcdcb733f]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L53
.L55:
    mov eax, 1
    jmp .L54
.L53:
    xor eax, eax
.L54:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L52
    push qword [rbp-88]
    push 2
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_strOfDouble ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    jmp .L57
.L52:
    cmp qword [g_jexc], 0
    je .L58
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L58:
.L57:
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_scene ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    push 0
    push qword [rbp-88]
    call f_GDInstruction__new_6 ; jsig IIIIII>I
    add rsp, 48
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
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
    push qword [rbp-104]
    call f_jgetf_arguments__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_putAll_1__hO ; jsig II>I
    add rsp, 16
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
    push qword [rbp-104]
    call f_jm_execute_0 ; jsig I>I
    add rsp, 8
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L62
.L42:
    push qword [rbp-48]
    lea rax, [jlso_7b3b2247c3f101030c3c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L63
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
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
    jz .L64
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L64:
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-72]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Angle_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 4645040803167600640 ; 360.0
    push rax
    call f_Math__s_IEEEremainder_2__hDD ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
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
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L66
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L66:
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-96]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L67
    jne .L67
    mov rax, 180
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L68
.L67:
    mov rax, [rbp-96]
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_TimeDelta_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
.L68:
    mov [rbp-104], rax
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
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_eventForces__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    mov rax, [rbp-104]
    btc rax, 63
    push rax
    push qword [rbp-104]
    push qword [rbp-88]
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_rotate_2__hOD__xGDGameLayer_double ; jsig III>I
    add rsp, 24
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L71
.L63:
    push qword [rbp-48]
    lea rax, [jlso_e53f8f47a23b09c64b9e]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L72
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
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
    jz .L73
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L73:
    push qword [rbp-72]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsx rax, ax
    push rax
    push qword [rbp-72]
    call f_jm_setAngle_2__hIO__xshort_GDGameLayer ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L74
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L74:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L75
.L72:
    push qword [rbp-48]
    lea rax, [jlso_6b09be45ed9fcee8af2a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L77
    push qword [rbp-48]
    lea rax, [jlso_7d6a75c144ca6ad6ab02]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L76
.L77:
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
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
    jz .L78
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L78:
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-72]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_CenterX_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L79
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L79:
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-72]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_CenterY_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L80
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L80:
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L81
    jne .L81
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-96]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L81
    jne .L81
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L81:
    push qword [rbp-96]
    push qword [rbp-88]
    call f_Math__s_atan2_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_toDegrees_1 ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L82
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L82:
    push qword [rbp-8]
    lea rax, [jlso_6b09be45ed9fcee8af2a]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L83
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_eventForces__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    push qword [rbp-104]
    push qword [rbp+40]
    push qword [rbp-32]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_add_3__hODD__xGDGameLayer_double_double ; jsig IIII>I
    add rsp, 32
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
    jmp .L85
.L83:
    cmp qword [g_jexc], 0
    je .L86
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L87
.L86:
    push qword [rbp-72]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Angle_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L88
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L88:
    push qword [rbp+40]
    push qword [rbp-32]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov [rbp-120], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L89
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L89:
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-120]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L90
    jne .L90
    mov rax, 180
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L91
.L90:
    mov rax, [rbp-120]
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_TimeDelta_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
.L91:
    mov [rbp-128], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L92
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L92:
    mov rax, [rbp-104]
    mov rcx, [rbp-112]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 360
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_IEEEremainder_2__hDD ; jsig II>I
    add rsp, 16
    mov [rbp-136], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L93
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L93:
    push qword [rbp-72]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-112]
    push rax
    mov rax, [rbp-128]
    btc rax, 63
    push rax
    push qword [rbp-128]
    push qword [rbp-136]
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsx rax, ax
    push rax
    push qword [rbp-72]
    call f_jm_setAngle_2__hIO__xshort_GDGameLayer ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L94
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L94:
.L87:
.L85:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L95
.L76:
    push qword [rbp-48]
    lea rax, [jlso_57d1b451a011560a6b9c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L96
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_eventForces__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_add_3__hODD ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L97
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L97:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L98
.L96:
    push qword [rbp-48]
    lea rax, [jlso_21cda9ef5e73758adde8]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L100
    push qword [rbp-48]
    lea rax, [jlso_09346a84e4e8684e79c4]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L99
.L100:
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_eventForces__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_stop_1__hO ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L101
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L101:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L102
.L99:
    push qword [rbp-48]
    lea rax, [jlso_2fa6d97344064d9133c8]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L103
    push qword [rbp-8]
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_hasBehaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L104
    push qword [rbp+40]
    push qword [rbp+40]
    lea rax, [jlso_cf09b780270de81b3335]
    shr rax, 3
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_fieldPath_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_assign_4__hOSSS__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L105
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L105:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L106
.L104:
    cmp qword [g_jexc], 0
    je .L107
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L107:
.L106:
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_assign_3__hSSS__xString_String_String ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L108
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L108:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L109
.L103:
    push qword [rbp-48]
    lea rax, [jlso_9c3d6fdc58c94ebbfbcd]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L110
    push qword [rbp-8]
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_hasBehaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L111
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    lea rax, [jlso_cf09b780270de81b3335]
    shr rax, 3
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_fieldPath_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_truth_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_Boolean__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_set_3__hOSO ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L112
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L112:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L113
.L111:
    cmp qword [g_jexc], 0
    je .L114
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L114:
.L113:
    jmp .L3
    jmp .L115
.L110:
    push qword [rbp-48]
    lea rax, [jlso_33f651fd5f739b9bb0f6]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L116
    push qword [rbp-8]
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_hasBehaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L118
    lea rax, [jlso_f83ba479f0a70ee12b70]
    shr rax, 3
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L118
    mov eax, 1
    jmp .L119
.L118:
    xor eax, eax
.L119:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L117
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_scene ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_indexedPath_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_set_3__hOSS ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L120
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L120:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L121
.L117:
    cmp qword [g_jexc], 0
    je .L122
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L122:
.L121:
    push qword [rbp-8]
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_hasBehaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L123
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    lea rax, [jlso_737b90d3e23fc1f9df7c]
    shr rax, 3
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L124
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_behaviorField_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    jmp .L125
.L124:
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
.L125:
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L126
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L126:
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    lea rax, [jlso_cf09b780270de81b3335]
    shr rax, 3
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_fieldPath_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-80]
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_set_3__hOSS ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L127
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L127:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L128
.L123:
    cmp qword [g_jexc], 0
    je .L129
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L129:
.L128:
    jmp .L3
    jmp .L130
.L116:
    push qword [rbp-48]
    lea rax, [jlso_fe73a14e460d224716b6]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L131
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_playExtensionSound_1__hS__xString ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L132
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L132:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L133
.L131:
    push qword [rbp-48]
    lea rax, [jlso_562ac32ae0760e805f6e]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L135
    push qword [rbp-48]
    lea rax, [jlso_fb9d5f8d8d834ab5c4a1]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L135
    push qword [rbp-48]
    lea rax, [jlso_87c999a002b320d31aa7]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L135
    push qword [rbp-48]
    lea rax, [jlso_019c2be0183a13323ae7]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L135
    push qword [rbp-48]
    lea rax, [jlso_c28101f1acd767f74a41]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L135
    push qword [rbp-48]
    lea rax, [jlso_4bdba0d4905a7c2b3e50]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L135
    push qword [rbp-48]
    lea rax, [jlso_6998c2fa33b6c6b4654a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L135
    push qword [rbp-48]
    lea rax, [jlso_d549826baace0dccfa61]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L135
    push qword [rbp-48]
    lea rax, [jlso_a9791a9f08ad9e88f5a0]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L135
    push qword [rbp-48]
    lea rax, [jlso_3fe6e62e5360c8013321]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L135
    push qword [rbp-48]
    lea rax, [jlso_b57ea095bef0820b7190]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L134
.L135:
    lea rax, [jlso_d549826baace0dccfa61]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L136
    lea rax, [jlso_a9791a9f08ad9e88f5a0]
    shr rax, 3
    jmp .L137
.L136:
    mov rax, [rbp-16]
.L137:
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L138
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L138:
    push qword [rbp-16]
    lea rax, [jlso_4bdba0d4905a7c2b3e50]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L141
    push qword [rbp-16]
    lea rax, [jlso_6998c2fa33b6c6b4654a]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L139
.L141:
    mov eax, 1
    jmp .L140
.L139:
    xor eax, eax
.L140:
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L142
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L142:
    cmp qword [rbp-88], 0
    jz .L143
    push 2
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-96]
    push 0
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-96]
    push 1
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_indexedPath_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-96]
    jmp .L144
.L143:
    mov rax, [rbp-32]
.L144:
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L145
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L145:
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_scene ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_GDInstruction__new_6 ; jsig IIIIII>I
    add rsp, 48
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-120], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L146
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L146:
    push qword [rbp-112]
    call f_jgetf_arguments__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_putAll_1__hO ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L147
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L147:
    push qword [rbp-112]
    call f_jm_execute_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L148
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L148:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L149
.L134:
    push qword [rbp-48]
    lea rax, [jlso_4b20d7c8b668a51e0d47]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L150
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_resetTimer_1__hS__xString ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L151
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L151:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L152
.L150:
    push qword [rbp-48]
    lea rax, [jlso_628e03c3f1fae11dd712]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L153
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_removeTimer_1__hS__xString ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L154
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L154:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L155
.L153:
    push qword [rbp-48]
    lea rax, [jlso_647327d7ab9744fa89be]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L156
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_indexedPath_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_assign_4__hOSSS__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L157
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L157:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L158
.L156:
    push qword [rbp-48]
    lea rax, [jlso_e315186aa5a44ad07d0e]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L159
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_indexedPath_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L160
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L160:
    lea rax, [jlso_737b90d3e23fc1f9df7c]
    shr rax, 3
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L161
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_has_2__hOS ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L161
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_get_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    jmp .L162
.L161:
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
.L162:
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L163
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L163:
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    push qword [rbp-96]
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_set_3__hOSS ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L164
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L164:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L165
.L159:
    push qword [rbp-48]
    lea rax, [jlso_70159c405eb49ce92abb]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L166
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_indexedPath_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_truth_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_Boolean__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_set_3__hOSO ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L167
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L167:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L168
.L166:
    push qword [rbp-48]
    lea rax, [jlso_2eb3f00dd04285d07ef1]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L169
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_resetObjectTimer_2__hOS ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L170
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L170:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L171
.L169:
    push qword [rbp-48]
    lea rax, [jlso_bf5ecdd538aa5e3b55db]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L172
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_removeObjectTimer_2__hOS ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L173
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L173:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L174
.L172:
    push qword [rbp-48]
    lea rax, [jlso_84e94f553969f76920bb]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L175
    push qword [rbp+40]
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_truth_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_Boolean__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDExtensionExpression_Frame__uset_returned ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L176
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L176:
    push qword [rbp+40]
    push 1
    call f_GDExtensionExpression_Frame__uset_hasReturn ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L177
.L175:
    push qword [rbp-48]
    lea rax, [jlso_101fd5defa9a947bf4b8]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L178
    push qword [rbp+40]
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDExtensionExpression_Frame__uset_returned ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L179
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L179:
    push qword [rbp+40]
    push 1
    call f_GDExtensionExpression_Frame__uset_hasReturn ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L180
.L178:
    push qword [rbp-48]
    lea rax, [jlso_6824f0e1d2895e8800ea]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L182
    push qword [rbp-48]
    lea rax, [jlso_12d1c47baf2db270658d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L181
.L182:
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_scene ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 0
    push qword [rbp-32]
    call f_GDInstruction__new_6 ; jsig IIIIII>I
    add rsp, 48
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L183
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L183:
    push qword [rbp-72]
    call f_jgetf_arguments__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_putAll_1__hO ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L184
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L184:
    push qword [rbp-72]
    call f_jm_execute_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L185
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L185:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L186
.L181:
    push qword [rbp-48]
    lea rax, [jlso_fb2cef35f352ded2b000]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L187
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_scene ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_indexedPath_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_truth_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_Boolean__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_set_3__hOSO ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L188
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L188:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L189
.L187:
    push qword [rbp-48]
    lea rax, [jlso_1a74a86b468ebe0e2837]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L190
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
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
    jz .L191
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L191:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_factories ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L192
    lea rax, [jlso_b6a502973f54c94607fd]
    shr rax, 3
    push rax
    push qword [rbp-72]
    call f_jr_concat ; jsig II>I
    add rsp, 16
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
    jz .L193
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L193:
    jmp .L194
.L192:
    cmp qword [g_jexc], 0
    je .L195
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L195:
.L194:
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_factories ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 4
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_create_4__hOIIS ; jsig IIIII>I
    add rsp, 40
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L196
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L196:
    push qword [rbp+40]
    push qword [rbp-72]
    call f_jm_layers_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-88]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L197
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L197:
    push qword [rbp+40]
    push qword [rbp-72]
    push qword [rbp-88]
    call f_jm_select_2__hSO__xString_GDGameLayer ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L198
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L198:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L199
.L190:
    push qword [rbp-48]
    lea rax, [jlso_ee084ebc7dde5788db2b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L201
    push qword [rbp-48]
    lea rax, [jlso_c61c76ab28af473cac76]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L200
.L201:
    push qword [rbp-64]
    lea rax, [rbp-56]
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L202
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L202:
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L203
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L203:
    push qword [rbp-8]
    lea rax, [jlso_f83ba479f0a70ee12b70]
    shr rax, 3
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L204
    push qword [rbp-16]
    lea rax, [jlso_9286618fe0b2c104a3fb]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_UnsupportedOperationException__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L205
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L205:
    jmp .L206
.L204:
    cmp qword [g_jexc], 0
    je .L207
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L207:
.L206:
    push qword [rbp-56]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    lea rax, [jlso_ee084ebc7dde5788db2b]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L208
    mov rax, [rbp-72]
    jmp .L209
.L208:
    push qword [rbp-56]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
.L209:
    push rax
    push qword [rbp-16]
    lea rax, [jlso_c61c76ab28af473cac76]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L210
    mov rax, [rbp-72]
    jmp .L211
.L210:
    push qword [rbp-56]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
.L211:
    push rax
    call f_jm_updateSize_2__hII__xint_int ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L212
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L212:
    push qword [rbp-56]
    call f_jm_updateSize_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L213
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L213:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L214
.L200:
    push qword [rbp-48]
    lea rax, [jlso_c4e50c49ffe8a0dad2db]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L215
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_layers_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L216
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L216:
    push qword [rbp-80]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L217
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L217:
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
.L218:
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-88]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L220
    jmp .L219
.L220:
    push qword [rbp-88]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L221
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L221:
    push qword [rbp-8]
    push qword [rbp-104]
    call f_jm_isDestroyed_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L222
    push qword [rbp-104]
    push 1
    call f_jm_setDestroyed_1__hZ__xboolean ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L223
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L223:
    jmp .L224
.L222:
    cmp qword [g_jexc], 0
    je .L225
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L225:
.L224:
    jmp .L218
.L219:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L226
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L226:
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_layers_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_clear_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L227
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L227:
    push qword [rbp-8]
    lea rax, [jlso_cf09b780270de81b3335]
    shr rax, 3
    push rax
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L229
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_0088cfcb855ff3c47238]
    shr rax, 3
    push rax
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L229
    mov eax, 1
    jmp .L230
.L229:
    xor eax, eax
.L230:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L228
    push qword [rbp+40]
    push 1
    call f_GDExtensionExpression_Frame__uset_receiverDeleted ; jsig II>I
    add rsp, 16
    jmp .L231
.L228:
    cmp qword [g_jexc], 0
    je .L232
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L232:
.L231:
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_remove_1__hS ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L233
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L233:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L234
.L215:
    push qword [rbp-48]
    lea rax, [jlso_a653ed12f0bcfa634e98]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L236
    push qword [rbp-48]
    lea rax, [jlso_ec00d5cfb19b01dd8f1a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L236
    push qword [rbp-48]
    lea rax, [jlso_61a88e1fc523e801a92d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L236
    push qword [rbp-48]
    lea rax, [jlso_6f051d193814776d5b2a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L235
.L236:
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_topDown__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-16]
    lea rax, [jlso_05e5fcd9b486d7ab83eb]
    shr rax, 3
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    add rax, 10
    movsxd rax, eax
    push rax
    push qword [rbp-16]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    sub rax, 3
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_control_2__hOS ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L237
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L237:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L238
.L235:
    push qword [rbp-48]
    lea rax, [jlso_f25ad75d4bbaa7445001]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L240
    push qword [rbp-48]
    lea rax, [jlso_54949d201857288128d0]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L239
.L240:
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_platforms__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    lea rax, [jlso_d0b448f3321295eca6e3]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L241
    lea rax, [jlso_f8241dd6e8e5f7836553]
    shr rax, 3
    jmp .L242
.L241:
    lea rax, [jlso_6861eefc7e645ef24ca7]
    shr rax, 3
.L242:
    push rax
    call f_jm_control_2__hOS ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L243
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L243:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L244
.L239:
    push qword [rbp-48]
    lea rax, [jlso_dcabb2f817a7850e74cd]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L245
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_platforms__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_setMaximumSpeed_2__hOD ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L246
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L246:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L247
.L245:
    push qword [rbp-48]
    lea rax, [jlso_6afad8def38820439c9c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L248
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_platforms__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_truth_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_ignoreControls_2__hOZ ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L249
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L249:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L250
.L248:
    push qword [rbp-48]
    lea rax, [jlso_db5be27494e2b6fb7a8c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L251
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_platforms__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_4a59f20757dda51ec277]
    shr rax, 3
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_jumpThrough_2__hOZ ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L252
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L252:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L253
.L251:
    push qword [rbp-48]
    lea rax, [jlso_d4aebf13cbf7e8e6e9f6]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L255
    push qword [rbp-48]
    lea rax, [jlso_9cd14272bf9844536d57]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L254
.L255:
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_truth_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_Boolean__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_set_3__hOSO ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L256
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L256:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L257
.L254:
    push qword [rbp-48]
    lea rax, [jlso_7d7926a3a2cec281bd0b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L258
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_layers_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L259
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L259:
    push qword [rbp-80]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L260
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L260:
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
.L261:
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-88]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L263
    jmp .L262
.L263:
    push qword [rbp-88]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L264
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L264:
    push qword [rbp+40]
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-104]
    call f_jm_separate_2__hOO__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L265
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L265:
    jmp .L261
.L262:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L266
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L266:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L267
.L258:
    push qword [rbp-48]
    lea rax, [jlso_6075da03f393f96624b1]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L268
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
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
    jz .L269
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L269:
    push qword [rbp+40]
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_indexedPath_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L270
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L270:
    lea rax, [jlso_737b90d3e23fc1f9df7c]
    shr rax, 3
    push rax
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L271
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    call f_jm_has_2__hOS ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L271
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    call f_jm_get_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    jmp .L272
.L271:
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
.L272:
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L273
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L273:
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    push qword [rbp-104]
    push qword [rbp+40]
    push qword [rbp-32]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_set_3__hOSS ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L274
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L274:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L275
.L268:
    push qword [rbp-48]
    lea rax, [jlso_c5dfdad8c4980fd5194c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L277
    push qword [rbp-48]
    lea rax, [jlso_c61bda1e76f6d60ab641]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L276
.L277:
    push qword [rbp+40]
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_assign_4__hOSSS__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L278
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L278:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L279
.L276:
    jmp .L3
.L279:
.L275:
.L267:
.L257:
.L253:
.L250:
.L247:
.L244:
.L238:
.L234:
.L214:
.L199:
.L189:
.L186:
.L180:
.L177:
.L174:
.L171:
.L168:
.L165:
.L158:
.L155:
.L152:
.L149:
.L133:
.L130:
.L115:
.L109:
.L102:
.L98:
.L95:
.L75:
.L71:
.L62:
.L41:
.L34:
.L31:
.L25:
.L20:
.L14:
.L11:
.L7:
    jmp .L3
    jmp .L2
.L3:
    push qword [rbp-40]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-16]
    lea rax, [jlso_62c7e3957324abe8ff1c]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L280
    push qword [rbp+40]
    push qword [rbp-16]
    lea rax, [jlso_62c7e3957324abe8ff1c]
    shr rax, 3
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    call f_jm_draw_2__hSA__xString_StringA__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L281
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L281:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L282
.L280:
    cmp qword [g_jexc], 0
    je .L283
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L283:
.L282:
    push qword [rbp-8]
    push qword [rbp-16]
    lea rax, [jlso_d3a30ff9e5c7d2afa951]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L287
    push qword [rbp-16]
    lea rax, [jlso_51f37cc46d0ce9bf664a]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L287
    push qword [rbp-16]
    lea rax, [jlso_545817db22b07e45f6d7]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L287
    push qword [rbp-16]
    lea rax, [jlso_951d6c0151f8c1a47df3]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L285
.L287:
    mov eax, 1
    jmp .L286
.L285:
    xor eax, eax
.L286:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L284
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    lea rax, [jlso_d3a30ff9e5c7d2afa951]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L290
    push qword [rbp-16]
    lea rax, [jlso_545817db22b07e45f6d7]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L288
.L290:
    mov eax, 1
    jmp .L289
.L288:
    xor eax, eax
.L289:
    push rax
    call f_jm_setVisible_1__hZ__xboolean ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L291
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L291:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L292
.L284:
    cmp qword [g_jexc], 0
    je .L293
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L293:
.L292:
    push qword [rbp-16]
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_lastIndexOf_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L294
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L294:
    cmp qword [rbp-48], 0
    jle .L295
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-16]
    mov rax, [rbp-48]
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L296
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L296:
    push qword [rbp-8]
    push qword [rbp-64]
    lea rax, [jlso_6c020cb3be6925c6efa6]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L298
    push qword [rbp-32]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    cmp rax, 3
    jne .L298
    mov eax, 1
    jmp .L299
.L298:
    xor eax, eax
.L299:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L297
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_getOrDefault_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L300
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L300:
    push qword [rbp+40]
    push qword [rbp-80]
    push qword [rbp-64]
    lea rax, [jlso_6c020cb3be6925c6efa6]
    shr rax, 3
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_propertyPath_2__hSS__xString_String__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig III>I
    add rsp, 24
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L301
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L301:
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    push qword [rbp+40]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_truth_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_Boolean__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_set_3__hOSO ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L302
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L302:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L303
.L297:
    cmp qword [g_jexc], 0
    je .L304
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L304:
.L303:
    push qword [rbp-8]
    push qword [rbp-64]
    lea rax, [jlso_6c020cb3be6925c6efa6]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L306
    push qword [rbp-32]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    cmp rax, 4
    jne .L306
    mov eax, 1
    jmp .L307
.L306:
    xor eax, eax
.L307:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L305
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_getOrDefault_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L308
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L308:
    push qword [rbp+40]
    push qword [rbp-80]
    push qword [rbp-64]
    lea rax, [jlso_6c020cb3be6925c6efa6]
    shr rax, 3
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_propertyPath_2__hSS__xString_String__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig III>I
    add rsp, 24
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L309
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L309:
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L310
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L310:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push qword [rbp-88]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_String
    call f_jisa ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L311
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push qword [rbp-88]
    push qword [rbp+40]
    push qword [rbp-32]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_set_3__hOSS__xAny_String_String ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L312
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L312:
    jmp .L313
.L311:
    cmp qword [g_jexc], 0
    je .L314
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L315
.L314:
    push qword [rbp+40]
    push qword [rbp-104]
    push qword [rbp-88]
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_assign_4__hOSSS__xAny_String_String_String__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L316
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L316:
.L315:
.L313:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L317
.L305:
    cmp qword [g_jexc], 0
    je .L318
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L318:
.L317:
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    cmp rax, 4
    jl .L320
    push qword [rbp-32]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_f83ba479f0a70ee12b70]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L320
    mov eax, 1
    jmp .L321
.L320:
    xor eax, eax
.L321:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L319
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    lea rax, [jlso_05dcb25e648069dd2f1a]
    shr rax, 3
    push rax
    call f_jm_replace_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_a750da6c93b42332d267]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_registry ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_extensionNode_2__hSO ; jsig III>I
    add rsp, 24
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L322
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L322:
    push 4
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    push 0
    mov rax, [rbp+40]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-88]
    push 1
    push qword [rbp+40]
    push qword [rbp-32]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_target_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-88]
    push 2
    push qword [rbp-32]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-88]
    push 3
    push qword [rbp+40]
    push qword [rbp-32]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Double__s_valueOf_1__hD ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-88]
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L323
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L323:
    push qword [rbp-80]
    push qword [rbp-88]
    push 4
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    push 4
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    push 4
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_processExtensionParams_4__hAAAA__xAnyA_intA_longA_floatA ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L324
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L324:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L325
.L319:
    cmp qword [g_jexc], 0
    je .L326
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L326:
.L325:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L295:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDExtensionExpression_Frame__uget_extension ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L327
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jm_dispatch_2__hSA__xString_StringA__of_org_dallbinary_dgame_dcanvas_dGDExtensionExpression_iFrame ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L328
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L328:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L329
.L327:
    cmp qword [g_jexc], 0
    je .L330
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L330:
.L329:
    lea rax, [jlso_166705714e8ea853b922]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_UnsupportedOperationException__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L331
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L331:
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
f_GDExtensionExpression_Frame__m_setResult_1__pS: ; jsig II>I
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
    push qword [rbp-16]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDExtensionExpression_Frame__uset_result ; jsig II>I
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

