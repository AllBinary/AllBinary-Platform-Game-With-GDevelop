; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDPhysicsJoints extends Object
section .data
g_GDPhysicsJoints__sinit: dq 0
section .text
f_GDPhysicsJoints__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDPhysicsJoints__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDPhysicsJoints__sinit], 1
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
f_GDPhysicsJoints__initFields: ; jsig I>I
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
f_GDPhysicsJoints__init_0: ; jsig I>I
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
    call f_GDPhysicsJoints__initFields ; jsig I>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPhysicsJoints__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDPhysicsJoints__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDPhysicsJoints
    push jsize_GDPhysicsJoints
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDPhysicsJoints__init_0 ; jsig I>I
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
; jstr 228ba5e0f938357f38f5 3 121 101 115
; jstr e4390eb627e0ef7a50aa 1 49
f_GDPhysicsJoints__s_enabled_1__pS: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDPhysicsJoints__clinit ; jsig >I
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
    jnz .L3
    push qword [rbp-16]
    call f_Boolean__s_parseBoolean_1__hS ; jsig I>I
    add rsp, 8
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
f_GDPhysicsJoints__s_angle_1__pD: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDPhysicsJoints__clinit ; jsig >I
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
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPhysicsJoints__s_axis_2__pOD: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    call f_GDPhysicsJoints__clinit ; jsig >I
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
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getAngle_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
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
    push qword [rbp-8]
    push qword [rbp-32]
    call f_Math__s_cos_1 ; jsig I>I
    add rsp, 8
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp-32]
    call f_Math__s_sin_1 ; jsig I>I
    add rsp, 8
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_Vec2__s_of_2__hDD ; jsig II>I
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
f_GDPhysicsJoints__s_position_3__pOID: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    call f_GDPhysicsJoints__clinit ; jsig >I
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
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    mov rax, [rbp-24]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_Vec2__s_of_2__hDD ; jsig II>I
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
; jstr 0bab88ba252ff0c18111 26 80 104 121 115 105 99 115 50 58 58 65 100 100 68 105 115 116 97 110 99 101 74 111 105 110 116
; jstr a03f51e9469ad8e04baf 42 80 104 121 115 105 99 115 50 58 58 65 100 100 82 101 118 111 108 117 116 101 74 111 105 110 116 66 101 116 119 101 101 110 84 119 111 66 111 100 105 101 115
; jstr 42bd89f5bae51a556a75 27 80 104 121 115 105 99 115 50 58 58 65 100 100 80 114 105 115 109 97 116 105 99 74 111 105 110 116
; jstr b93b76aaa5f230a5832d 24 80 104 121 115 105 99 115 50 58 58 65 100 100 80 117 108 108 101 121 74 111 105 110 116
; jstr 7a5a0e3a64a028bffd24 23 80 104 121 115 105 99 115 50 58 58 65 100 100 87 104 101 101 108 74 111 105 110 116
; jstr 609532cb2c5ec7199558 22 80 104 121 115 105 99 115 50 58 58 65 100 100 87 101 108 100 74 111 105 110 116
; jstr dc0efeec7fa3418b794b 22 80 104 121 115 105 99 115 50 58 58 65 100 100 82 111 112 101 74 111 105 110 116
; jstr 9bd452ef93d82b3beac4 26 80 104 121 115 105 99 115 50 58 58 65 100 100 70 114 105 99 116 105 111 110 74 111 105 110 116
f_GDPhysicsJoints__s_create_5__pSOOOD: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 120
    call f_GDPhysicsJoints__clinit ; jsig >I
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
    push qword [rbp-40]
    push 2
    push qword [rbp-48]
    call f_GDPhysicsJoints__s_position_3__hOID__xGDInstruction_int_float ; jsig III>I
    add rsp, 24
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
    push qword [rbp-40]
    push 5
    push qword [rbp-48]
    call f_GDPhysicsJoints__s_position_3__hOID__xGDInstruction_int_float ; jsig III>I
    add rsp, 24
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
    push qword [rbp-24]
    push qword [rbp-56]
    call f_jm_getLocalPoint_1__hO__xVec2 ; jsig II>I
    add rsp, 16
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
    push qword [rbp-32]
    push qword [rbp-64]
    call f_jm_getLocalPoint_1__hO__xVec2 ; jsig II>I
    add rsp, 16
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
    xor eax, eax
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-8]
    lea rax, [jlso_0bab88ba252ff0c18111]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
    call f_DistanceJointDef__new_0 ; jsig >I
    mov [rbp-112], rax
    push qword [rbp-112]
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
    push qword [rbp-112]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-56]
    push qword [rbp-64]
    call f_jm_initialize_4__hOOOO__xBody_Body_Vec2_Vec2 ; jsig IIIII>I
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
    push qword [rbp-8]
    push qword [rbp-40]
    push 7
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L9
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 7
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_length ; jsig II>I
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
    push qword [rbp-112]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-40]
    push 8
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jsetf_frequencyHz ; jsig II>I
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 9
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jne .L15
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    jmp .L16
.L15:
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-40]
    push 9
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
.L16:
    push rax
    call f_jsetf_dampingRatio ; jsig II>I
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
    push qword [rbp-96]
    lea rax, [rbp-88]
    push rax
    push qword [rbp-112]
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L18
.L5:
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
    lea rax, [jlso_a03f51e9469ad8e04baf]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L21
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
    call f_RevoluteJointDef__new_0 ; jsig >I
    mov [rbp-112], rax
    push qword [rbp-112]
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
    push qword [rbp-112]
    call f_jgetf_localAnchorA ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jm_set_1__hO__xVec2 ; jsig II>I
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
    push qword [rbp-112]
    call f_jgetf_localAnchorB ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_set_1__hO__xVec2 ; jsig II>I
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 7
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPhysicsJoints__s_enabled_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_enableLimit ; jsig II>I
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 8
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPhysicsJoints__s_angle_1__hD__xdouble ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_referenceAngle ; jsig II>I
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 9
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPhysicsJoints__s_angle_1__hD__xdouble ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_lowerAngle ; jsig II>I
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 10
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPhysicsJoints__s_angle_1__hD__xdouble ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_upperAngle ; jsig II>I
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 11
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPhysicsJoints__s_enabled_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_enableMotor ; jsig II>I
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 12
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPhysicsJoints__s_angle_1__hD__xdouble ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_motorSpeed ; jsig II>I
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
    push qword [rbp-112]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-40]
    push 13
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jsetf_maxMotorTorque ; jsig II>I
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
    push qword [rbp-96]
    lea rax, [rbp-88]
    push rax
    push qword [rbp-112]
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L32
.L21:
    cmp qword [g_jexc], 0
    je .L33
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L34
.L33:
    push qword [rbp-8]
    lea rax, [jlso_42bd89f5bae51a556a75]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L35
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
    call f_PrismaticJointDef__new_0 ; jsig >I
    mov [rbp-112], rax
    push qword [rbp-112]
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
    push qword [rbp-112]
    call f_jgetf_localAnchorA ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jm_set_1__hO__xVec2 ; jsig II>I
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
    push qword [rbp-112]
    call f_jgetf_localAnchorB ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_set_1__hO__xVec2 ; jsig II>I
    add rsp, 16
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
    push qword [rbp-112]
    call f_jgetf_localAxisA ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push qword [rbp-40]
    push 7
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPhysicsJoints__s_axis_2__hOD__xBody_double ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_set_1__hO__xVec2 ; jsig II>I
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 8
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPhysicsJoints__s_angle_1__hD__xdouble ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_referenceAngle ; jsig II>I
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 9
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPhysicsJoints__s_enabled_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_enableLimit ; jsig II>I
    add rsp, 16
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 10
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jsetf_lowerTranslation ; jsig II>I
    add rsp, 16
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 11
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jsetf_upperTranslation ; jsig II>I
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 12
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPhysicsJoints__s_enabled_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_enableMotor ; jsig II>I
    add rsp, 16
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 13
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jsetf_motorSpeed ; jsig II>I
    add rsp, 16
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
    push qword [rbp-112]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-40]
    push 14
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jsetf_maxMotorForce ; jsig II>I
    add rsp, 16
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
    push qword [rbp-96]
    lea rax, [rbp-88]
    push rax
    push qword [rbp-112]
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L47
.L35:
    cmp qword [g_jexc], 0
    je .L48
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L49
.L48:
    push qword [rbp-8]
    lea rax, [jlso_b93b76aaa5f230a5832d]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L50
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
    call f_PulleyJointDef__new_0 ; jsig >I
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-40]
    push 13
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-120], rax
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
    push qword [rbp-112]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push 7
    push qword [rbp-48]
    call f_GDPhysicsJoints__s_position_3__hOID__xGDInstruction_int_float ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp-40]
    push 9
    push qword [rbp-48]
    call f_GDPhysicsJoints__s_position_3__hOID__xGDInstruction_int_float ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp-56]
    push qword [rbp-64]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-120]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L53
    mov rax, [rbp-120]
    jmp .L54
.L53:
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
.L54:
    push rax
    call f_jm_initialize_7__hOOOOOOD__xBody_Body_Vec2_Vec2_Vec2_Vec2_float ; jsig IIIIIIII>I
    add rsp, 64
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
    push qword [rbp-8]
    push qword [rbp-40]
    push 11
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L57
    mov eax, 1
    jmp .L58
.L57:
    xor eax, eax
.L58:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L56
    push qword [rbp-112]
    push qword [rbp-40]
    push 11
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jsetf_lengthA ; jsig II>I
    add rsp, 16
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
    jmp .L60
.L56:
    cmp qword [g_jexc], 0
    je .L61
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L61:
.L60:
    push qword [rbp-8]
    push qword [rbp-40]
    push 12
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L63
    mov eax, 1
    jmp .L64
.L63:
    xor eax, eax
.L64:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L62
    push qword [rbp-112]
    push qword [rbp-40]
    push 12
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jsetf_lengthB ; jsig II>I
    add rsp, 16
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
    jmp .L66
.L62:
    cmp qword [g_jexc], 0
    je .L67
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L67:
.L66:
    push qword [rbp-96]
    lea rax, [rbp-88]
    push rax
    push qword [rbp-112]
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L68
.L50:
    cmp qword [g_jexc], 0
    je .L69
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L70
.L69:
    push qword [rbp-8]
    lea rax, [jlso_7a5a0e3a64a028bffd24]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L71
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
    call f_WheelJointDef__new_0 ; jsig >I
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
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
    push qword [rbp-112]
    call f_jgetf_localAnchorA ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jm_set_1__hO__xVec2 ; jsig II>I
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
    push qword [rbp-112]
    call f_jgetf_localAnchorB ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_set_1__hO__xVec2 ; jsig II>I
    add rsp, 16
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
    push qword [rbp-112]
    call f_jgetf_localAxisA ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push qword [rbp-40]
    push 7
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPhysicsJoints__s_axis_2__hOD__xBody_double ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_set_1__hO__xVec2 ; jsig II>I
    add rsp, 16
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 8
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L76
    push qword [rbp-40]
    push 8
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    jmp .L77
.L76:
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
.L77:
    push rax
    call f_jsetf_frequencyHz ; jsig II>I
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
    push qword [rbp-112]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-40]
    push 9
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jsetf_dampingRatio ; jsig II>I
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 10
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPhysicsJoints__s_enabled_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_enableMotor ; jsig II>I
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 11
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPhysicsJoints__s_angle_1__hD__xdouble ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_motorSpeed ; jsig II>I
    add rsp, 16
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
    push qword [rbp-112]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-40]
    push 12
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jsetf_maxMotorTorque ; jsig II>I
    add rsp, 16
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
    push qword [rbp-96]
    lea rax, [rbp-88]
    push rax
    push qword [rbp-112]
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L83
.L71:
    cmp qword [g_jexc], 0
    je .L84
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L85
.L84:
    push qword [rbp-8]
    lea rax, [jlso_609532cb2c5ec7199558]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L86
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
    call f_WeldJointDef__new_0 ; jsig >I
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-112]
    call f_jgetf_localAnchorA ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jm_set_1__hO__xVec2 ; jsig II>I
    add rsp, 16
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
    push qword [rbp-112]
    call f_jgetf_localAnchorB ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_set_1__hO__xVec2 ; jsig II>I
    add rsp, 16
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 7
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPhysicsJoints__s_angle_1__hD__xdouble ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_referenceAngle ; jsig II>I
    add rsp, 16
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 8
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L91
    push qword [rbp-40]
    push 8
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    jmp .L92
.L91:
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
.L92:
    push rax
    call f_jsetf_frequencyHz ; jsig II>I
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
    push qword [rbp-112]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-40]
    push 9
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jsetf_dampingRatio ; jsig II>I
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
    push qword [rbp-96]
    lea rax, [rbp-88]
    push rax
    push qword [rbp-112]
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L95
.L86:
    cmp qword [g_jexc], 0
    je .L96
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L97
.L96:
    push qword [rbp-8]
    lea rax, [jlso_dc0efeec7fa3418b794b]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L98
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
    call f_RopeJointDef__new_0 ; jsig >I
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L99
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L99:
    push qword [rbp-112]
    call f_jgetf_localAnchorA ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jm_set_1__hO__xVec2 ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L100
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L100:
    push qword [rbp-112]
    call f_jgetf_localAnchorB ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_set_1__hO__xVec2 ; jsig II>I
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
    push qword [rbp-112]
    push qword [rbp-40]
    push 7
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L102
    push qword [rbp-40]
    push 7
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    jmp .L103
.L102:
    push qword [rbp-64]
    push qword [rbp-56]
    call f_jm_sub_1__hO__xVec2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
.L103:
    push rax
    call f_jsetf_maxLength ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L104
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L104:
    push qword [rbp-96]
    lea rax, [rbp-88]
    push rax
    push qword [rbp-112]
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L105
.L98:
    cmp qword [g_jexc], 0
    je .L106
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L107
.L106:
    push qword [rbp-8]
    lea rax, [jlso_9bd452ef93d82b3beac4]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L108
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
    call f_FrictionJointDef__new_0 ; jsig >I
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L109
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L109:
    push qword [rbp-112]
    call f_jgetf_localAnchorA ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jm_set_1__hO__xVec2 ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L110
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L110:
    push qword [rbp-112]
    call f_jgetf_localAnchorB ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_set_1__hO__xVec2 ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L111
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L111:
    push qword [rbp-112]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-40]
    push 7
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jsetf_maxForce ; jsig II>I
    add rsp, 16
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
    push qword [rbp-112]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-40]
    push 8
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jsetf_maxTorque ; jsig II>I
    add rsp, 16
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
    push qword [rbp-96]
    lea rax, [rbp-88]
    push rax
    push qword [rbp-112]
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L114
.L108:
    cmp qword [g_jexc], 0
    je .L115
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L116
.L115:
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
    jz .L117
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L117:
.L116:
.L114:
.L107:
.L105:
.L97:
.L95:
.L85:
.L83:
.L70:
.L68:
.L49:
.L47:
.L34:
.L32:
.L20:
.L18:
    push qword [rbp-88]
    push qword [rbp-24]
    call f_jsetf_bodyA ; jsig II>I
    add rsp, 16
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
    push qword [rbp-88]
    push qword [rbp-32]
    call f_jsetf_bodyB ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L119
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L119:
    push qword [rbp-88]
    push qword [rbp-40]
    push qword [rbp-40]
    call f_jm_parameterCount_0 ; jsig I>I
    add rsp, 8
    sub rax, 2
    movsxd rax, eax
    push rax
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPhysicsJoints__s_enabled_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_collideConnected ; jsig II>I
    add rsp, 16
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
    push qword [rbp-88]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

