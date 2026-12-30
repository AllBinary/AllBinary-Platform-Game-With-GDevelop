;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
;
; By agreeing to this license you and any business entity you represent are
; legally bound to the AllBinary Open License Version 1 legal agreement.
;
; You may obtain the AllBinary Open License Version 1 legal agreement from
; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;
; Created By: Travis Berthelot
;
; Generated Code Do Not Modify
; jpackage org.allbinary.game.gd.input

; jclass GDGameGameInputMappingFactory extends Object
; jfield GDGameGameInputMappingFactory gameInputMappingArray
; jreflect GDGameGameInputMappingFactory gameInputMappingArray:2:GameInputMapping[]
; jfref GDGameGameInputMappingFactory gameInputMappingArray:GameInputMapping[]
section .data
g_GDGameGameInputMappingFactory__sinit: dq 0
g_GDGameGameInputMappingFactory__sv_SINGLETON: dq 0
section .text
f_GDGameGameInputMappingFactory__sget_SINGLETON: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGameGameInputMappingFactory__clinit ; jsig >I
    push qword [g_GDGameGameInputMappingFactory__sv_SINGLETON]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameGameInputMappingFactory__sset_SINGLETON: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGameGameInputMappingFactory__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDGameGameInputMappingFactory__sv_SINGLETON]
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
f_GDGameGameInputMappingFactory__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDGameGameInputMappingFactory__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDGameGameInputMappingFactory__sinit], 1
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
    lea rax, [g_GDGameGameInputMappingFactory__sv_SINGLETON]
    push rax
    call f_GDGameGameInputMappingFactory__new_0 ; jsig >I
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
f_GDGameGameInputMappingFactory__initFields: ; jsig I>I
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
    push 7
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_GDGameGameInputMappingFactory__uset_gameInputMappingArray ; jsig II>I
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
f_GDGameGameInputMappingFactory__s_getInstance_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GDGameGameInputMappingFactory__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GDGameGameInputMappingFactory__sget_SINGLETON ; jsig >I
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 894495d637698196348d 4 70 105 114 101
; jstr eefc319184bd4fce570e 2 85 112
; jstr 6861eefc7e645ef24ca7 4 76 101 102 116
; jstr f8241dd6e8e5f7836553 5 82 105 103 104 116
; jstr c675e6b15e5c5d21a871 4 68 111 119 110
; jstr c4a0a94d5fe3faa7c33a 8 90 111 111 109 32 79 117 116
; jstr b398ffca1db85f0cf2dd 7 90 111 111 109 32 73 110
f_GDGameGameInputMappingFactory__init_0: ; jsig I>I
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
    call f_GDGameGameInputMappingFactory__initFields ; jsig I>I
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
    call f_GameKeyFactory__s_getInstance_0 ; jsig >I
    mov [rbp-16], rax
    push qword [rbp-16]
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
    push qword [rbp+16]
    call f_GDGameGameInputMappingFactory__uget_gameInputMappingArray ; jsig I>I
    add rsp, 8
    push rax
    push 0
    lea rax, [jlso_894495d637698196348d]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jgetf_KEY_NUM1 ; jsig I>I
    add rsp, 8
    push rax
    call f_GameInputMapping__new_2 ; jsig II>I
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
    push qword [rbp+16]
    call f_GDGameGameInputMappingFactory__uget_gameInputMappingArray ; jsig I>I
    add rsp, 8
    push rax
    push 1
    lea rax, [jlso_eefc319184bd4fce570e]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jgetf_UP ; jsig I>I
    add rsp, 8
    push rax
    call f_GameInputMapping__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aset ; jsig III>I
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
    push qword [rbp+16]
    call f_GDGameGameInputMappingFactory__uget_gameInputMappingArray ; jsig I>I
    add rsp, 8
    push rax
    push 2
    lea rax, [jlso_6861eefc7e645ef24ca7]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jgetf_LEFT ; jsig I>I
    add rsp, 8
    push rax
    call f_GameInputMapping__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aset ; jsig III>I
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
    push qword [rbp+16]
    call f_GDGameGameInputMappingFactory__uget_gameInputMappingArray ; jsig I>I
    add rsp, 8
    push rax
    push 3
    lea rax, [jlso_f8241dd6e8e5f7836553]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jgetf_RIGHT ; jsig I>I
    add rsp, 8
    push rax
    call f_GameInputMapping__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aset ; jsig III>I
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
    call f_GDGameGameInputMappingFactory__uget_gameInputMappingArray ; jsig I>I
    add rsp, 8
    push rax
    push 4
    lea rax, [jlso_c675e6b15e5c5d21a871]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jgetf_DOWN ; jsig I>I
    add rsp, 8
    push rax
    call f_GameInputMapping__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aset ; jsig III>I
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
    push qword [rbp+16]
    call f_GDGameGameInputMappingFactory__uget_gameInputMappingArray ; jsig I>I
    add rsp, 8
    push rax
    push 5
    lea rax, [jlso_c4a0a94d5fe3faa7c33a]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jgetf_KEY_NUM3 ; jsig I>I
    add rsp, 8
    push rax
    call f_GameInputMapping__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aset ; jsig III>I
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
    push qword [rbp+16]
    call f_GDGameGameInputMappingFactory__uget_gameInputMappingArray ; jsig I>I
    add rsp, 8
    push rax
    push 6
    lea rax, [jlso_b398ffca1db85f0cf2dd]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jgetf_KEY_NUM0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GameInputMapping__new_2 ; jsig II>I
    add rsp, 16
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
f_GDGameGameInputMappingFactory__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDGameGameInputMappingFactory__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDGameGameInputMappingFactory
    push jsize_GDGameGameInputMappingFactory
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDGameGameInputMappingFactory__init_0 ; jsig I>I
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
f_GDGameGameInputMappingFactory__m_get_0: ; jsig I>I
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
    call f_GDGameGameInputMappingFactory__uget_gameInputMappingArray ; jsig I>I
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

