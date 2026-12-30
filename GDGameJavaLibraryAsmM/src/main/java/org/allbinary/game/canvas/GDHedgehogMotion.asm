; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDHedgehogMotion extends Object
; jfield GDHedgehogMotion bodies
; jreflect GDHedgehogMotion bodies:18:IdentityHashMap
; jfref GDHedgehogMotion bodies:IdentityHashMap
section .data
g_GDHedgehogMotion__sinit: dq 0
section .text
f_GDHedgehogMotion__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDHedgehogMotion__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDHedgehogMotion__sinit], 1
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
f_GDHedgehogMotion__initFields: ; jsig I>I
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
    call f_IdentityHashMap__new_0 ; jsig >I
    push rax
    call f_GDHedgehogMotion__uset_bodies ; jsig II>I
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
f_GDHedgehogMotion__init_0: ; jsig I>I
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
    call f_GDHedgehogMotion__initFields ; jsig I>I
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
f_GDHedgehogMotion__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDHedgehogMotion__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDHedgehogMotion
    push jsize_GDHedgehogMotion
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDHedgehogMotion__init_0 ; jsig I>I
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
f_GDHedgehogMotion__m_body_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_GDHedgehogMotion__uget_bodies ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_containsKey_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+24]
    call f_GDHedgehogMotion__uget_bodies ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-16]
    call f_GDHedgehogMotion_Body__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_put_2__hOO__xGDGameLayer_GDHedgehogMotion_Body ; jsig III>I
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDHedgehogMotion__uget_bodies ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hO__xGDGameLayer ; jsig II>I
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
f_GDHedgehogMotion__m_reset_0: ; jsig I>I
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
    call f_GDHedgehogMotion__uget_bodies ; jsig I>I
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
; jstr 6861eefc7e645ef24ca7 4 76 101 102 116
; jstr f8241dd6e8e5f7836553 5 82 105 103 104 116
; jstr b3c97b5ca4b17ad4e21a 4 74 117 109 112
f_GDHedgehogMotion__m_control_2__pOS__xGDGameLayer_String: ; jsig III>I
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
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion ; jsig II>I
    add rsp, 16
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
    lea rax, [jlso_6861eefc7e645ef24ca7]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-32]
    push 1
    call f_jsetf_left__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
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
    jmp .L4
.L2:
    cmp qword [g_jexc], 0
    je .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L6
.L5:
    push qword [rbp-8]
    lea rax, [jlso_f8241dd6e8e5f7836553]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    push qword [rbp-32]
    push 1
    call f_jsetf_right__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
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
    jmp .L11
.L10:
    push qword [rbp-8]
    lea rax, [jlso_b3c97b5ca4b17ad4e21a]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp-32]
    push 1
    call f_jsetf_jump__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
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
    cmp qword [g_jexc], 0
    je .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
.L14:
.L11:
.L9:
.L6:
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
f_GDHedgehogMotion__s_approach_3__pDDD: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    call f_GDHedgehogMotion__clinit ; jsig >I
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
    mov rax, [rbp-16]
    mov rcx, [rbp-24]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L1
    push qword [rbp-24]
    mov rax, [rbp-16]
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    jmp .L2
.L1:
    push qword [rbp-24]
    mov rax, [rbp-16]
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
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
; jstr 6861eefc7e645ef24ca7 4 76 101 102 116
; jstr f8241dd6e8e5f7836553 5 82 105 103 104 116
; jstr 86e6ced8edcc390af9a2 5 83 112 97 99 101
; jstr 01ae7d0ee83f7d0975e8 11 95 95 98 101 104 97 118 105 111 114 46
; jstr 270628ab0d80ee428b35 1 46
; jstr 25edaf7266d5960166b6 11 71 114 111 117 110 100 83 112 101 101 100
; jstr d0c742c5c1bda8e685fc 6 83 112 101 101 100 88
; jstr 3cba78c88f5ae504941e 6 83 112 101 101 100 89
; jstr 5ad8055fcb29b8bb715f 9 73 115 79 110 70 108 111 111 114
; jstr 70ef8e1ac25d43bd796b 9 73 115 74 117 109 112 105 110 103
; jstr f60719d6512252eb88eb 16 73 115 76 101 102 116 75 101 121 80 114 101 115 115 101 100
; jstr e577de407a36022c007b 17 73 115 82 105 103 104 116 75 101 121 80 114 101 115 115 101 100
f_GDHedgehogMotion__m_step_17__pOOOLSZDDDDDDDDDDD__xGDGameLayer_GDInstructionState_Profile_long_String_boolean_double_double_double_double_double_double_double_double_double_double_double: ; jsig IIIIIIIIIIIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 256
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+144]
    mov [rbp-16], rax
    mov rax, [rbp+136]
    mov [rbp-24], rax
    mov rax, [rbp+128]
    mov [rbp-32], rax
    mov rax, [rbp+120]
    mov [rbp-40], rax
    mov rax, [rbp+112]
    mov [rbp-48], rax
    mov rax, [rbp+104]
    mov [rbp-56], rax
    mov rax, [rbp+96]
    mov [rbp-64], rax
    mov rax, [rbp+88]
    mov [rbp-72], rax
    mov rax, [rbp+80]
    mov [rbp-80], rax
    mov rax, [rbp+72]
    mov [rbp-88], rax
    mov rax, [rbp+64]
    mov [rbp-96], rax
    mov rax, [rbp+56]
    mov [rbp-104], rax
    mov rax, [rbp+48]
    mov [rbp-112], rax
    mov rax, [rbp+40]
    mov [rbp-120], rax
    mov rax, [rbp+32]
    mov [rbp-128], rax
    mov rax, [rbp+24]
    mov [rbp-136], rax
    mov rax, [rbp+16]
    mov [rbp-144], rax
    push qword [rbp+152]
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion ; jsig II>I
    add rsp, 16
    mov [rbp-152], rax
    push qword [rbp-152]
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
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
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
    push qword [rbp-160]
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-168], rax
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
    cmp qword [rbp-56], 0
    jz .L4
    push qword [rbp-152]
    push qword [rbp-152]
    call f_jgetf_left__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    lea rax, [jlso_6861eefc7e645ef24ca7]
    shr rax, 3
    push rax
    call f_jm_held_1__hS__xString ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jsetf_left__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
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
    push qword [rbp-152]
    push qword [rbp-152]
    call f_jgetf_right__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    lea rax, [jlso_f8241dd6e8e5f7836553]
    shr rax, 3
    push rax
    call f_jm_held_1__hS__xString ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jsetf_right__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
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
    push qword [rbp-152]
    push qword [rbp-152]
    call f_jgetf_jump__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    lea rax, [jlso_86e6ced8edcc390af9a2]
    shr rax, 3
    push rax
    call f_jm_held_1__hS__xString ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jsetf_jump__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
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
.L4:
    push qword [rbp-8]
    push qword [rbp-152]
    call f_jgetf_x__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L11
    push qword [rbp-152]
    call f_jgetf_y__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L9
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
    push qword [rbp-152]
    push qword [rbp-16]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_x__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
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
    push qword [rbp-152]
    push qword [rbp-16]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_y__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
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
    push qword [rbp-152]
    push 0
    call f_jsetf_grounded__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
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
    jmp .L15
.L8:
    cmp qword [g_jexc], 0
    je .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
.L15:
    push qword [rbp-8]
    push qword [rbp-152]
    call f_jgetf_placed__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L17
    push qword [rbp-152]
    push qword [rbp-152]
    call f_jgetf_y__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-168]
    mov rcx, [rbp-136]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_y__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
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
    push qword [rbp-152]
    push 1
    call f_jsetf_placed__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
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
    push qword [rbp-152]
    call f_jgetf_right__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L22
    mov rax, 1
    jmp .L23
.L22:
    xor eax, eax
.L23:
    push rax
    push qword [rbp-152]
    call f_jgetf_left__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L24
    mov rax, 1
    jmp .L25
.L24:
    xor eax, eax
.L25:
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-176], rax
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
    push qword [rbp-8]
    push qword [rbp-152]
    call f_jgetf_jump__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L28
    push qword [rbp-152]
    call f_jgetf_previousJump__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L28
    push qword [rbp-152]
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-72]
    btc rax, 63
    mov rcx, [rbp-128]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L28
    mov eax, 1
    jmp .L29
.L28:
    xor eax, eax
.L29:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L27
    push qword [rbp-152]
    mov rax, [rbp-72]
    btc rax, 63
    mov rcx, [rbp-128]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_vy__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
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
    jmp .L31
.L27:
    cmp qword [g_jexc], 0
    je .L32
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L32:
.L31:
    push 1
    push 100
    push qword [rbp-40]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4620693217682128896 ; 8.0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-184], rax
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
    push 100
    push qword [rbp-40]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4562254508917369340 ; 0.001
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-184]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-192], rax
    xor eax, eax
    mov [rbp-200], rax
    mov rax, 1
    mov [rbp-208], rax
.L34:
    cmp qword [rbp-208], 0
    jnz .L36
    mov rax, [rbp-200]
    add rax, 1
    movsxd rax, eax
    mov [rbp-200], rax
.L36:
    mov qword [rbp-208], 0
    mov rax, [rbp-200]
    cmp rax, [rbp-184]
    jl .L37
    jmp .L35
.L37:
    push qword [rbp-152]
    call f_jgetf_y__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-216], rax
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
    push qword [rbp-152]
    call f_jgetf_grounded__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L39
    cmp qword [rbp-176], 0
    jne .L41
    mov rax, [rbp-112]
    jmp .L42
.L41:
    push qword [rbp-152]
    call f_jgetf_vx__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-176]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L43
    mov rax, [rbp-120]
    jmp .L44
.L43:
    mov rax, [rbp-96]
.L44:
.L42:
    jmp .L40
.L39:
    mov rax, [rbp-104]
.L40:
    mov [rbp-224], rax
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
    push qword [rbp-8]
    cmp qword [rbp-176], 0
    jne .L49
    push qword [rbp-152]
    call f_jgetf_grounded__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L47
.L49:
    mov eax, 1
    jmp .L48
.L47:
    xor eax, eax
.L48:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L46
    push qword [rbp-152]
    push qword [rbp-152]
    call f_jgetf_vx__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-176]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-80]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-224]
    mov rcx, [rbp-192]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDHedgehogMotion__s_approach_3__hDDD__xdouble_double_double ; jsig III>I
    add rsp, 24
    push rax
    call f_jsetf_vx__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
    add rsp, 16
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
    jmp .L51
.L46:
    cmp qword [g_jexc], 0
    je .L52
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L52:
.L51:
    push qword [rbp-8]
    push qword [rbp-152]
    call f_jgetf_grounded__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L54
    push qword [rbp-152]
    call f_jgetf_jump__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L54
    push qword [rbp-152]
    call f_jgetf_previousJump__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L54
    mov eax, 1
    jmp .L55
.L54:
    xor eax, eax
.L55:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L53
    push qword [rbp-152]
    mov rax, [rbp-72]
    btc rax, 63
    push rax
    call f_jsetf_vy__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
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
    push qword [rbp-152]
    push 0
    call f_jsetf_grounded__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
    add rsp, 16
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
    jmp .L58
.L53:
    cmp qword [g_jexc], 0
    je .L59
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L59:
.L58:
    push qword [rbp-152]
    call f_jgetf_vx__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-192]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-232], rax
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
    push qword [rbp-152]
    push qword [rbp-152]
    call f_jgetf_x__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-232]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_x__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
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
    push qword [rbp-152]
    push qword [rbp-88]
    push qword [rbp-152]
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-64]
    mov rcx, [rbp-192]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_vy__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L62
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L62:
    push qword [rbp-152]
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-192]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-240], rax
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
    push qword [rbp-152]
    call f_jgetf_grounded__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L64
    mov rax, 3
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-232]
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    jmp .L65
.L64:
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
.L65:
    mov [rbp-248], rax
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
    push qword [rbp-32]
    push qword [rbp-152]
    call f_jgetf_x__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-144]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp-216]
    push qword [rbp-248]
    push qword [rbp-248]
    push qword [rbp-240]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_support_4__hDDDD__xdouble_double_double_double__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iProfile ; jsig IIIII>I
    add rsp, 40
    mov [rbp-256], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L67
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L67:
    push qword [rbp-8]
    push qword [rbp-152]
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L69
    push qword [rbp-256]
    call f_Double__s_isFinite_1__hD ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L69
    mov eax, 1
    jmp .L70
.L69:
    xor eax, eax
.L70:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L68
    push qword [rbp-152]
    mov rax, [rbp-256]
    mov rcx, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_y__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L71
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L71:
    push qword [rbp-152]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jsetf_vy__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
    add rsp, 16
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
    push qword [rbp-152]
    push 1
    call f_jsetf_grounded__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
    add rsp, 16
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
    jmp .L74
.L68:
    cmp qword [g_jexc], 0
    je .L75
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L76
.L75:
    push qword [rbp-152]
    push 0
    call f_jsetf_grounded__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L77
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L77:
    push qword [rbp-152]
    push qword [rbp-152]
    call f_jgetf_y__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-240]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_y__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
    add rsp, 16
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
.L76:
.L74:
    jmp .L34
.L35:
    push qword [rbp-160]
    push qword [rbp-152]
    call f_jgetf_x__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    call f_jm_setX_1__hI__xint ; jsig II>I
    add rsp, 16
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
    push qword [rbp-160]
    push qword [rbp-152]
    call f_jgetf_y__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    call f_jm_setY_1__hI__xint ; jsig II>I
    add rsp, 16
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
    push qword [rbp-16]
    call f_jm_updatePosition_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L81
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L81:
    lea rax, [jlso_01ae7d0ee83f7d0975e8]
    shr rax, 3
    push rax
    push qword [rbp-48]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_270628ab0d80ee428b35]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    mov [rbp-200], rax
    push qword [rbp-200]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-24]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-200]
    lea rax, [jlso_25edaf7266d5960166b6]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-152]
    call f_jgetf_vx__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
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
    jz .L82
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L82:
    push qword [rbp-24]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-200]
    lea rax, [jlso_d0c742c5c1bda8e685fc]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-152]
    call f_jgetf_vx__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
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
    jz .L83
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L83:
    push qword [rbp-24]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-200]
    lea rax, [jlso_3cba78c88f5ae504941e]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-152]
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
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
    jz .L84
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L84:
    push qword [rbp-24]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-200]
    lea rax, [jlso_5ad8055fcb29b8bb715f]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-152]
    call f_jgetf_grounded__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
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
    jz .L85
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L85:
    push qword [rbp-24]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-200]
    lea rax, [jlso_70ef8e1ac25d43bd796b]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-152]
    call f_jgetf_grounded__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L86
    push qword [rbp-152]
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L86
    mov eax, 1
    jmp .L87
.L86:
    xor eax, eax
.L87:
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
    jz .L88
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L88:
    push qword [rbp-24]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-200]
    lea rax, [jlso_f60719d6512252eb88eb]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-152]
    call f_jgetf_left__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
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
    jz .L89
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L89:
    push qword [rbp-24]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-200]
    lea rax, [jlso_e577de407a36022c007b]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-152]
    call f_jgetf_right__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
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
    jz .L90
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L90:
    push qword [rbp-152]
    push qword [rbp-152]
    call f_jgetf_jump__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_previousJump__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L91
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L91:
    push qword [rbp-152]
    push 0
    call f_jsetf_left__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
    add rsp, 16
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
    push qword [rbp-152]
    push 0
    call f_jsetf_right__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
    add rsp, 16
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
    push qword [rbp-152]
    push 0
    call f_jsetf_jump__of_org_dallbinary_dgame_dcanvas_dGDHedgehogMotion_iBody ; jsig II>I
    add rsp, 16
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

; jclass GDHedgehogMotion_Body extends Object
; jfield GDHedgehogMotion_Body x y vx vy grounded placed left right jump previousJump
; jreflect GDHedgehogMotion_Body x:0:double y:0:double vx:0:double vy:0:double grounded:0:boolean placed:0:boolean left:0:boolean right:0:boolean jump:0:boolean previousJump:0:boolean
; jprim GDHedgehogMotion_Body x y vx vy grounded placed left right jump previousJump
; jouter GDHedgehogMotion_Body GDHedgehogMotion
section .data
g_GDHedgehogMotion_Body__sinit: dq 0
section .text
f_GDHedgehogMotion_Body__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDHedgehogMotion_Body__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDHedgehogMotion_Body__sinit], 1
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
f_GDHedgehogMotion_Body__initFields: ; jsig I>I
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
f_GDHedgehogMotion_Body__init_1: ; jsig II>I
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
    call f_GDHedgehogMotion_Body__initFields ; jsig I>I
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
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDHedgehogMotion_Body__uset_x ; jsig II>I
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
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDHedgehogMotion_Body__uset_y ; jsig II>I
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
f_GDHedgehogMotion_Body__new_1: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDHedgehogMotion_Body__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDHedgehogMotion_Body
    push jsize_GDHedgehogMotion_Body
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GDHedgehogMotion_Body__init_1 ; jsig II>I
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

; jclass Profile extends Object
; jfield Profile edges
; jreflect Profile edges:18:ArrayList
; jfref Profile edges:ArrayList
; jouter Profile GDHedgehogMotion
section .data
g_Profile__sinit: dq 0
section .text
f_Profile__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_Profile__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_Profile__sinit], 1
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
f_Profile__initFields: ; jsig I>I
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
    call f_Profile__uset_edges ; jsig II>I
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
f_Profile__init_1: ; jsig II>I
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
    call f_Profile__initFields ; jsig I>I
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
    mov [rbp-24], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
.L3:
    push qword [rbp-32]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp-16]
    call f_jm_length_0 ; jsig I>I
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
    jmp .L4
.L5:
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
    push 4
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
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
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L7:
    cmp qword [rbp-64], 0
    jnz .L9
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L9:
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
    jnz .L10
    jmp .L8
.L10:
    push qword [rbp-16]
    push 44
    push qword [rbp-24]
    call f_String__m_indexOfChar_2 ; jsig III>I
    add rsp, 24
    mov [rbp-72], rax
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
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-72]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_Integer__s_parseInt_1__hS ; jsig I>I
    add rsp, 8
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
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-24], rax
    jmp .L7
.L8:
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
    push qword [rbp+24]
    call f_Profile__uget_edges ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_add_1__hA__xintA ; jsig II>I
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
    push qword [rbp-40]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L3
.L4:
    push qword [rbp-32]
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
f_Profile__new_1: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_Profile__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_Profile
    push jsize_Profile
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+16]
    call f_Profile__init_1 ; jsig II>I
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
f_Profile__m_support_4__pDDDD: ; jsig IIIII>I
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
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    call f_Double__sget_POSITIVE_INFINITY ; jsig >I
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
    push qword [rbp+48]
    call f_Profile__uget_edges ; jsig I>I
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
    jnz .L5
    jmp .L3
.L5:
    call f_jr_lmark ; jsig >I
    mov [rbp-88], rax
    push qword [rbp+48]
    call f_Profile__uget_edges ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-96]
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
    mov rax, [rbp-16]
    push rax
    push qword [rbp-96]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    ja .L10
    mov rax, [rbp-16]
    push rax
    push qword [rbp-96]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L8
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
    jmp .L2
    jmp .L11
.L7:
    cmp qword [g_jexc], 0
    je .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
.L11:
    push qword [rbp-96]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-16]
    push rax
    push qword [rbp-96]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp-96]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-96]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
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
    push qword [rbp-96]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-96]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-104], rax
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
    mov rax, [rbp-24]
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-104]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L14
    mov rax, [rbp-24]
    mov rcx, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-104]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L14
    push qword [rbp-48]
    push qword [rbp-104]
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
.L14:
    push qword [rbp-88]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L2
.L3:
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
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

