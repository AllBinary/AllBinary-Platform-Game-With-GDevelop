; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDInstructionVariables extends Object
; jfield GDInstructionVariables dynamic fields removed
; jreflect GDInstructionVariables dynamic:18:WeakHashMap fields:18:HashMap removed:18:Any
; jfref GDInstructionVariables dynamic:WeakHashMap fields:HashMap removed:Any
section .data
g_GDInstructionVariables__sinit: dq 0
section .text
f_GDInstructionVariables__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDInstructionVariables__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDInstructionVariables__sinit], 1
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
f_GDInstructionVariables__initFields: ; jsig I>I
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
    call f_GDInstructionVariables__uset_dynamic ; jsig II>I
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
    call f_GDInstructionVariables__uset_fields ; jsig II>I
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
    call f_Object__new_0 ; jsig >I
    push rax
    call f_GDInstructionVariables__uset_removed ; jsig II>I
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
f_GDInstructionVariables__init_0: ; jsig I>I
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
    call f_GDInstructionVariables__initFields ; jsig I>I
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
f_GDInstructionVariables__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDInstructionVariables__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDInstructionVariables
    push jsize_GDInstructionVariables
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDInstructionVariables__init_0 ; jsig I>I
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
f_GDInstructionVariables__m_reset_0: ; jsig I>I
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
    call f_GDInstructionVariables__uget_dynamic ; jsig I>I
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
; jstr adbeef139f08658221d2 1 95
f_GDInstructionVariables__m_field_2__pOS__xAny_String: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-16]
    call f_Object__m_getClass_0 ; jsig I>I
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
    push qword [rbp+32]
    call f_GDInstructionVariables__uget_fields ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_containsKey_1__hO__xClass ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
    call f_HashMap__new_0 ; jsig >I
    mov [rbp-48], rax
    push qword [rbp-48]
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
    mov [rbp-56], rax
    push qword [rbp-32]
    call f_jm_getFields_0 ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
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
    mov [rbp-72], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
.L5:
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
    jl .L7
    jmp .L6
.L7:
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
    push qword [rbp-88]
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
    inc qword [rbp-72]
    push qword [rbp-8]
    push qword [rbp-88]
    call f_jm_getModifiers_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Modifier__s_isStatic_1__hI ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    push qword [rbp-48]
    push qword [rbp-88]
    call f_jm_getName_0 ; jsig I>I
    add rsp, 8
    push rax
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
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp-8]
    cmp qword [rbp-104], 0
    je .L14
    push qword [rbp-104]
    call f_jm_getDeclaringClass_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    call f_jm_getDeclaringClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isAssignableFrom_1__hO ; jsig II>I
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
    push qword [rbp-48]
    push qword [rbp-88]
    call f_jm_getName_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    call f_jm_put_2__hSO__xString_Field ; jsig III>I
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
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L18
.L9:
    cmp qword [g_jexc], 0
    je .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
.L18:
    jmp .L5
.L6:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
    push qword [rbp+32]
    call f_GDInstructionVariables__uget_fields ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push qword [rbp-48]
    call f_jm_put_2__hOO__xClass_HashMap ; jsig III>I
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
    push qword [rbp-40]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L22
.L2:
    cmp qword [g_jexc], 0
    je .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L23:
.L22:
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L25
    push qword [rbp-24]
    push 0
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_Character__s_isDigit_1__hC ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L25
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDInstructionVariables__uget_fields ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_get_1__hO__xClass ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_adbeef139f08658221d2]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L27
.L24:
    cmp qword [g_jexc], 0
    je .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L28:
.L27:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDInstructionVariables__uget_fields ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_get_1__hO__xClass ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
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
f_GDInstructionVariables__m_get_2__pOS__xAny_String: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-8]
    cmp qword [rbp-16], 0
    je .L4
    mov rax, [rbp-16]
    push rax
    push qword [rbp+32]
    call f_GDInstructionVariables__uget_removed ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L2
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
    push qword [rbp+32]
    call f_GDInstructionVariables__uget_removed ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-24]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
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
    cmp qword [rbp-32], 0
    jle .L6
    push qword [rbp-8]
    push qword [rbp+32]
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    push 0
    push qword [rbp-32]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp-24]
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_get_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_Object__m_getClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isArray_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-24]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L8
    push qword [rbp-24]
    push 0
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_Character__s_isDigit_1__hC ; jsig I>I
    add rsp, 8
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
    push qword [rbp-24]
    call f_Integer__s_parseInt_1__hS ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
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
    jl .L12
    mov rax, [rbp-40]
    push rax
    push qword [rbp-16]
    call f_Array__s_getLength_1__hO__xAny ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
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
    push qword [rbp-16]
    push qword [rbp-40]
    call f_Array__s_get_2__hOI__xAny_int ; jsig II>I
    add rsp, 16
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
    jmp .L16
.L7:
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
    push qword [rbp-16]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_ArrayList
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L21
    push qword [rbp-16]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_BasicArrayList
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L19
.L21:
    push qword [rbp-24]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L19
    push qword [rbp-24]
    push 0
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_Character__s_isDigit_1__hC ; jsig I>I
    add rsp, 8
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
    mov [rbp-40], rax
    push qword [rbp-24]
    call f_Integer__s_parseInt_1__hS ; jsig I>I
    add rsp, 8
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
    push qword [rbp-16]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_ArrayList
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L23
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-16]
    call f_jcast_ArrayList ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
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
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp-64]
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L25
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    jmp .L26
.L25:
    push qword [rbp+32]
    call f_GDInstructionVariables__uget_removed ; jsig I>I
    add rsp, 8
.L26:
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
.L23:
    push qword [rbp-16]
    call f_jcast_BasicArrayList ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp-56]
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L28
    push qword [rbp-56]
    push qword [rbp-48]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    jmp .L29
.L28:
    push qword [rbp+32]
    call f_GDInstructionVariables__uget_removed ; jsig I>I
    add rsp, 8
.L29:
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L30
.L18:
    cmp qword [g_jexc], 0
    je .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L31:
.L30:
    push qword [rbp-16]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Map
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L32
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jcast_Map ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
.L32:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDInstructionVariables__uget_dynamic ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_containsKey_1__hO__xAny ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
    push qword [rbp+32]
    call f_GDInstructionVariables__uget_dynamic ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hO__xAny ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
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
    push qword [rbp+32]
    call f_GDInstructionVariables__uget_dynamic ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hO__xAny ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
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
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_field_2__hOS__xAny_String__of_org_dallbinary_dgame_dcanvas_dGDInstructionVariables ; jsig III>I
    add rsp, 24
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L38
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L38:
    cmp qword [rbp-40], 0
    jne .L39
    push qword [rbp-16]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDVariableNames
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L40
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    push qword [rbp-16]
    call f_jcast_GDVariableNames ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_getVariableByName_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    mov rax, [rbp-56]
    push rax
    call f_GDVariableNameUtil__s_getInstance_0 ; jsig >I
    push rax
    call f_jgetf_NOT_FOUND__of_org_dallbinary_dgame_dcanvas_dGDVariableNameUtil ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L42
    push qword [rbp-8]
    push qword [rbp-56]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L43
.L42:
    cmp qword [g_jexc], 0
    je .L44
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L44:
.L43:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L40:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDInstructionVariables__uget_removed ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
.L39:
    push qword [rbp-8]
    push qword [rbp-40]
    push qword [rbp-16]
    call f_jm_get_1__hO__xAny ; jsig II>I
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
f_GDInstructionVariables__m_has_2__pOS__xAny_String: ; jsig III>I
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
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-8]
    push qword [rbp-24]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    test rax, rax
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-24]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    push 0
    push qword [rbp-32]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L3
    push qword [rbp+32]
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    push 0
    push qword [rbp-32]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp-24]
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_has_2__hOS ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L3
    mov eax, 1
    jmp .L4
.L3:
    xor eax, eax
.L4:
    push rax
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
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    mov [rbp-32], rax
    push qword [rbp-32]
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
    push qword [rbp-8]
    mov rax, [rbp-32]
    push rax
    push qword [rbp+32]
    call f_GDInstructionVariables__uget_removed ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L8
    cmp qword [rbp-32], 0
    je .L8
    mov eax, 1
    jmp .L9
.L8:
    xor eax, eax
.L9:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDInstructionVariables__s_convert_2__pOO: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 40
    call f_GDInstructionVariables__clinit ; jsig >I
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
    push rax
    push jcid_String
    call f_jr_classObject ; jsig I>I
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
    jz .L1
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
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
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Number
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    push qword [rbp-24]
    call f_jcast_Number ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    mov rax, [rbp-16]
    push rax
    call f_Integer__sget_TYPE ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push qword [rbp-40]
    call f_jm_intValue_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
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
    push qword [rbp-8]
    mov rax, [rbp-16]
    push rax
    call f_Long__sget_TYPE ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push qword [rbp-40]
    call f_jm_longValue_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Long__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L10
.L9:
    cmp qword [g_jexc], 0
    je .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
.L10:
    push qword [rbp-8]
    mov rax, [rbp-16]
    push rax
    call f_Float__sget_TYPE ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push qword [rbp-40]
    call f_jm_floatValue_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Float__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L13
.L12:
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
    mov rax, [rbp-16]
    push rax
    call f_Double__sget_TYPE ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L15
    push qword [rbp-8]
    push qword [rbp-40]
    call f_jm_doubleValue_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L16
.L15:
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
    mov rax, [rbp-16]
    push rax
    call f_Short__sget_TYPE ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L18
    push qword [rbp-8]
    push qword [rbp-40]
    call f_jm_shortValue_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Short__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L19
.L18:
    cmp qword [g_jexc], 0
    je .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
.L19:
    push qword [rbp-32]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L4:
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
f_GDInstructionVariables__m_set_3__pOSO__xAny_String_Any: ; jsig IIII>I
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
    push qword [rbp-8]
    push qword [rbp-24]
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
    push qword [rbp-24]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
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
    cmp qword [rbp-40], 0
    jle .L5
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    push qword [rbp-24]
    push 0
    push qword [rbp-40]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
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
    push qword [rbp-8]
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-56]
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-56]
    call f_HashMap__new_0 ; jsig >I
    push rax
    call f_jm_set_3__hOSO__xAny_String_HashMap ; jsig IIII>I
    add rsp, 32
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
    jmp .L9
.L7:
    cmp qword [g_jexc], 0
    je .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
.L9:
    push qword [rbp+40]
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-56]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp-24]
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    call f_jm_set_3__hOSO ; jsig IIII>I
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
.L5:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_Object__m_getClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isArray_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-24]
    push 0
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_Character__s_isDigit_1__hC ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L13
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDInstructionVariables__uget_removed ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L13
    mov eax, 1
    jmp .L14
.L13:
    xor eax, eax
.L14:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp-24]
    call f_Integer__s_parseInt_1__hS ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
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
    cmp qword [rbp-48], 0
    jl .L17
    mov rax, [rbp-48]
    push rax
    push qword [rbp-16]
    call f_Array__s_getLength_1__hO__xAny ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L17
    mov eax, 1
    jmp .L18
.L17:
    xor eax, eax
.L18:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp-16]
    push qword [rbp-48]
    push qword [rbp-16]
    call f_Object__m_getClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getComponentType_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_GDInstructionVariables__s_convert_2__hOO ; jsig II>I
    add rsp, 16
    push rax
    call f_Array__s_set_3__hOIO__xAny_int_Any ; jsig III>I
    add rsp, 24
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
.L16:
    cmp qword [g_jexc], 0
    je .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L21:
.L20:
    jmp .L22
.L12:
    cmp qword [g_jexc], 0
    je .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L23:
.L22:
    push qword [rbp-16]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Map
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L24
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    push qword [rbp-16]
    call f_jcast_Map ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDInstructionVariables__uget_removed ; jsig I>I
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
    jz .L26
    push qword [rbp-56]
    push qword [rbp-24]
    call f_jm_remove_1__hS ; jsig II>I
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
    push qword [rbp-56]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_put_2__hSO__xString_Any ; jsig III>I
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
.L28:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_field_2__hOS__xAny_String__of_org_dallbinary_dgame_dcanvas_dGDInstructionVariables ; jsig III>I
    add rsp, 24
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
    push qword [rbp-8]
    cmp qword [rbp-48], 0
    jne .L32
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDInstructionVariables__uget_removed ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L32
    push qword [rbp-16]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDVariableNames
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L32
    push qword [rbp-16]
    call f_jcast_GDVariableNames ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_setVariableByName_2__hSO__xString_Any ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L32
    mov eax, 1
    jmp .L33
.L32:
    xor eax, eax
.L33:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L34
.L31:
    cmp qword [g_jexc], 0
    je .L35
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L35:
.L34:
    push qword [rbp-8]
    cmp qword [rbp-48], 0
    je .L37
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDInstructionVariables__uget_removed ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L37
    push qword [rbp-48]
    call f_jm_getModifiers_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Modifier__s_isFinal_1__hI ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L37
    push qword [rbp-48]
    call f_jm_getType_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isPrimitive_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L39
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_String
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L37
.L39:
    push qword [rbp-32]
    call f_Object__m_getClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isArray_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L40
    push qword [rbp-48]
    call f_jm_getType_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_Object__m_getClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isAssignableFrom_1__hO ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L37
.L40:
    mov eax, 1
    jmp .L38
.L37:
    xor eax, eax
.L38:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L36
    push qword [rbp-48]
    push qword [rbp-16]
    push qword [rbp-48]
    call f_jm_getType_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_GDInstructionVariables__s_convert_2__hOO ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_set_2__hOO__xAny_Any ; jsig III>I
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
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDInstructionVariables__uget_dynamic ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_containsKey_1__hO__xAny ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L42
    push qword [rbp+40]
    call f_GDInstructionVariables__uget_dynamic ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hO__xAny ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    call f_jm_remove_1__hS ; jsig II>I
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
    jmp .L44
.L42:
    cmp qword [g_jexc], 0
    je .L45
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L45:
.L44:
    jmp .L46
.L36:
    cmp qword [g_jexc], 0
    je .L47
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L48
.L47:
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_putDynamic_3__hOSO__xAny_String_Any ; jsig IIII>I
    add rsp, 32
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
.L48:
.L46:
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
f_GDInstructionVariables__m_putDynamic_3__pOSO__xAny_String_Any: ; jsig IIII>I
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
    push qword [rbp+40]
    call f_GDInstructionVariables__uget_dynamic ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_containsKey_1__hO__xAny ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+40]
    call f_GDInstructionVariables__uget_dynamic ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_HashMap__new_0 ; jsig >I
    push rax
    call f_jm_put_2__hOO__xAny_HashMap ; jsig III>I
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
    push qword [rbp+40]
    call f_GDInstructionVariables__uget_dynamic ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hO__xAny ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_put_2__hSO__xString_Any ; jsig III>I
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
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDInstructionVariables__m_appendAll_3__pOSS__xAny_String_String: ; jsig IIII>I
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
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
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
    push qword [rbp-32]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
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
    push qword [rbp-40]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_JArray
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp-48]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_JArray
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-40]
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
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-48]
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
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp-72]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp-72]
    push 0
    push qword [rbp-80]
    push 0
    push qword [rbp-72]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_arraycopy ; jsig IIIII>I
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
    xor eax, eax
    mov [rbp-88], rax
    mov rax, 1
    mov [rbp-96], rax
.L8:
    cmp qword [rbp-96], 0
    jnz .L10
    mov rax, [rbp-88]
    add rax, 1
    movsxd rax, eax
    mov [rbp-88], rax
.L10:
    mov qword [rbp-96], 0
    push qword [rbp-8]
    mov rax, [rbp-88]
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
    jnz .L11
    jmp .L9
.L11:
    push qword [rbp-80]
    push qword [rbp-72]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    add rax, [rbp-88]
    movsxd rax, eax
    push rax
    push qword [rbp-64]
    push qword [rbp-88]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-64]
    push qword [rbp-88]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_Arrays__s_copyOf_2__hAI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aset ; jsig III>I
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
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-32]
    push qword [rbp-80]
    call f_jm_set_3__hOSA__xAny_String_StringAA ; jsig IIII>I
    add rsp, 32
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-48]
    call f_Array__s_getLength_1__hO__xAny ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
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
    push qword [rbp-40]
    call f_Array__s_getLength_1__hO__xAny ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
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
    call f_Object__m_getClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getComponentType_0 ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-56]
    add rax, [rbp-64]
    movsxd rax, eax
    push rax
    call f_Array__s_newInstance_2__hOI ; jsig II>I
    add rsp, 16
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
    push qword [rbp-48]
    push 0
    push qword [rbp-72]
    push 0
    push qword [rbp-56]
    call f_jr_arraycopy ; jsig IIIII>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
    xor eax, eax
    mov [rbp-88], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L19:
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-104], 0
    jnz .L21
    mov rax, [rbp-88]
    add rax, 1
    movsxd rax, eax
    mov [rbp-88], rax
.L21:
    mov qword [rbp-104], 0
    mov rax, [rbp-88]
    cmp rax, [rbp-64]
    jl .L22
    jmp .L20
.L22:
    call f_jr_lmark ; jsig >I
    mov [rbp-112], rax
    push qword [rbp-40]
    push qword [rbp-88]
    call f_Array__s_get_2__hOI__xAny_int ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
    push qword [rbp-120]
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
    push qword [rbp-120]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_JArray
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L24
    push qword [rbp-72]
    mov rax, [rbp-56]
    add rax, [rbp-88]
    movsxd rax, eax
    push rax
    push qword [rbp-120]
    call f_jcast_JArray ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-120]
    call f_jcast_JArray ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_Arrays__s_copyOf_2__hAI ; jsig II>I
    add rsp, 16
    push rax
    call f_Array__s_set_3__hOIA ; jsig III>I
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
.L24:
    push qword [rbp-72]
    mov rax, [rbp-56]
    add rax, [rbp-88]
    movsxd rax, eax
    push rax
    push qword [rbp-120]
    call f_Array__s_set_3__hOIO__xAny_int_Any ; jsig III>I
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
.L26:
    push qword [rbp-112]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L19
.L20:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-32]
    push qword [rbp-72]
    call f_jm_set_3__hOSO__xAny_String_Any ; jsig IIII>I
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
f_GDInstructionVariables__m_reorder_3__pOSZ__xAny_String_boolean: ; jsig IIII>I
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
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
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
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    push qword [rbp-40]
    call f_Array__s_getLength_1__hO__xAny ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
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
    mov [rbp-64], rax
    mov rax, 1
    mov [rbp-72], rax
.L3:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-72], 0
    jnz .L5
    mov rax, [rbp-56]
    sub rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L5:
    mov qword [rbp-72], 0
    cmp qword [rbp-56], 0
    jg .L6
    jmp .L4
.L6:
    cmp qword [rbp-32], 0
    jz .L7
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
    call f_Math__s_random_0 ; jsig >I
    push rax
    mov rax, [rbp-56]
    add rax, 1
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
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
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
    push qword [rbp-40]
    push qword [rbp-56]
    call f_Array__s_get_2__hOI__xAny_int ; jsig II>I
    add rsp, 16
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
    push qword [rbp-40]
    push qword [rbp-56]
    push qword [rbp-40]
    push qword [rbp-88]
    call f_Array__s_get_2__hOI__xAny_int ; jsig II>I
    add rsp, 16
    push rax
    call f_Array__s_set_3__hOIO__xAny_int_Object ; jsig III>I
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
    push qword [rbp-40]
    push qword [rbp-88]
    push qword [rbp-96]
    call f_Array__s_set_3__hOIO__xAny_int_Any ; jsig III>I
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
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L12
.L7:
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
    mov rax, [rbp-56]
    mov [rbp-88], rax
    xor eax, eax
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L13:
    cmp qword [rbp-104], 0
    jnz .L15
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L15:
    mov qword [rbp-104], 0
    mov rax, [rbp-96]
    cmp rax, [rbp-56]
    jl .L16
    jmp .L14
.L16:
    push qword [rbp-8]
    push qword [rbp-40]
    push qword [rbp-96]
    call f_Array__s_get_2__hOI__xAny_int ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Double__s_parseDouble_1__hS ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    push qword [rbp-88]
    call f_Array__s_get_2__hOI__xAny_int ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Double__s_parseDouble_1__hS ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L18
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
    mov rax, [rbp-96]
    mov [rbp-88], rax
    jmp .L20
.L17:
    cmp qword [g_jexc], 0
    je .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L21:
.L20:
    jmp .L13
.L14:
    push qword [rbp-40]
    push qword [rbp-56]
    call f_Array__s_get_2__hOI__xAny_int ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-96]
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
    push qword [rbp-40]
    push qword [rbp-56]
    push qword [rbp-40]
    push qword [rbp-88]
    call f_Array__s_get_2__hOI__xAny_int ; jsig II>I
    add rsp, 16
    push rax
    call f_Array__s_set_3__hOIO__xAny_int_Object ; jsig III>I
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
    push qword [rbp-40]
    push qword [rbp-88]
    push qword [rbp-96]
    call f_Array__s_set_3__hOIO__xAny_int_Any ; jsig III>I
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
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L12:
    jmp .L3
.L4:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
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
f_GDInstructionVariables__m_pushString_3__pOSS__xAny_String_String: ; jsig IIII>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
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
    cmp qword [rbp-40], 0
    je .L2
    push qword [rbp-40]
    call f_Object__m_getClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isArray_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-40]
    call f_Array__s_getLength_1__hO__xAny ; jsig I>I
    add rsp, 8
    jmp .L3
.L2:
    xor eax, eax
.L3:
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
    mov rax, [rbp-48]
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
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    xor eax, eax
    mov [rbp-64], rax
    mov rax, 1
    mov [rbp-72], rax
.L6:
    cmp qword [rbp-72], 0
    jnz .L8
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    mov [rbp-64], rax
.L8:
    mov qword [rbp-72], 0
    mov rax, [rbp-64]
    cmp rax, [rbp-48]
    jl .L9
    jmp .L7
.L9:
    push qword [rbp-56]
    push qword [rbp-64]
    push qword [rbp-40]
    push qword [rbp-64]
    call f_Array__s_get_2__hOI__xAny_int ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III>I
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
    jmp .L6
.L7:
    push qword [rbp-56]
    push qword [rbp-48]
    push qword [rbp-32]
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
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-56]
    call f_jm_set_3__hOSA__xAny_String_StringA ; jsig IIII>I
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
f_GDInstructionVariables__m_removeChild_3__pOSS__xAny_String_String: ; jsig IIII>I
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
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+40]
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp-32]
    push qword [rbp+40]
    call f_GDInstructionVariables__uget_removed ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_set_3__hOSO ; jsig IIII>I
    add rsp, 32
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDInstructionVariables__m_childKeys_2__pOS__xAny_String: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-8]
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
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
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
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
    push qword [rbp-24]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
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
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Map
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    call f_jr_lmark ; jsig >I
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
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-32]
    call f_jcast_Map ; jsig I>I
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
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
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
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
.L9:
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
    jnz .L11
    jmp .L10
.L11:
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
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp-48]
    push qword [rbp-88]
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hS ; jsig II>I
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
    jmp .L9
.L10:
    push qword [rbp-56]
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
    push qword [rbp-48]
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_toArray_1__hA__xStringA ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp-8]
    push qword [rbp-32]
    call f_Object__m_getClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isArray_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L18
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_ArrayList
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L18
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_BasicArrayList
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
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
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_count_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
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
    jz .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L20:
    cmp qword [rbp-64], 0
    jnz .L22
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L22:
    mov qword [rbp-64], 0
    push qword [rbp-8]
    mov rax, [rbp-56]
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
    jnz .L23
    jmp .L21
.L23:
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-56]
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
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
    jmp .L20
.L21:
    cmp qword [g_jexc], 0
    je .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L26
.L15:
    cmp qword [g_jexc], 0
    je .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L27:
.L26:
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_String
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L29
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Boolean
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L29
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Number
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L28
.L29:
    push qword [rbp-8]
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
.L28:
    call f_ArrayList__new_0 ; jsig >I
    mov [rbp-40], rax
    push qword [rbp-40]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    push qword [rbp-32]
    call f_Object__m_getClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getFields_0 ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    xor eax, eax
    mov [rbp-64], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
.L32:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    mov rax, [rbp-64]
    push rax
    push qword [rbp-56]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L34
    jmp .L33
.L34:
    push qword [rbp-56]
    push qword [rbp-64]
    call f_jr_aget ; jsig II>I
    add rsp, 16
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
    inc qword [rbp-64]
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jm_getModifiers_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Modifier__s_isStatic_1__hI ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L36
    push qword [rbp-40]
    push qword [rbp-80]
    call f_jm_getName_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hS ; jsig II>I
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
    push qword [rbp+32]
    push qword [rbp-32]
    push qword [rbp-40]
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_toArray_1__hA__xStringA ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_structureKeys_2__hOA ; jsig III>I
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
f_GDInstructionVariables__m_structureKeys_2__pOA__xAny_StringA: ; jsig III>I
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
    call f_ArrayList__new_0 ; jsig >I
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
    mov rax, [rbp-24]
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
    xor eax, eax
    mov [rbp-56], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
.L3:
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
    jl .L5
    jmp .L4
.L5:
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
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    inc qword [rbp-56]
    push qword [rbp-8]
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-72]
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    push qword [rbp-32]
    push qword [rbp-72]
    call f_jm_add_1__hS ; jsig II>I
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
    jmp .L9
.L7:
    cmp qword [g_jexc], 0
    je .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
.L9:
    jmp .L3
.L4:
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
    push qword [rbp+32]
    call f_GDInstructionVariables__uget_dynamic ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_containsKey_1__hO__xAny ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
    push qword [rbp+32]
    call f_GDInstructionVariables__uget_dynamic ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hO__xAny ; jsig II>I
    add rsp, 16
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
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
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
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L14:
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
.L15:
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
    jnz .L17
    jmp .L16
.L17:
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
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
    push qword [rbp-8]
    push qword [rbp-32]
    push qword [rbp-72]
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L20
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-72]
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L20
    mov eax, 1
    jmp .L21
.L20:
    xor eax, eax
.L21:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L19
    push qword [rbp-32]
    push qword [rbp-72]
    call f_jm_add_1__hS ; jsig II>I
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
    jmp .L23
.L19:
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
.L23:
    jmp .L15
.L16:
    push qword [rbp-40]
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
    jmp .L26
.L12:
    cmp qword [g_jexc], 0
    je .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L27:
.L26:
    push qword [rbp-8]
    push qword [rbp-32]
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_toArray_1__hA__xStringA ; jsig II>I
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
f_GDInstructionVariables__m_count_2__pOS__xAny_String: ; jsig III>I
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
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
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
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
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
    jz .L5
    push qword [rbp-8]
    push qword [rbp-32]
    call f_Array__s_getLength_1__hO__xAny ; jsig I>I
    add rsp, 8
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
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Map
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jcast_Map ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_ArrayList
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jcast_ArrayList ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_BasicArrayList
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jcast_BasicArrayList ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Number
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L12
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_String
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L12
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Boolean
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
.L12:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    xor eax, eax
    mov [rbp-40], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    push qword [rbp-32]
    call f_Object__m_getClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getDeclaredFields_0 ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    xor eax, eax
    mov [rbp-64], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
.L14:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    mov rax, [rbp-64]
    push rax
    push qword [rbp-56]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L16
    jmp .L15
.L16:
    push qword [rbp-56]
    push qword [rbp-64]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
    push qword [rbp-80]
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
    inc qword [rbp-64]
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jm_getModifiers_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Modifier__s_isPublic_1__hI ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L19
    push qword [rbp-80]
    call f_jm_getModifiers_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Modifier__s_isStatic_1__hI ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L19
    push qword [rbp+32]
    push qword [rbp-32]
    push qword [rbp-80]
    call f_jm_getName_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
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
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
    jmp .L21
.L18:
    cmp qword [g_jexc], 0
    je .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L22:
.L21:
    jmp .L14
.L15:
    push qword [rbp-48]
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
    push qword [rbp-8]
    push qword [rbp-40]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDInstructionVariables__m_removeAt_3__pOSI__xAny_String_int: ; jsig IIII>I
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
    push qword [rbp-8]
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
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
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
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
    push qword [rbp-8]
    push qword [rbp-40]
    call f_Object__m_getClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isArray_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L6
    push qword [rbp-40]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_BasicArrayList
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L6
    push qword [rbp-40]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_ArrayList
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L6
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
    push 0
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
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_count_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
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
    cmp qword [rbp-32], 0
    jge .L11
    push 0
    mov rax, [rbp-48]
    add rax, [rbp-32]
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    jmp .L12
.L11:
    mov rax, [rbp-32]
.L12:
    mov [rbp-56], rax
    cmp rax, [rbp-48]
    jl .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
    push qword [rbp-40]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_ArrayList
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L14
    push qword [rbp-40]
    call f_jcast_ArrayList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_removeAt_1 ; jsig II>I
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
.L14:
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-56]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push 0
    call f_jm_resize_5__hOSIDZ__xAny_String_int_double_boolean ; jsig IIIIII>I
    add rsp, 48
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
; jstr 435f5add5ac7ababe23c 15 69 120 112 101 99 116 101 100 32 97 114 114 97 121 32
f_GDInstructionVariables__m_resize_5__pOSIDZ__xAny_String_int_double_boolean: ; jsig IIIIII>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    cmp qword [rbp-48], 0
    jz .L2
    push qword [rbp+56]
    push qword [rbp-16]
    push qword [rbp-24]
    push 1
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    mov rax, [rbp-40]
    mov rcx, [rbp-56]
    mov rcx, [rcx*8+8]
    mov [rcx*8+0], rax
    mov rax, [rbp-56]
    push rax
    call f_jm_set_3__hOSA__xAny_String_doubleA ; jsig IIII>I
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
.L2:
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
    push qword [rbp+56]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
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
    push qword [rbp+56]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_count_2__hOS__xAny_String ; jsig III>I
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
    cmp qword [rbp-48], 0
    jnz .L8
    cmp qword [rbp-32], 0
    jl .L9
    mov rax, [rbp-32]
    cmp rax, [rbp-64]
    jl .L8
.L9:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp-56]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_BasicArrayList
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    push qword [rbp-56]
    call f_jcast_BasicArrayList ; jsig I>I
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
    cmp qword [rbp-48], 0
    jz .L12
    push qword [rbp-80]
    push qword [rbp-40]
    call f_Double__s_valueOf_1__hD ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hO__xDouble ; jsig II>I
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
    push qword [rbp-80]
    push qword [rbp-32]
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_remove_1__hO__xINT ; jsig II>I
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
.L14:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp-56]
    call f_Object__m_getClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getComponentType_0 ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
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
    cmp qword [rbp-72], 0
    jne .L17
    lea rax, [jlso_435f5add5ac7ababe23c]
    shr rax, 3
    push rax
    push qword [rbp-24]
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
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
.L17:
    push qword [rbp-72]
    cmp qword [rbp-48], 0
    jz .L19
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    jmp .L20
.L19:
    mov rax, [rbp-64]
    sub rax, 1
    movsxd rax, eax
.L20:
    push rax
    call f_Array__s_newInstance_2__hOI__xClass_int ; jsig II>I
    add rsp, 16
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
    cmp qword [rbp-48], 0
    jz .L22
    push qword [rbp-56]
    push 0
    push qword [rbp-80]
    push 0
    push qword [rbp-64]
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
    push qword [rbp-80]
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-40]
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDInstructionVariables__s_convert_2__hOO__xClass_DOUBLE ; jsig II>I
    add rsp, 16
    push rax
    call f_Array__s_set_3__hOIO__xAny_int_Any ; jsig III>I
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
.L22:
    push qword [rbp-56]
    push 0
    push qword [rbp-80]
    push 0
    push qword [rbp-32]
    call f_jr_arraycopy ; jsig IIIII>I
    add rsp, 40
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
    push qword [rbp-56]
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-80]
    push qword [rbp-32]
    mov rax, [rbp-64]
    sub rax, [rbp-32]
    movsxd rax, eax
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_arraycopy ; jsig IIIII>I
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
    push qword [rbp+56]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-80]
    call f_jm_set_3__hOSO__xAny_String_Any ; jsig IIII>I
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
; jstr 6f119f5d7f02577416e6 15 71 68 71 97 109 101 76 97 121 101 114 76 105 115 116
; jstr 79e9cd12b3e7f5875e88 6 79 102 76 105 115 116
f_GDInstructionVariables__m_collect_3__pOSO__xAny_String_ArrayList: ; jsig IIII>I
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
    lea rax, [jlso_6f119f5d7f02577416e6]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+40]
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jcast_BasicArrayList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_collectList_2__hOO__xBasicArrayList_ArrayList ; jsig III>I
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
    jmp .L5
.L4:
    push qword [rbp-8]
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-40]
    lea rax, [jlso_79e9cd12b3e7f5875e88]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp+40]
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-40]
    lea rax, [jlso_79e9cd12b3e7f5875e88]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jcast_BasicArrayList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_collectList_2__hOO__xBasicArrayList_ArrayList ; jsig III>I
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
.L6:
    cmp qword [g_jexc], 0
    je .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L10
.L9:
    push qword [rbp-16]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDSceneGlobals
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    push qword [rbp-16]
    call f_jcast_GDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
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
    push qword [rbp-8]
    push qword [rbp-56]
    call f_jgetf_layerListMap__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    push qword [rbp+40]
    push qword [rbp-56]
    call f_jgetf_layerListMap__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    call f_jm_collectList_2__hOO ; jsig III>I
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
    jmp .L15
.L13:
    cmp qword [g_jexc], 0
    je .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
.L15:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L11:
.L10:
.L8:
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
f_GDInstructionVariables__m_collectList_2__pOO__xBasicArrayList_ArrayList: ; jsig III>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    xor eax, eax
    mov [rbp-40], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    mov rax, 1
    mov [rbp-56], rax
.L1:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-56], 0
    jnz .L3
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
.L3:
    mov qword [rbp-56], 0
    push qword [rbp-8]
    mov rax, [rbp-40]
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
    mov [rbp-64], rax
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_get_1__hI__xint ; jsig II>I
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
    push qword [rbp-72]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDGameLayer
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp-24]
    push qword [rbp-72]
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hO__xGDGameLayer ; jsig II>I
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
.L6:
    push qword [rbp-72]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_BasicArrayList
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    push qword [rbp+32]
    push qword [rbp-72]
    call f_jcast_BasicArrayList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_collectList_2__hOO__xBasicArrayList_ArrayList ; jsig III>I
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
.L8:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L1
.L2:
    push qword [rbp-32]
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

