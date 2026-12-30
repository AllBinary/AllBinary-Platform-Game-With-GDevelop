;
; GDevelop to AllBinary Core
; Copyright 2021 Travis Berthelot (travisberthelot@allbinary.com). All rights
; reserved. This project is released under the MIT License.
; Generated Code Do Not Modify
; jpackage org.allbinary.gdevelop.extensions.builtin.metadata

; jclass GDBehaviorMetadata extends Object
; jfield GDBehaviorMetadata commonSeps parameterFactory extensionNamespace aname fullname defaultName description group icon24x24 className behavior behaviorsSharedData conditionInstructionMetadataList actionInstructionMetadataList nameToConditionInstructionMetadataMap nameToActionInstructionMetadataMap nameToExpressionMetadataMap nameToStrExpressionMetadataMap
; jreflect GDBehaviorMetadata commonSeps:18:CommonSeps parameterFactory:18:GDParameterFactory extensionNamespace:17:String aname:17:String fullname:17:String defaultName:17:String description:17:String group:17:String icon24x24:17:String className:17:String behavior:17:GDProjectBehavior behaviorsSharedData:17:GDProjectBehaviorsSharedData conditionInstructionMetadataList:17:BasicArrayList actionInstructionMetadataList:17:BasicArrayList nameToConditionInstructionMetadataMap:18:ABHashMap nameToActionInstructionMetadataMap:18:ABHashMap nameToExpressionMetadataMap:18:ABHashMap nameToStrExpressionMetadataMap:18:ABHashMap
; jfref GDBehaviorMetadata commonSeps:CommonSeps parameterFactory:GDParameterFactory extensionNamespace:String aname:String fullname:String defaultName:String description:String group:String icon24x24:String className:String behavior:GDProjectBehavior behaviorsSharedData:GDProjectBehaviorsSharedData conditionInstructionMetadataList:BasicArrayList actionInstructionMetadataList:BasicArrayList nameToConditionInstructionMetadataMap:ABHashMap nameToActionInstructionMetadataMap:ABHashMap nameToExpressionMetadataMap:ABHashMap nameToStrExpressionMetadataMap:ABHashMap
section .data
g_GDBehaviorMetadata__sinit: dq 0
g_GDBehaviorMetadata__sv_RETURN_: dq 0
section .text
f_GDBehaviorMetadata__sget_RETURN_: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDBehaviorMetadata__clinit ; jsig >I
    push qword [g_GDBehaviorMetadata__sv_RETURN_]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDBehaviorMetadata__sset_RETURN_: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDBehaviorMetadata__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDBehaviorMetadata__sv_RETURN_]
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
section .data
g_GDBehaviorMetadata__sv_COMPARE_: dq 0
section .text
f_GDBehaviorMetadata__sget_COMPARE_: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDBehaviorMetadata__clinit ; jsig >I
    push qword [g_GDBehaviorMetadata__sv_COMPARE_]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDBehaviorMetadata__sset_COMPARE_: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDBehaviorMetadata__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDBehaviorMetadata__sv_COMPARE_]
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
; jstr 73c6f0b62728d4b92dd8 7 82 101 116 117 114 110 32
; jstr 459e12d2058a8126404b 8 67 111 109 112 97 114 101 32
f_GDBehaviorMetadata__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDBehaviorMetadata__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDBehaviorMetadata__sinit], 1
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
    lea rax, [g_GDBehaviorMetadata__sv_RETURN_]
    push rax
    lea rax, [jlso_73c6f0b62728d4b92dd8]
    shr rax, 3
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
    lea rax, [g_GDBehaviorMetadata__sv_COMPARE_]
    push rax
    lea rax, [jlso_459e12d2058a8126404b]
    shr rax, 3
    push rax
    call f_jr_sset ; jsig II>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDBehaviorMetadata__initFields: ; jsig I>I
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
    call f_CommonSeps__s_getInstance_0 ; jsig >I
    push rax
    call f_GDBehaviorMetadata__uset_commonSeps ; jsig II>I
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
    call f_GDBehaviorMetadata__uset_parameterFactory ; jsig II>I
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
    call f_GDBehaviorMetadata__uset_conditionInstructionMetadataList ; jsig II>I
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
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_GDBehaviorMetadata__uset_actionInstructionMetadataList ; jsig II>I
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
    call f_ABHashMap__new_0 ; jsig >I
    push rax
    call f_GDBehaviorMetadata__uset_nameToConditionInstructionMetadataMap ; jsig II>I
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
    call f_ABHashMap__new_0 ; jsig >I
    push rax
    call f_GDBehaviorMetadata__uset_nameToActionInstructionMetadataMap ; jsig II>I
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
    call f_ABHashMap__new_0 ; jsig >I
    push rax
    call f_GDBehaviorMetadata__uset_nameToExpressionMetadataMap ; jsig II>I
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
    call f_ABHashMap__new_0 ; jsig >I
    push rax
    call f_GDBehaviorMetadata__uset_nameToStrExpressionMetadataMap ; jsig II>I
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
f_GDBehaviorMetadata__init_10: ; jsig IIIIIIIIIII>I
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
    mov rax, [rbp+88]
    mov [rbp-16], rax
    mov rax, [rbp+80]
    mov [rbp-24], rax
    mov rax, [rbp+72]
    mov [rbp-32], rax
    mov rax, [rbp+64]
    mov [rbp-40], rax
    mov rax, [rbp+56]
    mov [rbp-48], rax
    mov rax, [rbp+48]
    mov [rbp-56], rax
    mov rax, [rbp+40]
    mov [rbp-64], rax
    mov rax, [rbp+32]
    mov [rbp-72], rax
    mov rax, [rbp+24]
    mov [rbp-80], rax
    mov rax, [rbp+16]
    mov [rbp-88], rax
    push qword [rbp+96]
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
    push qword [rbp+96]
    call f_GDBehaviorMetadata__initFields ; jsig I>I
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
    push qword [rbp+96]
    push qword [rbp-16]
    call f_GDBehaviorMetadata__uset_extensionNamespace ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-24]
    call f_GDBehaviorMetadata__uset_aname ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-32]
    call f_GDBehaviorMetadata__uset_fullname ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-40]
    call f_GDBehaviorMetadata__uset_defaultName ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-48]
    call f_GDBehaviorMetadata__uset_description ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-56]
    call f_GDBehaviorMetadata__uset_group ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-64]
    call f_GDBehaviorMetadata__uset_icon24x24 ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-72]
    call f_GDBehaviorMetadata__uset_className ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-80]
    call f_GDBehaviorMetadata__uset_behavior ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-88]
    call f_GDBehaviorMetadata__uset_behaviorsSharedData ; jsig II>I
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
f_GDBehaviorMetadata__new_10: ; jsig IIIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDBehaviorMetadata__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDBehaviorMetadata
    push jsize_GDBehaviorMetadata
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+88]
    push qword [rbp+80]
    push qword [rbp+72]
    push qword [rbp+64]
    push qword [rbp+56]
    push qword [rbp+48]
    push qword [rbp+40]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDBehaviorMetadata__init_10 ; jsig IIIIIIIIIII>I
    add rsp, 88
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
f_GDBehaviorMetadata__m_addCondition_7__pSSSSSSS: ; jsig IIIIIIII>I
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
    call f_GDBehaviorMetadata__uget_extensionNamespace ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    mov rax, [rbp-16]
    jmp .L2
.L1:
    push qword [rbp+72]
    call f_GDBehaviorMetadata__uget_extensionNamespace ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_concat ; jsig II>I
    add rsp, 16
.L2:
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp+72]
    call f_GDBehaviorMetadata__uget_extensionNamespace ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-64]
    call f_GDInstructionMetadata__new_8 ; jsig IIIIIIII>I
    add rsp, 64
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp+72]
    call f_GDBehaviorMetadata__uget_conditionInstructionMetadataList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_add_1__hO__xGDInstructionMetadata ; jsig II>I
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
    push qword [rbp-80]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDBehaviorMetadata__m_addAction_7__pSSSSSSS: ; jsig IIIIIIII>I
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
    call f_GDBehaviorMetadata__uget_extensionNamespace ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    mov rax, [rbp-16]
    jmp .L2
.L1:
    push qword [rbp+72]
    call f_GDBehaviorMetadata__uget_extensionNamespace ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_concat ; jsig II>I
    add rsp, 16
.L2:
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp+72]
    call f_GDBehaviorMetadata__uget_extensionNamespace ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-64]
    call f_GDInstructionMetadata__new_8 ; jsig IIIIIIII>I
    add rsp, 64
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp+72]
    call f_GDBehaviorMetadata__uget_actionInstructionMetadataList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_add_1__hO__xGDInstructionMetadata ; jsig II>I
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
    push qword [rbp-80]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDBehaviorMetadata__m_addScopedCondition_7__pSSSSSSS: ; jsig IIIIIIII>I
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
    call f_StringBuilder__new_0 ; jsig >I
    push rax
    push qword [rbp+72]
    call f_jm_getName_0__of_org_dallbinary_dgdevelop_dextensions_dbuiltin_dmetadata_dGDBehaviorMetadata ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPlatformExtension__s_getInstance_0 ; jsig >I
    push rax
    call f_jgetf_NAMESPACE_SEP__of_org_dallbinary_dgdevelop_dextensions_dGDPlatformExtension ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp+72]
    call f_GDBehaviorMetadata__uget_extensionNamespace ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-64]
    call f_GDInstructionMetadata__new_8 ; jsig IIIIIIII>I
    add rsp, 64
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp+72]
    call f_GDBehaviorMetadata__uget_nameToConditionInstructionMetadataMap ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_put_2__hSO__xString_GDInstructionMetadata ; jsig III>I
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
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDBehaviorMetadata__m_addScopedAction_7__pSSSSSSS: ; jsig IIIIIIII>I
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
    call f_StringBuilder__new_0 ; jsig >I
    push rax
    push qword [rbp+72]
    call f_jm_getName_0__of_org_dallbinary_dgdevelop_dextensions_dbuiltin_dmetadata_dGDBehaviorMetadata ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPlatformExtension__s_getInstance_0 ; jsig >I
    push rax
    call f_jgetf_NAMESPACE_SEP__of_org_dallbinary_dgdevelop_dextensions_dGDPlatformExtension ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp+72]
    call f_GDBehaviorMetadata__uget_extensionNamespace ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-64]
    call f_GDInstructionMetadata__new_8 ; jsig IIIIIIII>I
    add rsp, 64
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp+72]
    call f_GDBehaviorMetadata__uget_nameToActionInstructionMetadataMap ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_put_2__hSO__xString_GDInstructionMetadata ; jsig III>I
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
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDBehaviorMetadata__m_addExpression_5__pSSSSS: ; jsig IIIIII>I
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
    call f_GDBehaviorMetadata__uget_parameterFactory ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_NUMBER__of_org_dallbinary_dgdevelop_dextensions_dbuiltin_dmetadata_dGDParameterFactory ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+56]
    call f_GDBehaviorMetadata__uget_extensionNamespace ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    call f_GDExpressionMetadata__new_7 ; jsig IIIIIII>I
    add rsp, 56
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
    push qword [rbp+56]
    call f_GDBehaviorMetadata__uget_nameToExpressionMetadataMap ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-56]
    call f_jm_put_2__hSO__xString_GDExpressionMetadata ; jsig III>I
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
    push qword [rbp-56]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDBehaviorMetadata__m_addStrExpression_5__pSSSSS: ; jsig IIIIII>I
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
    call f_GDBehaviorMetadata__uget_parameterFactory ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_STRING__of_org_dallbinary_dgdevelop_dextensions_dbuiltin_dmetadata_dGDParameterFactory ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+56]
    call f_GDBehaviorMetadata__uget_extensionNamespace ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    call f_GDExpressionMetadata__new_7 ; jsig IIIIIII>I
    add rsp, 56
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
    push qword [rbp+56]
    call f_GDBehaviorMetadata__uget_nameToStrExpressionMetadataMap ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-56]
    call f_jm_put_2__hSO__xString_GDExpressionMetadata ; jsig III>I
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
    push qword [rbp-56]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr d3ead10faa4a794d2c52 3 83 101 116
f_GDBehaviorMetadata__m_addExpressionAndConditionAndAction_7__pSSSSSSS: ; jsig IIIIIIII>I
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
    mov rax, [rbp-16]
    push rax
    push qword [rbp+72]
    call f_GDBehaviorMetadata__uget_parameterFactory ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_NUMBER__of_org_dallbinary_dgdevelop_dextensions_dbuiltin_dmetadata_dGDParameterFactory ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L1
    push qword [rbp+72]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_StringBuilder__new_0 ; jsig >I
    push rax
    call f_GDBehaviorMetadata__sget_RETURN_ ; jsig >I
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-40]
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+72]
    call f_GDBehaviorMetadata__uget_commonSeps ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_PERIOD ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    push qword [rbp-64]
    call f_jm_addExpression_5__hSSSSS__xString_String_String_String_String ; jsig IIIIII>I
    add rsp, 48
    jmp .L2
.L1:
    push qword [rbp+72]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_StringBuilder__new_0 ; jsig >I
    push rax
    call f_GDBehaviorMetadata__sget_RETURN_ ; jsig >I
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-40]
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+72]
    call f_GDBehaviorMetadata__uget_commonSeps ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_PERIOD ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    push qword [rbp-64]
    call f_jm_addStrExpression_5__hSSSSS__xString_String_String_String_String ; jsig IIIIII>I
    add rsp, 48
.L2:
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp+72]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_StringBuilder__new_0 ; jsig >I
    push rax
    call f_GDBehaviorMetadata__sget_COMPARE_ ; jsig >I
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-40]
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+72]
    call f_GDBehaviorMetadata__uget_commonSeps ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_PERIOD ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-64]
    push qword [rbp-64]
    call f_jm_addScopedCondition_7__hSSSSSSS__xString_String_String_String_String_String_String ; jsig IIIIIIII>I
    add rsp, 64
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp+72]
    lea rax, [jlso_d3ead10faa4a794d2c52]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    call f_StringBuilder__new_0 ; jsig >I
    push rax
    call f_GDBehaviorMetadata__sget_COMPARE_ ; jsig >I
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-40]
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+72]
    call f_GDBehaviorMetadata__uget_commonSeps ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_PERIOD ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-64]
    push qword [rbp-64]
    call f_jm_addScopedAction_7__hSSSSSSS__xString_String_String_String_String_String_String ; jsig IIIIIIII>I
    add rsp, 64
    mov [rbp-88], rax
    push qword [rbp-88]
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
    push qword [rbp-72]
    push qword [rbp-80]
    push qword [rbp-88]
    call f_GDMultipleInstructionMetadata__new_3 ; jsig III>I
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
f_GDBehaviorMetadata__m_getName_0: ; jsig I>I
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
    call f_GDBehaviorMetadata__uget_behavior ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_type__of_org_dallbinary_dgdevelop_dproject_dGDProjectBehavior ; jsig I>I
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

