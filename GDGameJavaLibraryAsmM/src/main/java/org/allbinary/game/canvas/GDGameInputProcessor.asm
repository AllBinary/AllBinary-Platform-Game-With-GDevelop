;
; AllBinary Open License Version 1
; Copyright (c) 2022 AllBinary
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
; jpackage org.allbinary.game.canvas

; jclass GDGameInputProcessor extends Object
; jfield GDGameInputProcessor logUtil gameInputStrings heldLetters currentLetters digitEvents physicalSpace physicalControl gameKeyEventList removalGameKeyEventList keyEventList removalKeyEventList playerGameInput
; jreflect GDGameInputProcessor logUtil:20:LogUtil gameInputStrings:18:GameInputStrings heldLetters:18:boolean[] currentLetters:2:ConcurrentLinkedQueue digitEvents:18:GameKeyEvent[] physicalSpace:18:GameKeyEvent physicalControl:18:GameKeyEvent gameKeyEventList:18:BasicArrayList removalGameKeyEventList:18:BasicArrayList keyEventList:18:BasicArrayList removalKeyEventList:18:BasicArrayList playerGameInput:18:PlayerGameInput
; jfref GDGameInputProcessor logUtil:LogUtil gameInputStrings:GameInputStrings heldLetters:boolean[] currentLetters:ConcurrentLinkedQueue digitEvents:GameKeyEvent[] physicalSpace:GameKeyEvent physicalControl:GameKeyEvent gameKeyEventList:BasicArrayList removalGameKeyEventList:BasicArrayList keyEventList:BasicArrayList removalKeyEventList:BasicArrayList playerGameInput:PlayerGameInput
section .data
g_GDGameInputProcessor__sinit: dq 0
g_GDGameInputProcessor__sv_LETTER_SCENES: dq 0
section .text
f_GDGameInputProcessor__sget_LETTER_SCENES: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGameInputProcessor__clinit ; jsig >I
    push qword [g_GDGameInputProcessor__sv_LETTER_SCENES]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameInputProcessor__sset_LETTER_SCENES: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGameInputProcessor__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDGameInputProcessor__sv_LETTER_SCENES]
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
g_GDGameInputProcessor__sv_NO_LETTERS: dq 0
section .text
f_GDGameInputProcessor__sget_NO_LETTERS: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGameInputProcessor__clinit ; jsig >I
    push qword [g_GDGameInputProcessor__sv_NO_LETTERS]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameInputProcessor__sset_NO_LETTERS: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGameInputProcessor__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDGameInputProcessor__sv_NO_LETTERS]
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
g_GDGameInputProcessor__sv_activeLetters: dq 0
section .text
f_GDGameInputProcessor__sget_activeLetters: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGameInputProcessor__clinit ; jsig >I
    push qword [g_GDGameInputProcessor__sv_activeLetters]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameInputProcessor__sset_activeLetters: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGameInputProcessor__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDGameInputProcessor__sv_activeLetters]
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
g_GDGameInputProcessor__sv_boundLetters: dq 0
section .text
f_GDGameInputProcessor__sget_boundLetters: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGameInputProcessor__clinit ; jsig >I
    mov rax, [g_GDGameInputProcessor__sv_boundLetters]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameInputProcessor__sset_boundLetters: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGameInputProcessor__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDGameInputProcessor__sv_boundLetters], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDGameInputProcessor__sv_SPACE: dq 0
section .text
f_GDGameInputProcessor__sget_SPACE: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGameInputProcessor__clinit ; jsig >I
    push qword [g_GDGameInputProcessor__sv_SPACE]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameInputProcessor__sset_SPACE: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGameInputProcessor__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDGameInputProcessor__sv_SPACE]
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
g_GDGameInputProcessor__sv_CONTROL: dq 0
section .text
f_GDGameInputProcessor__sget_CONTROL: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGameInputProcessor__clinit ; jsig >I
    push qword [g_GDGameInputProcessor__sv_CONTROL]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameInputProcessor__sset_CONTROL: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGameInputProcessor__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDGameInputProcessor__sv_CONTROL]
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
g_GDGameInputProcessor__sv_RETURN: dq 0
section .text
f_GDGameInputProcessor__sget_RETURN: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGameInputProcessor__clinit ; jsig >I
    push qword [g_GDGameInputProcessor__sv_RETURN]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameInputProcessor__sset_RETURN: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGameInputProcessor__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDGameInputProcessor__sv_RETURN]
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
g_GDGameInputProcessor__sv_DIGITS: dq 0
section .text
f_GDGameInputProcessor__sget_DIGITS: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGameInputProcessor__clinit ; jsig >I
    push qword [g_GDGameInputProcessor__sv_DIGITS]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameInputProcessor__sset_DIGITS: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGameInputProcessor__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDGameInputProcessor__sv_DIGITS]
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
f_GDGameInputProcessor__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDGameInputProcessor__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDGameInputProcessor__sinit], 1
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
    lea rax, [g_GDGameInputProcessor__sv_LETTER_SCENES]
    push rax
    call f_WeakHashMap__new_0 ; jsig >I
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
    lea rax, [g_GDGameInputProcessor__sv_NO_LETTERS]
    push rax
    call f_ConcurrentLinkedQueue__new_0 ; jsig >I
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
    lea rax, [g_GDGameInputProcessor__sv_activeLetters]
    push rax
    call f_GDGameInputProcessor__sget_NO_LETTERS ; jsig >I
    push rax
    call f_jr_sset ; jsig II>I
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
    lea rax, [g_GDGameInputProcessor__sv_SPACE]
    push rax
    push 32
    call f_GDGameInputProcessor_PhysicalKey__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_sset ; jsig II>I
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
    lea rax, [g_GDGameInputProcessor__sv_CONTROL]
    push rax
    push 17
    call f_GDGameInputProcessor_PhysicalKey__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_sset ; jsig II>I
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
    lea rax, [g_GDGameInputProcessor__sv_RETURN]
    push rax
    call f_Canvas__sget_KEY_NUM0 ; jsig >I
    push rax
    call f_GDGameInputProcessor_PhysicalKey__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_sset ; jsig II>I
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
    lea rax, [g_GDGameInputProcessor__sv_DIGITS]
    push rax
    call f_GDGameInputProcessor__s_createDigitKeys_0 ; jsig >I
    push rax
    call f_jr_sset ; jsig II>I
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
f_GDGameInputProcessor__initFields: ; jsig I>I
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
    call f_LogUtil__s_getInstance_0 ; jsig >I
    push rax
    call f_GDGameInputProcessor__uset_logUtil ; jsig II>I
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
    call f_GameInputStrings__s_getInstance_0 ; jsig >I
    push rax
    call f_GDGameInputProcessor__uset_gameInputStrings ; jsig II>I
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
    push 26
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDGameInputProcessor__uset_heldLetters ; jsig II>I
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
    call f_GDGameInputProcessor__sget_NO_LETTERS ; jsig >I
    push rax
    call f_GDGameInputProcessor__uset_currentLetters ; jsig II>I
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
    push qword [rbp+16]
    call f_jm_createDigitEvents_0__of_org_dallbinary_dgame_dcanvas_dGDGameInputProcessor ; jsig I>I
    add rsp, 8
    push rax
    call f_GDGameInputProcessor__uset_digitEvents ; jsig II>I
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
    push qword [rbp+16]
    push 0
    call f_GDGameInputProcessor__sget_SPACE ; jsig >I
    push rax
    call f_jgetf_code__of_org_dallbinary_dgame_dcanvas_dGDGameInputProcessor_iPhysicalKey ; jsig I>I
    add rsp, 8
    push rax
    call f_GameKeyEvent__s_createEvent_3__hOII ; jsig III>I
    add rsp, 24
    push rax
    call f_GDGameInputProcessor__uset_physicalSpace ; jsig II>I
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
    push qword [rbp+16]
    push 0
    call f_GDGameInputProcessor__sget_CONTROL ; jsig >I
    push rax
    call f_jgetf_code__of_org_dallbinary_dgame_dcanvas_dGDGameInputProcessor_iPhysicalKey ; jsig I>I
    add rsp, 8
    push rax
    call f_GameKeyEvent__s_createEvent_3__hOII ; jsig III>I
    add rsp, 24
    push rax
    call f_GDGameInputProcessor__uset_physicalControl ; jsig II>I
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
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_GDGameInputProcessor__uset_gameKeyEventList ; jsig II>I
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
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_GDGameInputProcessor__uset_removalGameKeyEventList ; jsig II>I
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_GDGameInputProcessor__uset_keyEventList ; jsig II>I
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig >I
    push rax
    call f_GDGameInputProcessor__uset_removalKeyEventList ; jsig II>I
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameInputProcessor__uget_keyEventList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameInputProcessor__uget_removalKeyEventList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameInputProcessor__uget_gameKeyEventList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameInputProcessor__uget_removalGameKeyEventList ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_PlayerInput__new_5 ; jsig IIIII>I
    add rsp, 40
    push rax
    call f_GDGameInputProcessor__uset_playerGameInput ; jsig II>I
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
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameInputProcessor__init_0: ; jsig I>I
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
    call f_GDGameInputProcessor__initFields ; jsig I>I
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
f_GDGameInputProcessor__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDGameInputProcessor__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDGameInputProcessor
    push jsize_GDGameInputProcessor
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDGameInputProcessor__init_0 ; jsig I>I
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
f_GDGameInputProcessor__s_enqueueBoundLetter_2__pIZ: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 24
    call f_GDGameInputProcessor__clinit ; jsig >I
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
    cmp qword [rbp-16], 65
    jl .L4
    cmp qword [rbp-16], 90
    jg .L4
    call f_GDGameInputProcessor__sget_boundLetters ; jsig >I
    push rax
    push 1
    mov rax, [rbp-16]
    sub rax, 65
    movsxd rax, eax
    push rax
    call f_jishl ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    and rax, rcx
    test rax, rax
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
    push 0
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
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_GDGameInputProcessor__s_enqueueLetter_2__hIZ__xint_boolean ; jsig II>I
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
f_GDGameInputProcessor__s_registerLetterInput_1__pO: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    call f_GDGameInputProcessor__clinit ; jsig >I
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
    call f_GDGameInputProcessor__sget_LETTER_SCENES ; jsig >I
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
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-32]
    call f_jr_lock ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_GDGameInputProcessor__sget_LETTER_SCENES ; jsig >I
    push rax
    push qword [rbp-16]
    call f_jm_containsKey_1__hO__xGDSceneGlobals ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    call f_GDGameInputProcessor__sget_LETTER_SCENES ; jsig >I
    push rax
    push qword [rbp-16]
    call f_ConcurrentLinkedQueue__new_0 ; jsig >I
    push rax
    call f_jm_put_2__hOO__xGDSceneGlobals_ConcurrentLinkedQueue ; jsig III>I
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
    push qword [rbp-24]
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
f_GDGameInputProcessor__s_enqueueLetter_2__pIZ: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 40
    call f_GDGameInputProcessor__clinit ; jsig >I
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
    call f_GDGameInputProcessor__sget_activeLetters ; jsig >I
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
    push qword [rbp-8]
    mov rax, [rbp-32]
    push rax
    call f_GDGameInputProcessor__sget_NO_LETTERS ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L5
    cmp qword [rbp-16], 65
    jl .L5
    cmp qword [rbp-16], 90
    jle .L3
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
    push qword [rbp-32]
    cmp qword [rbp-24], 0
    jz .L8
    mov rax, [rbp-16]
    jmp .L9
.L8:
    xor eax, eax
    sub rax, [rbp-16]
    movsxd rax, eax
.L9:
    push rax
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_offer_1__hO ; jsig II>I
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
f_GDGameInputProcessor__m_processLetters_2__pOO__xGDSceneGlobals_AllBinaryLayerManager: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 128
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
    xor eax, eax
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-16]
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_polledLetterMask_0 ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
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
    mov [rbp-56], rax
    call f_GDGameInputProcessor__sget_LETTER_SCENES ; jsig >I
    push rax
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
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-64]
    call f_jr_lock ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    cmp qword [rbp-48], 0
    je .L4
    call f_GDGameInputProcessor__sget_LETTER_SCENES ; jsig >I
    push rax
    push qword [rbp-16]
    call f_jm_containsKey_1__hO__xGDSceneGlobals ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L4
    mov eax, 1
    jmp .L5
.L4:
    xor eax, eax
.L5:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp-16]
    call f_GDGameInputProcessor__s_registerLetterInput_1__hO__xGDSceneGlobals ; jsig I>I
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
    jmp .L7
.L3:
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
    call f_GDGameInputProcessor__sget_LETTER_SCENES ; jsig >I
    push rax
    push qword [rbp-16]
    call f_jm_containsKey_1__hO__xGDSceneGlobals ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    mov rax, 97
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
    cmp qword [rbp-72], 122
    jg .L14
    mov rax, [rbp-72]
    push rax
    push qword [rbp-16]
    call f_jgetf_inputProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L14
    mov eax, 1
    jmp .L15
.L14:
    xor eax, eax
.L15:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L13
    jmp .L11
.L13:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_inputProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDRGameInputProcessor
    call f_jisa ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp-16]
    call f_GDGameInputProcessor__s_registerLetterInput_1__hO__xGDSceneGlobals ; jsig I>I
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
    jmp .L11
    jmp .L18
.L16:
    cmp qword [g_jexc], 0
    je .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
.L18:
    jmp .L10
.L11:
    cmp qword [g_jexc], 0
    je .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
    jmp .L21
.L9:
    cmp qword [g_jexc], 0
    je .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L22:
.L21:
    push qword [rbp-40]
    lea rax, [rbp-32]
    push rax
    call f_GDGameInputProcessor__sget_LETTER_SCENES ; jsig >I
    push rax
    push qword [rbp-16]
    call f_GDGameInputProcessor__sget_NO_LETTERS ; jsig >I
    push rax
    call f_jm_getOrDefault_2__hOO ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_lset ; jsig III>I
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
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDGameInputProcessor__uget_currentLetters ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-32]
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L24
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L25:
    cmp qword [rbp-64], 0
    jnz .L27
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L27:
    mov qword [rbp-64], 0
    push qword [rbp-8]
    mov rax, [rbp-56]
    push rax
    push qword [rbp+32]
    call f_GDGameInputProcessor__uget_heldLetters ; jsig I>I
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
    jnz .L28
    jmp .L26
.L28:
    push qword [rbp+32]
    call f_GDGameInputProcessor__uget_heldLetters ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    push 0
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
    jmp .L25
.L26:
    cmp qword [g_jexc], 0
    je .L30
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L30:
    push qword [rbp+32]
    push qword [rbp-32]
    call f_GDGameInputProcessor__uset_currentLetters ; jsig II>I
    add rsp, 16
.L24:
    push qword [rbp-32]
    call f_GDGameInputProcessor__sset_activeLetters ; jsig I>I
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
    push qword [rbp-8]
    mov rax, [rbp-32]
    push rax
    call f_GDGameInputProcessor__sget_NO_LETTERS ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L32
    push 0
    call f_GDGameInputProcessor__sset_boundLetters ; jsig I>I
    add rsp, 8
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
    cmp qword [g_jexc], 0
    je .L35
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L35:
.L34:
    push qword [rbp-32]
    call f_jm_poll_0 ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    cmp qword [rbp-56], 0
    je .L37
    push qword [rbp-56]
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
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
    push qword [rbp-16]
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-56]
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    test rax, rax
    setg al
    movzx eax, al
    push rax
    call f_jm_key_2__hIZ__xint_boolean ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L39
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L39:
    push qword [rbp+32]
    call f_GDGameInputProcessor__uget_heldLetters ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-64]
    sub rax, 65
    movsxd rax, eax
    push rax
    push qword [rbp-56]
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    test rax, rax
    setg al
    movzx eax, al
    push rax
    call f_jr_aset ; jsig III>I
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
.L37:
    mov rax, [rbp-48]
    mov [rbp-64], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    xor eax, eax
    mov [rbp-80], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-88], rax
    mov rax, 1
    mov [rbp-96], rax
.L41:
    push qword [rbp-88]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-96], 0
    jnz .L43
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L43:
    mov qword [rbp-96], 0
    push qword [rbp-8]
    mov rax, [rbp-80]
    push rax
    push qword [rbp+32]
    call f_GDGameInputProcessor__uget_heldLetters ; jsig I>I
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
    jnz .L44
    jmp .L42
.L44:
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
    mov rax, 97
    add rax, [rbp-80]
    movsxd rax, eax
    mov [rbp-112], rax
    push qword [rbp-8]
    mov rax, [rbp-112]
    push rax
    push qword [rbp-16]
    call f_jgetf_inputProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L48
    push qword [rbp-16]
    call f_jgetf_inputProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-112]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDRGameInputProcessor
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L46
.L48:
    mov eax, 1
    jmp .L47
.L46:
    xor eax, eax
.L47:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L45
    jmp .L41
    jmp .L49
.L45:
    cmp qword [g_jexc], 0
    je .L50
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L50:
.L49:
    mov rax, [rbp-64]
    push rax
    push 1
    push qword [rbp-80]
    call f_jishl ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    or rax, rcx
    mov [rbp-64], rax
    cmp qword [rbp-56], 0
    je .L51
    push qword [rbp-56]
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 65
    add rax, [rbp-80]
    movsxd rax, eax
    mov rcx, rax
    xor eax, eax
    sub rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L51
    mov eax, 1
    jmp .L52
.L51:
    xor eax, eax
.L52:
    mov [rbp-120], rax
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDGameInputProcessor__uget_heldLetters ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L55
    cmp qword [rbp-120], 0
    jnz .L55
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
    jmp .L41
    jmp .L57
.L54:
    cmp qword [g_jexc], 0
    je .L58
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L58:
.L57:
    push qword [rbp+32]
    push 0
    push qword [rbp-112]
    call f_GameKeyEvent__s_createEvent_3__hOII ; jsig III>I
    add rsp, 24
    mov [rbp-128], rax
    push qword [rbp-128]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    cmp qword [rbp-120], 0
    jz .L60
    push qword [rbp-16]
    call f_jgetf_inputProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-112]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push qword [rbp-128]
    call f_jm_processReleasedEvent_2__hOO__xAllBinaryLayerManager_GameKeyEvent ; jsig III>I
    add rsp, 24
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
    jmp .L62
.L60:
    push qword [rbp-16]
    call f_jgetf_inputProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-112]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push qword [rbp-128]
    call f_jm_processEvent_2__hOO__xAllBinaryLayerManager_GameKeyEvent ; jsig III>I
    add rsp, 24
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
.L62:
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L41
.L42:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L64
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L64:
    push qword [rbp-64]
    call f_GDGameInputProcessor__sset_boundLetters ; jsig I>I
    add rsp, 8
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
f_GDGameInputProcessor__s_createDigitKeys_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    call f_GDGameInputProcessor__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push 10
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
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
    push qword [rbp-16]
    push 0
    call f_GDGameInputProcessor__sget_RETURN ; jsig >I
    push rax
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
    mov rax, 1
    mov [rbp-24], rax
    mov rax, 1
    mov [rbp-32], rax
.L3:
    cmp qword [rbp-32], 0
    jnz .L5
    mov rax, [rbp-24]
    add rax, 1
    movsxd rax, eax
    mov [rbp-24], rax
.L5:
    mov qword [rbp-32], 0
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp-16]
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
    jnz .L6
    jmp .L4
.L6:
    push qword [rbp-16]
    push qword [rbp-24]
    call f_Canvas__sget_KEY_NUM0 ; jsig >I
    add rax, [rbp-24]
    movsxd rax, eax
    push rax
    call f_GDGameInputProcessor_PhysicalKey__new_1 ; jsig I>I
    add rsp, 8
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
    jmp .L3
.L4:
    cmp qword [g_jexc], 0
    je .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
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
f_GDGameInputProcessor__m_createDigitEvents_0: ; jsig I>I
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
    call f_GDGameInputProcessor__sget_DIGITS ; jsig >I
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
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
    xor eax, eax
    mov [rbp-32], rax
    mov rax, 1
    mov [rbp-40], rax
.L2:
    cmp qword [rbp-40], 0
    jnz .L4
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    mov [rbp-32], rax
.L4:
    mov qword [rbp-40], 0
    push qword [rbp-8]
    mov rax, [rbp-32]
    push rax
    push qword [rbp-16]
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
    jnz .L5
    jmp .L3
.L5:
    push qword [rbp-16]
    push qword [rbp-32]
    push qword [rbp+16]
    push 0
    call f_GDGameInputProcessor__sget_DIGITS ; jsig >I
    push rax
    push qword [rbp-32]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_code__of_org_dallbinary_dgame_dcanvas_dGDGameInputProcessor_iPhysicalKey ; jsig I>I
    add rsp, 8
    push rax
    call f_GameKeyEvent__s_createEvent_3__hOII ; jsig III>I
    add rsp, 24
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
    jmp .L2
.L3:
    cmp qword [g_jexc], 0
    je .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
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
f_GDGameInputProcessor__s_enqueueDigit_2__pIZ: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 24
    call f_GDGameInputProcessor__clinit ; jsig >I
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
    call f_GDGameInputProcessor__sget_DIGITS ; jsig >I
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    call f_jm_enqueue_1__hZ__xboolean__of_org_dallbinary_dgame_dcanvas_dGDGameInputProcessor_iPhysicalKey ; jsig II>I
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
f_GDGameInputProcessor__s_enqueueControl_1__pZ: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDGameInputProcessor__clinit ; jsig >I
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
    call f_GDGameInputProcessor__sget_CONTROL ; jsig >I
    push rax
    push qword [rbp-16]
    call f_jm_enqueue_1__hZ__xboolean__of_org_dallbinary_dgame_dcanvas_dGDGameInputProcessor_iPhysicalKey ; jsig II>I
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
f_GDGameInputProcessor__s_enqueueSpace_1__pZ: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDGameInputProcessor__clinit ; jsig >I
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
    call f_GDGameInputProcessor__sget_SPACE ; jsig >I
    push rax
    push qword [rbp-16]
    call f_jm_enqueue_1__hZ__xboolean__of_org_dallbinary_dgame_dcanvas_dGDGameInputProcessor_iPhysicalKey ; jsig II>I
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
f_GDGameInputProcessor__s_enqueueReturn_1__pZ: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDGameInputProcessor__clinit ; jsig >I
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
    call f_GDGameInputProcessor__sget_RETURN ; jsig >I
    push rax
    push qword [rbp-16]
    call f_jm_enqueue_1__hZ__xboolean__of_org_dallbinary_dgame_dcanvas_dGDGameInputProcessor_iPhysicalKey ; jsig II>I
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
f_GDGameInputProcessor__m_process_2__pOO__xAllBinaryLayerManager_Animation: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    call f_SpecialAnimation__s_getInstance_0 ; jsig >I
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
    call f_jcast_GDSpecialAnimation ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getGlobals_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp+32]
    push qword [rbp-32]
    push qword [rbp-16]
    call f_jm_processLetters_2__hOO__xGDSceneGlobals_AllBinaryLayerManager__of_org_dallbinary_dgame_dcanvas_dGDGameInputProcessor ; jsig III>I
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
    call f_GDGameInputProcessor__sget_SPACE ; jsig >I
    push rax
    push qword [rbp-32]
    push qword [rbp-16]
    push qword [rbp+32]
    call f_GDGameInputProcessor__uget_physicalSpace ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_process_3__hOOO__of_org_dallbinary_dgame_dcanvas_dGDGameInputProcessor_iPhysicalKey ; jsig IIII>I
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
    call f_GDGameInputProcessor__sget_CONTROL ; jsig >I
    push rax
    push qword [rbp-32]
    push qword [rbp-16]
    push qword [rbp+32]
    call f_GDGameInputProcessor__uget_physicalControl ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_process_3__hOOO__of_org_dallbinary_dgame_dcanvas_dGDGameInputProcessor_iPhysicalKey ; jsig IIII>I
    add rsp, 32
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
    mov [rbp-40], rax
    mov rax, 1
    mov [rbp-48], rax
.L8:
    cmp qword [rbp-48], 0
    jnz .L10
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
.L10:
    mov qword [rbp-48], 0
    push qword [rbp-8]
    mov rax, [rbp-40]
    push rax
    call f_GDGameInputProcessor__sget_DIGITS ; jsig >I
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
    jnz .L11
    jmp .L9
.L11:
    call f_GDGameInputProcessor__sget_DIGITS ; jsig >I
    push rax
    push qword [rbp-40]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    push qword [rbp-16]
    push qword [rbp+32]
    call f_GDGameInputProcessor__uget_digitEvents ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_process_3__hOOO__of_org_dallbinary_dgame_dcanvas_dGDGameInputProcessor_iPhysicalKey ; jsig IIII>I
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
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp+32]
    call f_GDGameInputProcessor__uget_gameKeyEventList ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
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
    xor eax, eax
    mov [rbp-64], rax
    mov rax, 1
    mov [rbp-72], rax
.L15:
    cmp qword [rbp-72], 0
    jnz .L17
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    mov [rbp-64], rax
.L17:
    mov qword [rbp-72], 0
    mov rax, [rbp-64]
    cmp rax, [rbp-56]
    jl .L18
    jmp .L16
.L18:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+32]
    call f_GDGameInputProcessor__uget_gameKeyEventList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GameKeyEvent ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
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
    push qword [rbp-32]
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getKey_0 ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jm_key_2__hIZ__xint_boolean ; jsig III>I
    add rsp, 24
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
    push qword [rbp-32]
    call f_jgetf_inputProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getKey_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_processEvent_2__hOO__xAllBinaryLayerManager_GameKeyEvent ; jsig III>I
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
    jmp .L15
.L16:
    push qword [rbp+32]
    call f_GDGameInputProcessor__uget_removalGameKeyEventList ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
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
    xor eax, eax
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L23:
    cmp qword [rbp-80], 0
    jnz .L25
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
.L25:
    mov qword [rbp-80], 0
    mov rax, [rbp-72]
    cmp rax, [rbp-64]
    jl .L26
    jmp .L24
.L26:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+32]
    call f_GDGameInputProcessor__uget_removalGameKeyEventList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GameKeyEvent ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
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
    push qword [rbp-32]
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getKey_0 ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jm_key_2__hIZ__xint_boolean ; jsig III>I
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
    push qword [rbp-32]
    call f_jgetf_inputProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getKey_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_processReleasedEvent_2__hOO__xAllBinaryLayerManager_GameKeyEvent ; jsig III>I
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
    jmp .L23
.L24:
    xor eax, eax
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp+32]
    call f_GDGameInputProcessor__uget_keyEventList ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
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
    cmp qword [rbp-88], 0
    jle .L31
    push qword [rbp-80]
    lea rax, [rbp-72]
    push rax
    push qword [rbp+32]
    call f_GDGameInputProcessor__uget_keyEventList ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_Integer ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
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
    push qword [rbp-32]
    call f_jgetf_anyKeyProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    call f_jm_process_2__hOO__xAllBinaryLayerManager_Integer ; jsig III>I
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
.L31:
    xor eax, eax
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L34:
    cmp qword [rbp-104], 0
    jnz .L36
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L36:
    mov qword [rbp-104], 0
    mov rax, [rbp-96]
    cmp rax, [rbp-88]
    jl .L37
    jmp .L35
.L37:
    push qword [rbp-80]
    lea rax, [rbp-72]
    push rax
    push qword [rbp+32]
    call f_GDGameInputProcessor__uget_keyEventList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_Integer ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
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
    push qword [rbp-32]
    call f_jgetf_unmappedInputProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jm_intValue_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    call f_jm_process_2__hOO__xAllBinaryLayerManager_Integer ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L39
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L39:
    jmp .L34
.L35:
    push qword [rbp+32]
    call f_GDGameInputProcessor__uget_removalKeyEventList ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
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
    xor eax, eax
    mov [rbp-104], rax
    mov rax, 1
    mov [rbp-112], rax
.L41:
    cmp qword [rbp-112], 0
    jnz .L43
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    mov [rbp-104], rax
.L43:
    mov qword [rbp-112], 0
    mov rax, [rbp-104]
    cmp rax, [rbp-96]
    jl .L44
    jmp .L42
.L44:
    push qword [rbp-80]
    lea rax, [rbp-72]
    push rax
    push qword [rbp+32]
    call f_GDGameInputProcessor__uget_removalKeyEventList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_Integer ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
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
    push qword [rbp-32]
    call f_jgetf_unmappedInputProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jm_intValue_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    call f_jm_processReleased_2__hOO__xAllBinaryLayerManager_Integer ; jsig III>I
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
    jmp .L41
.L42:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_processInput_1__hO__xAllBinaryLayerManager ; jsig II>I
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
f_GDGameInputProcessor__m_processInput_1__pO__xAllBinaryLayerManager: ; jsig II>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
.L1:
    push qword [rbp+24]
    call f_GDGameInputProcessor__uget_playerGameInput ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_update_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L4
    push jcid_Exception
    call f_jr_catch ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    call f_jr_excTake ; jsig >I
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
    call f_CommonStrings__s_getInstance_0 ; jsig >I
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
    push qword [rbp+24]
    call f_GDGameInputProcessor__uget_logUtil ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_EXCEPTION ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDGameInputProcessor__uget_gameInputStrings ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_PROCESS_INPUT ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOU ; jsig IIII>I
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
    push qword [rbp-40]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L4:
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
f_GDGameInputProcessor__m_getPlayerGameInput_0: ; jsig I>I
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
    call f_GDGameInputProcessor__uget_playerGameInput ; jsig I>I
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
f_GDGameInputProcessor__m_getGameKeyEventList_0: ; jsig I>I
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
    call f_GDGameInputProcessor__uget_gameKeyEventList ; jsig I>I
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

; jclass GDGameInputProcessor_PhysicalKey extends Object
; jfield GDGameInputProcessor_PhysicalKey code edges bound held
; jreflect GDGameInputProcessor_PhysicalKey code:18:int edges:18:ConcurrentLinkedQueue bound:66:boolean held:2:boolean
; jprim GDGameInputProcessor_PhysicalKey code bound held
; jfref GDGameInputProcessor_PhysicalKey edges:ConcurrentLinkedQueue
; jouter GDGameInputProcessor_PhysicalKey GDGameInputProcessor
section .data
g_GDGameInputProcessor_PhysicalKey__sinit: dq 0
section .text
f_GDGameInputProcessor_PhysicalKey__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDGameInputProcessor_PhysicalKey__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDGameInputProcessor_PhysicalKey__sinit], 1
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
f_GDGameInputProcessor_PhysicalKey__initFields: ; jsig I>I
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
    call f_ConcurrentLinkedQueue__new_0 ; jsig >I
    push rax
    call f_GDGameInputProcessor_PhysicalKey__uset_edges ; jsig II>I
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
f_GDGameInputProcessor_PhysicalKey__init_1: ; jsig II>I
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
    call f_GDGameInputProcessor_PhysicalKey__initFields ; jsig I>I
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
    call f_GDGameInputProcessor_PhysicalKey__uset_code ; jsig II>I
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
f_GDGameInputProcessor_PhysicalKey__new_1: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDGameInputProcessor_PhysicalKey__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDGameInputProcessor_PhysicalKey
    push jsize_GDGameInputProcessor_PhysicalKey
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GDGameInputProcessor_PhysicalKey__init_1 ; jsig II>I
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
f_GDGameInputProcessor_PhysicalKey__m_enqueue_1__pZ: ; jsig II>I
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
    call f_GDGameInputProcessor_PhysicalKey__uget_bound ; jsig I>I
    add rsp, 8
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
.L1:
    push qword [rbp+24]
    call f_GDGameInputProcessor_PhysicalKey__uget_edges ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_Boolean__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_offer_1__hO__xBOOLEAN ; jsig II>I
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
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameInputProcessor_PhysicalKey__m_process_3__pOOO__xGDSceneGlobals_AllBinaryLayerManager_GameKeyEvent: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp-16]
    call f_jgetf_inputProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDGameInputProcessor_PhysicalKey__uget_code ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDRGameInputProcessor
    call f_jisa ; jsig II>I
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
    push qword [rbp-8]
    cmp qword [rbp-40], 0
    jnz .L3
    push qword [rbp-16]
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDGameInputProcessor_PhysicalKey__uget_code ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_pollsPhysicalKey_1__hI__xint ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L3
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
    push qword [rbp+40]
    call f_GDGameInputProcessor_PhysicalKey__uget_bound ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp+40]
    push 0
    call f_GDGameInputProcessor_PhysicalKey__uset_bound ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    call f_GDGameInputProcessor_PhysicalKey__uget_edges ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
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
.L5:
    push qword [rbp+40]
    push 0
    call f_GDGameInputProcessor_PhysicalKey__uset_held ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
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
    push qword [rbp+40]
    push 1
    call f_GDGameInputProcessor_PhysicalKey__uset_bound ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    call f_GDGameInputProcessor_PhysicalKey__uget_edges ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_poll_0 ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    cmp qword [rbp-48], 0
    je .L10
    push qword [rbp+40]
    push qword [rbp-48]
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    push rax
    call f_GDGameInputProcessor_PhysicalKey__uset_held ; jsig II>I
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
    push qword [rbp-16]
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDGameInputProcessor_PhysicalKey__uget_code ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDGameInputProcessor_PhysicalKey__uget_held ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_key_2__hIZ__xint_boolean ; jsig III>I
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
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDGameInputProcessor_PhysicalKey__uget_held ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L14
    cmp qword [rbp-40], 0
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
    push qword [rbp-16]
    call f_jgetf_inputProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDGameInputProcessor_PhysicalKey__uget_code ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_processReleasedEvent_2__hOO__xAllBinaryLayerManager_GameKeyEvent ; jsig III>I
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
.L13:
.L10:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDGameInputProcessor_PhysicalKey__uget_held ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L18
    cmp qword [rbp-40], 0
    jz .L18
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
    push qword [rbp-16]
    call f_jgetf_inputProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDGameInputProcessor_PhysicalKey__uget_code ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_processEvent_2__hOO__xAllBinaryLayerManager_GameKeyEvent ; jsig III>I
    add rsp, 24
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

