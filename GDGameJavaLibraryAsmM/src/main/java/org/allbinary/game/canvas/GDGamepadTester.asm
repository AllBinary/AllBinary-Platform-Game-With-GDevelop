; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDGamepadTester extends Object
; jfield GDGamepadTester state controls sceneWidth sceneHeight width height player
; jreflect GDGamepadTester state:18:GDInstructionState controls:18:ArrayList sceneWidth:18:int sceneHeight:18:int width:18:int height:18:int player:16:int
; jprim GDGamepadTester sceneWidth sceneHeight width height player
; jfref GDGamepadTester state:GDInstructionState controls:ArrayList
section .data
g_GDGamepadTester__sinit: dq 0
g_GDGamepadTester__sv_NONE: dq 0
section .text
f_GDGamepadTester__sget_NONE: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGamepadTester__clinit ; jsig >I
    push qword [g_GDGamepadTester__sv_NONE]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGamepadTester__sset_NONE: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGamepadTester__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDGamepadTester__sv_NONE]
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
g_GDGamepadTester__sv_CELL: dq 0
section .text
f_GDGamepadTester__sget_CELL: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGamepadTester__clinit ; jsig >I
    mov rax, [g_GDGamepadTester__sv_CELL]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGamepadTester__sset_CELL: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGamepadTester__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDGamepadTester__sv_CELL], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDGamepadTester__sv_MARKER: dq 0
section .text
f_GDGamepadTester__sget_MARKER: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGamepadTester__clinit ; jsig >I
    mov rax, [g_GDGamepadTester__sv_MARKER]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGamepadTester__sset_MARKER: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGamepadTester__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDGamepadTester__sv_MARKER], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDGamepadTester__sv_TRAVEL: dq 0
section .text
f_GDGamepadTester__sget_TRAVEL: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGamepadTester__clinit ; jsig >I
    mov rax, [g_GDGamepadTester__sv_TRAVEL]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGamepadTester__sset_TRAVEL: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGamepadTester__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDGamepadTester__sv_TRAVEL], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDGamepadTester__sv_WHITE: dq 0
section .text
f_GDGamepadTester__sget_WHITE: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDGamepadTester__clinit ; jsig >I
    mov rax, [g_GDGamepadTester__sv_WHITE]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGamepadTester__sset_WHITE: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDGamepadTester__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDGamepadTester__sv_WHITE], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGamepadTester__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDGamepadTester__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDGamepadTester__sinit], 1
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
    lea rax, [g_GDGamepadTester__sv_NONE]
    push rax
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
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
    mov qword [g_GDGamepadTester__sv_CELL], 100
    mov qword [g_GDGamepadTester__sv_MARKER], 16
    mov qword [g_GDGamepadTester__sv_TRAVEL], 34
    mov qword [g_GDGamepadTester__sv_WHITE], 16777215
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
f_GDGamepadTester__initFields: ; jsig I>I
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
    call f_GDGamepadTester__uset_controls ; jsig II>I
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
f_GDGamepadTester__init_7: ; jsig IIIIIIII>I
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
    call f_GDGamepadTester__initFields ; jsig I>I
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
    call f_GDGamepadTester__uset_state ; jsig II>I
    add rsp, 16
    push qword [rbp+72]
    push qword [rbp-24]
    call f_GDGamepadTester__uset_player ; jsig II>I
    add rsp, 16
    push qword [rbp+72]
    push qword [rbp-40]
    call f_GDGamepadTester__uset_width ; jsig II>I
    add rsp, 16
    push qword [rbp+72]
    push qword [rbp-48]
    call f_GDGamepadTester__uset_height ; jsig II>I
    add rsp, 16
    push qword [rbp+72]
    push qword [rbp-56]
    call f_GDGamepadTester__uset_sceneWidth ; jsig II>I
    add rsp, 16
    push qword [rbp+72]
    push qword [rbp-64]
    call f_GDGamepadTester__uset_sceneHeight ; jsig II>I
    add rsp, 16
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    mov rax, [rbp-32]
    mov [rbp-80], rax
    push qword [rbp-80]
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
    xor eax, eax
    mov [rbp-88], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
.L4:
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    mov rax, [rbp-88]
    push rax
    push qword [rbp-80]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L6
    jmp .L5
.L6:
    push qword [rbp-80]
    push qword [rbp-88]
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
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
    inc qword [rbp-88]
    push qword [rbp-8]
    push qword [rbp-104]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    cmp rax, 5
    jne .L9
    push qword [rbp-104]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L9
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
    push qword [rbp+72]
    call f_GDGamepadTester__uget_controls ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-104]
    call f_GDGamepadTester_Control__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_add_1__hO__xGDGamepadTester_Control ; jsig II>I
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
    jmp .L4
.L5:
    push qword [rbp-72]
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
f_GDGamepadTester__new_7: ; jsig IIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDGamepadTester__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDGamepadTester
    push jsize_GDGamepadTester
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
    call f_GDGamepadTester__init_7 ; jsig IIIIIIII>I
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
f_GDGamepadTester__m_connected_0: ; jsig I>I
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
    call f_GDGamepadTester__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamepadTester__uget_player ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_gamepadType_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr f8241dd6e8e5f7836553 5 82 105 103 104 116
; jstr 6861eefc7e645ef24ca7 4 76 101 102 116
; jstr c675e6b15e5c5d21a871 4 68 111 119 110
; jstr eefc319184bd4fce570e 2 85 112
; jstr 9448684f2d1baafb0790 7 68 101 102 97 117 108 116
f_GDGamepadTester__m_direction_0: ; jsig I>I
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
    call f_GDGamepadTester__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamepadTester__uget_player ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_f8241dd6e8e5f7836553]
    shr rax, 3
    push rax
    call f_jm_buttonHeld_2__hIS__xint_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    lea rax, [jlso_f8241dd6e8e5f7836553]
    shr rax, 3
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
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGamepadTester__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamepadTester__uget_player ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_6861eefc7e645ef24ca7]
    shr rax, 3
    push rax
    call f_jm_buttonHeld_2__hIS__xint_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-8]
    lea rax, [jlso_6861eefc7e645ef24ca7]
    shr rax, 3
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L5
.L4:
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
    push qword [rbp+16]
    call f_GDGamepadTester__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamepadTester__uget_player ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_c675e6b15e5c5d21a871]
    shr rax, 3
    push rax
    call f_jm_buttonHeld_2__hIS__xint_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    push qword [rbp-8]
    lea rax, [jlso_c675e6b15e5c5d21a871]
    shr rax, 3
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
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
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGamepadTester__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamepadTester__uget_player ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_eefc319184bd4fce570e]
    shr rax, 3
    push rax
    call f_jm_buttonHeld_2__hIS__xint_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp-8]
    lea rax, [jlso_eefc319184bd4fce570e]
    shr rax, 3
    push rax
    call f_jr_fret ; jsig II>I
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
    lea rax, [jlso_9448684f2d1baafb0790]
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
; jstr f8241dd6e8e5f7836553 5 82 105 103 104 116
; jstr 6861eefc7e645ef24ca7 4 76 101 102 116
; jstr 66115f7b2b3ef46eb2b0 8 86 101 114 116 105 99 97 108
; jstr eb0f285ae9e00d2023e1 10 72 111 114 105 122 111 110 116 97 108
f_GDGamepadTester__m_offset_2__pZZ: ; jsig III>I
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
    call f_GDGamepadTester__sget_TRAVEL ; jsig >I
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp+32]
    call f_GDGamepadTester__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDGamepadTester__uget_player ; jsig I>I
    add rsp, 8
    push rax
    cmp qword [rbp-16], 0
    jz .L1
    lea rax, [jlso_f8241dd6e8e5f7836553]
    shr rax, 3
    jmp .L2
.L1:
    lea rax, [jlso_6861eefc7e645ef24ca7]
    shr rax, 3
.L2:
    push rax
    cmp qword [rbp-24], 0
    jz .L3
    lea rax, [jlso_66115f7b2b3ef46eb2b0]
    shr rax, 3
    jmp .L4
.L3:
    lea rax, [jlso_eb0f285ae9e00d2023e1]
    shr rax, 3
.L4:
    push rax
    call f_jm_axisValue_3__hISS__xint_String_String ; jsig IIII>I
    add rsp, 32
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
    call f_Math__s_roundFloat_1 ; jsig I>I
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
; jstr c18a9d21a76375397684 4 68 112 97 100
; jstr 1ec5ccfc23d10f2e03bd 6 67 117 114 115 111 114
; jstr 7c3de64ea46a51d7dabd 10 82 105 103 104 116 83 116 105 99 107
; jstr 413ad7ab48d77d08691b 3 66 97 114
f_GDGamepadTester__m_draw_7__pOOIIDIS__xGraphics_GDGamepadTester_Control_int_int_double_int_String: ; jsig IIIIIIII>I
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
    push qword [rbp-8]
    lea rax, [jlso_c18a9d21a76375397684]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jgetf_name__of_org_dallbinary_dgame_dcanvas_dGDGamepadTester_iControl ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-64]
    push qword [rbp-24]
    call f_jgetf_frame__of_org_dallbinary_dgame_dcanvas_dGDGamepadTester_iControl ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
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
    push qword [rbp+72]
    call f_GDGamepadTester__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+72]
    call f_GDGamepadTester__uget_player ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jgetf_button__of_org_dallbinary_dgame_dcanvas_dGDGamepadTester_iControl ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_buttonHeld_2__hIS__xint_String ; jsig III>I
    add rsp, 24
    mov [rbp-72], rax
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
    call f_jgetf_x__of_org_dallbinary_dgame_dcanvas_dGDGamepadTester_iControl ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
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
    push qword [rbp-24]
    call f_jgetf_y__of_org_dallbinary_dgame_dcanvas_dGDGamepadTester_iControl ; jsig I>I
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
    call f_GDGamepadTester__sget_CELL ; jsig >I
    mov [rbp-96], rax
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
    call f_GDGamepadTester__sget_CELL ; jsig >I
    mov [rbp-104], rax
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
    lea rax, [jlso_1ec5ccfc23d10f2e03bd]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jgetf_frame__of_org_dallbinary_dgame_dcanvas_dGDGamepadTester_iControl ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    lea rax, [jlso_7c3de64ea46a51d7dabd]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jgetf_name__of_org_dallbinary_dgame_dcanvas_dGDGamepadTester_iControl ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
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
    lea rax, [rbp-96]
    push rax
    call f_GDGamepadTester__sget_MARKER ; jsig >I
    push rax
    call f_jasg ; jsig II>I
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
    lea rax, [rbp-104]
    push rax
    call f_GDGamepadTester__sget_MARKER ; jsig >I
    push rax
    call f_jasg ; jsig II>I
    add rsp, 16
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
    lea rax, [rbp-80]
    push rax
    mov rax, [rbp-80]
    push rax
    call f_GDGamepadTester__sget_CELL ; jsig >I
    sub rax, [rbp-96]
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+72]
    push qword [rbp-112]
    push 0
    call f_jm_offset_2__hZZ__xboolean_boolean ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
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
    jz .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
    lea rax, [rbp-88]
    push rax
    mov rax, [rbp-88]
    push rax
    call f_GDGamepadTester__sget_CELL ; jsig >I
    sub rax, [rbp-104]
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+72]
    push qword [rbp-112]
    push 1
    call f_jm_offset_2__hZZ__xboolean_boolean ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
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
    jz .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
    jmp .L17
.L11:
    cmp qword [g_jexc], 0
    je .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L19
.L18:
    push qword [rbp-8]
    lea rax, [jlso_413ad7ab48d77d08691b]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jgetf_frame__of_org_dallbinary_dgame_dcanvas_dGDGamepadTester_iControl ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L20
    cmp qword [rbp-72], 0
    jnz .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L21:
    mov rax, [rbp-80]
    add rax, 14
    movsxd rax, eax
    mov [rbp-80], rax
    mov rax, [rbp-88]
    add rax, 90
    movsxd rax, eax
    mov [rbp-88], rax
    mov qword [rbp-96], 72
    mov qword [rbp-104], 6
    jmp .L22
.L20:
    cmp qword [g_jexc], 0
    je .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L23:
.L22:
.L19:
.L17:
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-80]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-112], rax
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
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-88]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-120], rax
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
    mov rax, [rbp-96]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    mov [rbp-128], rax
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
    mov rax, [rbp-104]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    mov [rbp-136], rax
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
    cmp qword [rbp-72], 0
    jz .L29
    lea rax, [jlso_413ad7ab48d77d08691b]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jgetf_frame__of_org_dallbinary_dgame_dcanvas_dGDGamepadTester_iControl ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L29
    mov eax, 1
    jmp .L30
.L29:
    xor eax, eax
.L30:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L28
    push qword [rbp-16]
    mov rax, 4294425939
    movsxd rax, eax
    push rax
    call f_jm_setColor_1__hI__xint ; jsig II>I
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
    push qword [rbp-16]
    push qword [rbp-112]
    push qword [rbp-120]
    push qword [rbp-128]
    push qword [rbp-136]
    call f_jm_fillRect_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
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
.L28:
    cmp qword [g_jexc], 0
    je .L34
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L34:
.L33:
    push qword [rbp-8]
    cmp qword [rbp-56], 255
    jne .L36
    mov rax, [rbp-128]
    push rax
    push qword [rbp-24]
    call f_jgetf_image__of_org_dallbinary_dgame_dcanvas_dGDGamepadTester_iControl ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getSource_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L36
    mov rax, [rbp-136]
    push rax
    push qword [rbp-24]
    call f_jgetf_image__of_org_dallbinary_dgame_dcanvas_dGDGamepadTester_iControl ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getSource_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getHeight_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L36
    mov eax, 1
    jmp .L37
.L36:
    xor eax, eax
.L37:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L35
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jgetf_image__of_org_dallbinary_dgame_dcanvas_dGDGamepadTester_iControl ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getSource_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-112]
    push qword [rbp-120]
    call f_Graphics__sget_LEFT ; jsig >I
    push rax
    call f_Graphics__sget_TOP ; jsig >I
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jm_drawImage_4__hOIII ; jsig IIIII>I
    add rsp, 40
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
    jmp .L39
.L35:
    cmp qword [g_jexc], 0
    je .L40
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L41
.L40:
    push qword [rbp-24]
    call f_jgetf_image__of_org_dallbinary_dgame_dcanvas_dGDGamepadTester_iControl ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-112]
    push qword [rbp-120]
    push 0
    push qword [rbp-128]
    push qword [rbp-136]
    push qword [rbp-56]
    push 24
    call f_jishl ; jsig II>I
    add rsp, 16
    push rax
    call f_GDGamepadTester__sget_WHITE ; jsig >I
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jm_draw_7__hOIIIIII__xGraphics_int_int_int_int_int_int ; jsig IIIIIIII>I
    add rsp, 64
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
.L41:
.L39:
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
; jstr 972a7c1aa4bee026a3f6 1 80
; jstr b36e9d98194ba902f6b6 9 67 111 110 110 101 99 116 101 100
; jstr effb37a1546fd4c71823 12 68 105 115 99 111 110 110 101 99 116 101 100
f_GDGamepadTester__m_paint_4__pOOII__xGraphics_GDGameLayer_int_int: ; jsig IIIII>I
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
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_opacity__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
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
    cmp qword [rbp-48], 0
    jg .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-16]
    call f_jm_getClipWidth_0 ; jsig I>I
    add rsp, 8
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
    call f_jm_getClipHeight_0 ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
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
    push qword [rbp+48]
    call f_GDGamepadTester__uget_sceneWidth ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L5
    push qword [rbp+48]
    call f_GDGamepadTester__uget_sceneHeight ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L5
    cmp qword [rbp-56], 0
    jle .L5
    cmp qword [rbp-64], 0
    jle .L5
    mov rax, 4607182418800017408 ; 1.0
    push rax
    mov rax, [rbp-56]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+48]
    call f_GDGamepadTester__uget_sceneWidth ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-64]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+48]
    call f_GDGamepadTester__uget_sceneHeight ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    jmp .L6
.L5:
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
.L6:
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, [rbp-32]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    mov [rbp-80], rax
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
    mov rax, [rbp-40]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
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
    push qword [rbp-16]
    call f_jm_getColor_0 ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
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
    push qword [rbp-16]
    call f_jm_getFont_0 ; jsig I>I
    add rsp, 8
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
    call f_jr_lmark ; jsig >I
    mov [rbp-112], rax
.L11:
.L13:
    call f_jr_lmark ; jsig >I
    mov [rbp-120], rax
    push qword [rbp+48]
    call f_jm_connected_0 ; jsig I>I
    add rsp, 8
    mov [rbp-128], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L14
.L15:
    push qword [rbp-16]
    cmp qword [rbp-128], 0
    jz .L16
    mov rax, 4282400832
    movsxd rax, eax
    jmp .L17
.L16:
    mov rax, 4280887593
    movsxd rax, eax
.L17:
    push rax
    call f_jm_setColor_1__hI__xint ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L14
.L18:
    push qword [rbp-16]
    push qword [rbp-80]
    push qword [rbp-88]
    push qword [rbp+48]
    call f_GDGamepadTester__uget_width ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    push qword [rbp+48]
    call f_GDGamepadTester__uget_height ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    call f_jm_fillRect_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L14
.L19:
    push qword [rbp+48]
    call f_jm_direction_0 ; jsig I>I
    add rsp, 8
    mov [rbp-136], rax
    push qword [rbp-136]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L14
.L20:
    call f_jr_lmark ; jsig >I
    mov [rbp-144], rax
    push qword [rbp+48]
    call f_GDGamepadTester__uget_controls ; jsig I>I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-152]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L14
.L21:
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
    jz .L22
    jmp .L14
.L22:
    call f_jr_lmark ; jsig >I
    mov [rbp-168], rax
.L23:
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
    jnz .L25
    jmp .L24
.L25:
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
    jz .L26
    jmp .L14
.L26:
    push qword [rbp+48]
    push qword [rbp-16]
    push qword [rbp-176]
    push qword [rbp-80]
    push qword [rbp-88]
    push qword [rbp-72]
    push qword [rbp-48]
    push qword [rbp-136]
    call f_jm_draw_7__hOOIIDIS__xGraphics_GDGamepadTester_Control_int_int_double_int_String__of_org_dallbinary_dgame_dcanvas_dGDGamepadTester ; jsig IIIIIIII>I
    add rsp, 64
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L27
    jmp .L14
.L27:
    jmp .L23
.L24:
    push qword [rbp-144]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L28
    jmp .L14
.L28:
    mov rax, [rbp-80]
    push rax
    mov rax, 65
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-144], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L29
    jmp .L14
.L29:
    push qword [rbp-16]
    cmp qword [rbp-128], 0
    jz .L30
    mov rax, 4293190884
    movsxd rax, eax
    jmp .L31
.L30:
    mov rax, 4288190616
    movsxd rax, eax
.L31:
    push rax
    call f_jm_setColor_1__hI__xint ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L32
    jmp .L14
.L32:
    push qword [rbp-16]
    call f_Font__sget_FACE_SYSTEM ; jsig >I
    push rax
    call f_Font__sget_STYLE_BOLD ; jsig >I
    push rax
    push 12
    mov rax, 46
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_Font__s_getFont_3__hIII__xint_int_int ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_setFont_1__hO__xFont ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L33
    jmp .L14
.L33:
    push qword [rbp-16]
    lea rax, [jlso_972a7c1aa4bee026a3f6]
    shr rax, 3
    push rax
    push qword [rbp+48]
    call f_GDGamepadTester__uget_player ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-144]
    mov rax, [rbp-88]
    push rax
    mov rax, 53
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_Graphics__sget_HCENTER ; jsig >I
    push rax
    call f_Graphics__sget_TOP ; jsig >I
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jm_drawString_4__hSIII__xString_int_int_int ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L34
    jmp .L14
.L34:
    push qword [rbp-16]
    call f_Font__sget_FACE_SYSTEM ; jsig >I
    push rax
    call f_Font__sget_STYLE_PLAIN ; jsig >I
    push rax
    push 9
    mov rax, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_Font__s_getFont_3__hIII__xint_int_int ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_setFont_1__hO__xFont ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L35
    jmp .L14
.L35:
    push qword [rbp-16]
    cmp qword [rbp-128], 0
    jz .L36
    lea rax, [jlso_b36e9d98194ba902f6b6]
    shr rax, 3
    jmp .L37
.L36:
    lea rax, [jlso_effb37a1546fd4c71823]
    shr rax, 3
.L37:
    push rax
    push qword [rbp-144]
    mov rax, [rbp-88]
    push rax
    mov rax, 123
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_Graphics__sget_HCENTER ; jsig >I
    push rax
    call f_Graphics__sget_TOP ; jsig >I
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jm_drawString_4__hSIII__xString_int_int_int ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L38
    jmp .L14
.L38:
    push qword [rbp-120]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L14
    jmp .L13
.L14:
    push qword [rbp-112]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L12
    jmp .L11
.L12:
    push qword [rbp-112]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    call f_jr_excTake ; jsig >I
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-16]
    push qword [rbp-104]
    call f_jm_setFont_1__hO__xFont ; jsig II>I
    add rsp, 16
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
    push qword [rbp-16]
    push qword [rbp-96]
    call f_jm_setColor_1__hI__xint ; jsig II>I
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
    push qword [rbp-120]
    call f_jr_excSet ; jsig I>I
    add rsp, 8
    push qword [rbp-112]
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

; jclass GDGamepadTester_Control extends Object
; jfield GDGamepadTester_Control name frame button x y image
; jreflect GDGamepadTester_Control name:16:String frame:16:String button:16:String x:16:int y:16:int image:16:GDWorldImage
; jprim GDGamepadTester_Control x y
; jfref GDGamepadTester_Control name:String frame:String button:String image:GDWorldImage
; jouter GDGamepadTester_Control GDGamepadTester
section .data
g_GDGamepadTester_Control__sinit: dq 0
section .text
f_GDGamepadTester_Control__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDGamepadTester_Control__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDGamepadTester_Control__sinit], 1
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
f_GDGamepadTester_Control__initFields: ; jsig I>I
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
; jstr ac0b7bc530eb8b7863ed 7 95 66 117 116 116 111 110
; jstr 8adbd542e9176e49bdfc 11 76 101 102 116 84 114 105 103 103 101 114
; jstr d22ce09b10664e494687 2 76 84
; jstr 8095da3c38e20359b064 12 82 105 103 104 116 84 114 105 103 103 101 114
; jstr b52bb906927112848973 2 82 84
f_GDGamepadTester_Control__init_2: ; jsig III>I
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
    call f_GDGamepadTester_Control__initFields ; jsig I>I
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
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_GDGamepadTester_Control__uset_name ; jsig II>I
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
    push qword [rbp+32]
    push qword [rbp-24]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_GDGamepadTester_Control__uset_frame ; jsig II>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    push 2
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
    call f_GDGamepadTester_Control__uset_image ; jsig II>I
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
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_Double__s_parseDouble_1__hS ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_GDGamepadTester_Control__uset_x ; jsig II>I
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
    push 4
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_Double__s_parseDouble_1__hS ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_GDGamepadTester_Control__uset_y ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDGamepadTester_Control__uget_name ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_ac0b7bc530eb8b7863ed]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDGamepadTester_Control__uget_name ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp+32]
    call f_GDGamepadTester_Control__uget_name ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    sub rax, 7
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_GDGamepadTester_Control__uset_button ; jsig II>I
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
    jmp .L10
.L8:
    cmp qword [g_jexc], 0
    je .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L12
.L11:
    push qword [rbp-8]
    lea rax, [jlso_8adbd542e9176e49bdfc]
    shr rax, 3
    push rax
    push qword [rbp+32]
    call f_GDGamepadTester_Control__uget_name ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    push qword [rbp+32]
    lea rax, [jlso_d22ce09b10664e494687]
    shr rax, 3
    push rax
    call f_GDGamepadTester_Control__uset_button ; jsig II>I
    add rsp, 16
    jmp .L14
.L13:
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
    lea rax, [jlso_8095da3c38e20359b064]
    shr rax, 3
    push rax
    push qword [rbp+32]
    call f_GDGamepadTester_Control__uget_name ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L17
    push qword [rbp+32]
    lea rax, [jlso_b52bb906927112848973]
    shr rax, 3
    push rax
    call f_GDGamepadTester_Control__uset_button ; jsig II>I
    add rsp, 16
    jmp .L18
.L17:
    cmp qword [g_jexc], 0
    je .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L20
.L19:
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDGamepadTester_Control__uget_name ; jsig I>I
    add rsp, 8
    push rax
    call f_GDGamepadTester_Control__uset_button ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
.L20:
.L18:
.L16:
.L14:
.L12:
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
f_GDGamepadTester_Control__new_2: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDGamepadTester_Control__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDGamepadTester_Control
    push jsize_GDGamepadTester_Control
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDGamepadTester_Control__init_2 ; jsig III>I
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

