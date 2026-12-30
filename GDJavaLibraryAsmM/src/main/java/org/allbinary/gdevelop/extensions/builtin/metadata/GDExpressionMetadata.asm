;
; GDevelop to AllBinary Core
; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights
; reserved. This project is released under the MIT License.
; Generated Code Do Not Modify
; jpackage org.allbinary.gdevelop.extensions.builtin.metadata

; jclass GDExpressionMetadata extends Object
; jfield GDExpressionMetadata stringUtil parameterFactory returnType fullname description group smallIconFilename extensionNamespace isPrivate parameterMetadataList shown helpPath
; jreflect GDExpressionMetadata stringUtil:18:StringUtil parameterFactory:18:GDParameterFactory returnType:17:String fullname:17:String description:17:String group:17:String smallIconFilename:17:String extensionNamespace:17:String isPrivate:17:boolean parameterMetadataList:17:BasicArrayList shown:1:boolean helpPath:1:String
; jprim GDExpressionMetadata isPrivate shown
; jfref GDExpressionMetadata stringUtil:StringUtil parameterFactory:GDParameterFactory returnType:String fullname:String description:String group:String smallIconFilename:String extensionNamespace:String parameterMetadataList:BasicArrayList helpPath:String
section .data
g_GDExpressionMetadata__sinit: dq 0
section .text
f_GDExpressionMetadata__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDExpressionMetadata__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDExpressionMetadata__sinit], 1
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
f_GDExpressionMetadata__initFields: ; jsig I>I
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
    call f_StringUtil__s_getInstance_0 ; jsig >I
    push rax
    call f_GDExpressionMetadata__uset_stringUtil ; jsig II>I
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
    call f_GDParameterFactory__s_getInstance_0 ; jsig >I
    push rax
    call f_GDExpressionMetadata__uset_parameterFactory ; jsig II>I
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
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_GDExpressionMetadata__uset_parameterMetadataList ; jsig II>I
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
    call f_StringUtil__s_getInstance_0 ; jsig >I
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I>I
    add rsp, 8
    push rax
    call f_GDExpressionMetadata__uset_helpPath ; jsig II>I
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
f_GDExpressionMetadata__init_7: ; jsig IIIIIIII>I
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
    push qword [rbp+72]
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
    push qword [rbp+72]
    call f_GDExpressionMetadata__initFields ; jsig I>I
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
    push qword [rbp+72]
    push qword [rbp-16]
    call f_GDExpressionMetadata__uset_returnType ; jsig II>I
    add rsp, 16
    push qword [rbp+72]
    push qword [rbp-24]
    call f_GDExpressionMetadata__uset_extensionNamespace ; jsig II>I
    add rsp, 16
    push qword [rbp+72]
    push qword [rbp-40]
    call f_GDExpressionMetadata__uset_fullname ; jsig II>I
    add rsp, 16
    push qword [rbp+72]
    push qword [rbp-48]
    call f_GDExpressionMetadata__uset_description ; jsig II>I
    add rsp, 16
    push qword [rbp+72]
    push qword [rbp-56]
    call f_GDExpressionMetadata__uset_group ; jsig II>I
    add rsp, 16
    push qword [rbp+72]
    push 1
    call f_GDExpressionMetadata__uset_shown ; jsig II>I
    add rsp, 16
    push qword [rbp+72]
    push qword [rbp-64]
    call f_GDExpressionMetadata__uset_smallIconFilename ; jsig II>I
    add rsp, 16
    push qword [rbp+72]
    push 0
    call f_GDExpressionMetadata__uset_isPrivate ; jsig II>I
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
f_GDExpressionMetadata__new_7: ; jsig IIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDExpressionMetadata__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDExpressionMetadata
    push jsize_GDExpressionMetadata
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+64]
    push qword [rbp+56]
    push qword [rbp+48]
    push qword [rbp+40]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDExpressionMetadata__init_7 ; jsig IIIIIIII>I
    add rsp, 64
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
f_GDExpressionMetadata__m_addParameter_4__pSSSZ: ; jsig IIIII>I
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
    call f_GDExpressionMetadata__uget_parameterFactory ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_isObject_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L3
    push qword [rbp+48]
    call f_GDExpressionMetadata__uget_parameterFactory ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_isBehavior_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
.L3:
    push qword [rbp-32]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp+48]
    call f_GDExpressionMetadata__uget_stringUtil ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I>I
    add rsp, 8
    jmp .L5
.L4:
    push qword [rbp+48]
    call f_GDExpressionMetadata__uget_extensionNamespace ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jr_concat ; jsig II>I
    add rsp, 16
.L5:
    jmp .L2
.L1:
    mov rax, [rbp-32]
.L2:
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
    push qword [rbp-16]
    push qword [rbp-48]
    push qword [rbp-40]
    push qword [rbp-24]
    push 0
    call f_GDParameterMetadata__new_5 ; jsig IIIII>I
    add rsp, 40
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
    push qword [rbp+48]
    call f_GDExpressionMetadata__uget_parameterMetadataList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_add_1__hO__xGDParameterMetadata ; jsig II>I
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
    push qword [rbp+48]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDExpressionMetadata__m_addCodeOnlyParameter_2__pSS: ; jsig III>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    push 0
    push qword [rbp+32]
    call f_GDExpressionMetadata__uget_stringUtil ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_GDParameterMetadata__new_5 ; jsig IIIII>I
    add rsp, 40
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
    push qword [rbp+32]
    call f_GDExpressionMetadata__uget_parameterMetadataList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_add_1__hO__xGDParameterMetadata ; jsig II>I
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
    push qword [rbp+32]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDExpressionMetadata__m_setHidden_0: ; jsig I>I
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
    call f_GDExpressionMetadata__uset_shown ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push qword [rbp+16]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

