;
; GDevelop to AllBinary Core
; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights
; reserved. This project is released under the MIT License.
; Generated Code Do Not Modify
; jpackage org.allbinary.gdevelop.json.event.builtin

; jclass GDForEachChildVariableEvent extends GDStandardEvent
; jfield GDForEachChildVariableEvent valueIteratorVariableName keyIteratorVariableName iterableVariableName
; jreflect GDForEachChildVariableEvent valueIteratorVariableName:17:String keyIteratorVariableName:17:String iterableVariableName:17:String
; jfref GDForEachChildVariableEvent valueIteratorVariableName:String keyIteratorVariableName:String iterableVariableName:String
section .data
g_GDForEachChildVariableEvent__sinit: dq 0
section .text
f_GDForEachChildVariableEvent__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDForEachChildVariableEvent__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDForEachChildVariableEvent__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    call f_GDStandardEvent__clinit ; jsig >I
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
f_GDForEachChildVariableEvent__initFields: ; jsig I>I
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
f_GDForEachChildVariableEvent__init_2: ; jsig III>I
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
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_GDStandardEvent__init_2 ; jsig III>I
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
    push qword [rbp+32]
    call f_GDForEachChildVariableEvent__initFields ; jsig I>I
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
    call f_GDProjectStrings__s_getInstance_0 ; jsig >I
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
    push qword [rbp+32]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jgetf_VALUE_ITERATOR_VARIABLE_NAME__of_org_dallbinary_dgdevelop_djson_dGDProjectStrings ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getString_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_GDForEachChildVariableEvent__uset_valueIteratorVariableName ; jsig II>I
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
    push qword [rbp+32]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jgetf_KEY_ITERATOR_VARIABLE_NAME__of_org_dallbinary_dgdevelop_djson_dGDProjectStrings ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getString_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_GDForEachChildVariableEvent__uset_keyIteratorVariableName ; jsig II>I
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
    push qword [rbp+32]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jgetf_ITERABLE_VARIABLE_NAME__of_org_dallbinary_dgdevelop_djson_dGDProjectStrings ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getString_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_GDForEachChildVariableEvent__uset_iterableVariableName ; jsig II>I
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
f_GDForEachChildVariableEvent__new_2: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDForEachChildVariableEvent__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDForEachChildVariableEvent
    push jsize_GDForEachChildVariableEvent
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDForEachChildVariableEvent__init_2 ; jsig III>I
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

