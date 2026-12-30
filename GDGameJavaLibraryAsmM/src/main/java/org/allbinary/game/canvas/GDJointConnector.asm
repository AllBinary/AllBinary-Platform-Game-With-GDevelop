; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDJointConnector extends Object
; jfield GDJointConnector joint distance frequency damping breakingForce motor speed torque limits lower upper
; jreflect GDJointConnector joint:2:int distance:2:double frequency:2:double damping:2:double breakingForce:2:double motor:2:boolean speed:2:double torque:2:double limits:2:boolean lower:2:double upper:2:double
; jprim GDJointConnector joint distance frequency damping breakingForce motor speed torque limits lower upper
section .data
g_GDJointConnector__sinit: dq 0
g_GDJointConnector__sv_ID: dq 0
section .text
f_GDJointConnector__sget_ID: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDJointConnector__clinit ; jsig >I
    push qword [g_GDJointConnector__sv_ID]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDJointConnector__sset_ID: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDJointConnector__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDJointConnector__sv_ID]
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
g_GDJointConnector__sv_WELD_FREQUENCY: dq 0
section .text
f_GDJointConnector__sget_WELD_FREQUENCY: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDJointConnector__clinit ; jsig >I
    mov rax, [g_GDJointConnector__sv_WELD_FREQUENCY]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDJointConnector__sset_WELD_FREQUENCY: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDJointConnector__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDJointConnector__sv_WELD_FREQUENCY], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDJointConnector__sv_WELD_DAMPING: dq 0
section .text
f_GDJointConnector__sget_WELD_DAMPING: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDJointConnector__clinit ; jsig >I
    mov rax, [g_GDJointConnector__sv_WELD_DAMPING]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDJointConnector__sset_WELD_DAMPING: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDJointConnector__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDJointConnector__sv_WELD_DAMPING], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 99e66900d520e7a11036 7 74 111 105 110 116 73 68
f_GDJointConnector__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDJointConnector__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDJointConnector__sinit], 1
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
    lea rax, [g_GDJointConnector__sv_ID]
    push rax
    lea rax, [jlso_99e66900d520e7a11036]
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
    mov rax, 30
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [g_GDJointConnector__sv_WELD_FREQUENCY], rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [g_GDJointConnector__sv_WELD_DAMPING], rax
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
f_GDJointConnector__initFields: ; jsig I>I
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
f_GDJointConnector__init_0: ; jsig I>I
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
    call f_GDJointConnector__initFields ; jsig I>I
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
f_GDJointConnector__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDJointConnector__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDJointConnector
    push jsize_GDJointConnector
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDJointConnector__init_0 ; jsig I>I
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
f_GDJointConnector__m_configure_10__pDDDDZDDZDD: ; jsig IIIIIIIIIII>I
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
    push qword [rbp-16]
    call f_GDJointConnector__uset_distance ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-24]
    call f_GDJointConnector__uset_frequency ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-32]
    call f_GDJointConnector__uset_damping ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-40]
    call f_GDJointConnector__uset_breakingForce ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-48]
    call f_GDJointConnector__uset_motor ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-56]
    call f_GDJointConnector__uset_speed ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-64]
    call f_GDJointConnector__uset_torque ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-72]
    call f_GDJointConnector__uset_limits ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-80]
    call f_GDJointConnector__uset_lower ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-88]
    call f_GDJointConnector__uset_upper ; jsig II>I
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
f_GDJointConnector__s_contains_2__pOO: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 64
    call f_GDJointConnector__clinit ; jsig >I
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
    call f_jm_Angle_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_toRadians_1 ; jsig I>I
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
    push qword [rbp-32]
    call f_Math__s_cos_1 ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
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
    call f_Math__s_sin_1 ; jsig I>I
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
    push qword [rbp-24]
    call f_jm_CenterX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_CenterX_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-56], rax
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
    call f_jm_CenterY_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_CenterY_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-64], rax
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
    mov rax, [rbp-56]
    mov rcx, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-64]
    mov rcx, [rbp-48]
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
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L6
    mov rax, [rbp-64]
    mov rcx, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-56]
    mov rcx, [rbp-48]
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
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L6
    mov eax, 1
    jmp .L7
.L6:
    xor eax, eax
.L7:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDJointConnector__s_number_1__pD: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDJointConnector__clinit ; jsig >I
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
    call f_jr_strOfDouble ; jsig I>I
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
; jstr 4b51a2e20a62ee8c1569 20 67 114 101 97 116 101 82 101 118 111 108 117 116 101 74 111 105 110 116 115
; jstr a03f51e9469ad8e04baf 42 80 104 121 115 105 99 115 50 58 58 65 100 100 82 101 118 111 108 117 116 101 74 111 105 110 116 66 101 116 119 101 101 110 84 119 111 66 111 100 105 101 115
; jstr d41d8cd98f00b204e980 0
; jstr 10ccd291d5314de975f3 2 110 111
; jstr 2948f7341be410ca068b 16 67 114 101 97 116 101 87 101 108 100 74 111 105 110 116 115
; jstr 609532cb2c5ec7199558 22 80 104 121 115 105 99 115 50 58 58 65 100 100 87 101 108 100 74 111 105 110 116
; jstr 34a15eb7bd65d3621a8c 20 67 114 101 97 116 101 68 105 115 116 97 110 99 101 74 111 105 110 116 115
; jstr 0bab88ba252ff0c18111 26 80 104 121 115 105 99 115 50 58 58 65 100 100 68 105 115 116 97 110 99 101 74 111 105 110 116
; jstr a0543eac048751b1b1d3 16 67 114 101 97 116 101 82 111 112 101 74 111 105 110 116 115
; jstr dc0efeec7fa3418b794b 22 80 104 121 115 105 99 115 50 58 58 65 100 100 82 111 112 101 74 111 105 110 116
f_GDJointConnector__m_create_6__pOSOOOZ__xGDInstruction_String_GDGameLayer_GDGameLayer_GDGameLayer_boolean: ; jsig IIIIIII>I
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
    mov rax, [rbp+56]
    mov [rbp-16], rax
    mov rax, [rbp+48]
    mov [rbp-24], rax
    mov rax, [rbp+40]
    mov [rbp-32], rax
    mov rax, [rbp+32]
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    mov rax, [rbp+24]
    mov [rbp-56], rax
    mov rax, [rbp+16]
    mov [rbp-64], rax
    cmp qword [rbp-64], 0
    jz .L1
    push qword [rbp-32]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    jmp .L2
.L1:
    push qword [rbp-40]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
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
    cmp qword [rbp-64], 0
    jz .L4
    push qword [rbp-32]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    jmp .L5
.L4:
    push qword [rbp-56]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
.L5:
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
    call f_jm_CenterX_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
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
    push qword [rbp-72]
    call f_jm_CenterY_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-96]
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
    push qword [rbp-80]
    call f_jm_CenterX_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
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
    push qword [rbp-80]
    call f_jm_CenterY_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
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
    push qword [rbp-56]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Angle_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Angle_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    mov [rbp-120], rax
    push qword [rbp-120]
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
    xor eax, eax
    mov [rbp-128], rax
    push qword [rbp-128]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-136], rax
    xor eax, eax
    mov [rbp-144], rax
    push qword [rbp-144]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-152], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-160], rax
.L12:
    push qword [rbp-24]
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
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L14:
    push qword [rbp-168]
    lea rax, [jlso_4b51a2e20a62ee8c1569]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L15
    push qword [rbp-152]
    lea rax, [rbp-144]
    push rax
    lea rax, [jlso_a03f51e9469ad8e04baf]
    shr rax, 3
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-136]
    lea rax, [rbp-128]
    push rax
    push 16
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-176], rax
    push qword [rbp-176]
    push 0
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 1
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 2
    mov rax, [rbp-88]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 3
    mov rax, [rbp-96]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 4
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 5
    mov rax, [rbp-104]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 6
    mov rax, [rbp-112]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 7
    push qword [rbp+64]
    call f_GDJointConnector__uget_limits ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfBool ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 8
    mov rax, [rbp-120]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 9
    push qword [rbp+64]
    call f_GDJointConnector__uget_lower ; jsig I>I
    add rsp, 8
    push rax
    call f_GDJointConnector__s_number_1__hD__xdouble ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 10
    push qword [rbp+64]
    call f_GDJointConnector__uget_upper ; jsig I>I
    add rsp, 8
    push rax
    call f_GDJointConnector__s_number_1__hD__xdouble ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 11
    push qword [rbp+64]
    call f_GDJointConnector__uget_motor ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfBool ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 12
    push qword [rbp+64]
    call f_GDJointConnector__uget_speed ; jsig I>I
    add rsp, 8
    push rax
    call f_GDJointConnector__s_number_1__hD__xdouble ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 13
    push qword [rbp+64]
    call f_GDJointConnector__uget_torque ; jsig I>I
    add rsp, 8
    push rax
    call f_GDJointConnector__s_number_1__hD__xdouble ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 14
    lea rax, [jlso_10ccd291d5314de975f3]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 15
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-176]
    push rax
    call f_jr_lset ; jsig III>I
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
    jmp .L13
    jmp .L17
.L15:
    push qword [rbp-168]
    lea rax, [jlso_2948f7341be410ca068b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L18
    push qword [rbp-152]
    lea rax, [rbp-144]
    push rax
    lea rax, [jlso_609532cb2c5ec7199558]
    shr rax, 3
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-136]
    lea rax, [rbp-128]
    push rax
    push 12
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-176], rax
    push qword [rbp-176]
    push 0
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 1
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 2
    mov rax, [rbp-88]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 3
    mov rax, [rbp-96]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 4
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 5
    mov rax, [rbp-104]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 6
    mov rax, [rbp-112]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 7
    mov rax, [rbp-120]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 8
    call f_GDJointConnector__sget_WELD_FREQUENCY ; jsig >I
    push rax
    call f_GDJointConnector__s_number_1__hD__xdouble ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 9
    call f_GDJointConnector__sget_WELD_DAMPING ; jsig >I
    push rax
    call f_GDJointConnector__s_number_1__hD__xdouble ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 10
    lea rax, [jlso_10ccd291d5314de975f3]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 11
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-176]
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
    jmp .L13
    jmp .L20
.L18:
    push qword [rbp-168]
    lea rax, [jlso_34a15eb7bd65d3621a8c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L21
    push qword [rbp-152]
    lea rax, [rbp-144]
    push rax
    lea rax, [jlso_0bab88ba252ff0c18111]
    shr rax, 3
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-136]
    lea rax, [rbp-128]
    push rax
    push 12
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-176], rax
    push qword [rbp-176]
    push 0
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 1
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 2
    mov rax, [rbp-88]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 3
    mov rax, [rbp-96]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 4
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 5
    mov rax, [rbp-104]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 6
    mov rax, [rbp-112]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 7
    push qword [rbp+64]
    call f_GDJointConnector__uget_distance ; jsig I>I
    add rsp, 8
    push rax
    call f_GDJointConnector__s_number_1__hD__xdouble ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 8
    push qword [rbp+64]
    call f_GDJointConnector__uget_frequency ; jsig I>I
    add rsp, 8
    push rax
    call f_GDJointConnector__s_number_1__hD__xdouble ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 9
    push qword [rbp+64]
    call f_GDJointConnector__uget_damping ; jsig I>I
    add rsp, 8
    push rax
    call f_GDJointConnector__s_number_1__hD__xdouble ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 10
    lea rax, [jlso_10ccd291d5314de975f3]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 11
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-176]
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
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
    jmp .L13
    jmp .L23
.L21:
    push qword [rbp-168]
    lea rax, [jlso_a0543eac048751b1b1d3]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L24
    push qword [rbp-152]
    lea rax, [rbp-144]
    push rax
    lea rax, [jlso_dc0efeec7fa3418b794b]
    shr rax, 3
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-136]
    lea rax, [rbp-128]
    push rax
    push 10
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-176], rax
    push qword [rbp-176]
    push 0
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 1
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 2
    mov rax, [rbp-88]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 3
    mov rax, [rbp-96]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 4
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 5
    mov rax, [rbp-104]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 6
    mov rax, [rbp-112]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 7
    push qword [rbp+64]
    call f_GDJointConnector__uget_distance ; jsig I>I
    add rsp, 8
    push rax
    call f_GDJointConnector__s_number_1__hD__xdouble ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 8
    lea rax, [jlso_10ccd291d5314de975f3]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-176]
    push 9
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-176]
    push rax
    call f_jr_lset ; jsig III>I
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
    jmp .L13
    jmp .L26
.L24:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L26:
.L23:
.L20:
.L17:
    jmp .L13
    jmp .L12
.L13:
    push qword [rbp-160]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-16]
    call f_jgetf_scene__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_game__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-144]
    push 0
    push qword [rbp-128]
    call f_GDInstruction__new_6 ; jsig IIIIII>I
    add rsp, 48
    mov [rbp-168], rax
    push qword [rbp-168]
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
    push qword [rbp-16]
    call f_jgetf_state__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-144]
    push qword [rbp-40]
    push qword [rbp-56]
    push qword [rbp-168]
    call f_jm_connect_4__hSOOO__xString_GDGameLayer_GDGameLayer_GDInstruction ; jsig IIIII>I
    add rsp, 40
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 2948f7341be410ca068b 16 67 114 101 97 116 101 87 101 108 100 74 111 105 110 116 115
; jstr 4b51a2e20a62ee8c1569 20 67 114 101 97 116 101 82 101 118 111 108 117 116 101 74 111 105 110 116 115
f_GDJointConnector__m_connect_4__pOSOO__xGDInstruction_String_GDGameLayer_ArrayList: ; jsig IIIII>I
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
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDJointConnector__uget_joint ; jsig I>I
    add rsp, 8
    test rax, rax
    jne .L4
    push qword [rbp-32]
    call f_jm_isDestroyed_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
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
    push qword [rbp-24]
    lea rax, [jlso_2948f7341be410ca068b]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L9
    push qword [rbp-24]
    lea rax, [jlso_4b51a2e20a62ee8c1569]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
.L9:
    mov eax, 1
    jmp .L8
.L7:
    xor eax, eax
.L8:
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
    mov rax, [rbp-32]
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    mov rax, [rbp-40]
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
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
.L13:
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
    jnz .L15
    jmp .L14
.L15:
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
    jz .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
    push qword [rbp-8]
    mov rax, [rbp-104]
    cmp rax, [rbp-56]
    je .L20
    mov rax, [rbp-104]
    cmp rax, [rbp-32]
    je .L20
    push qword [rbp-104]
    call f_jm_isDestroyed_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L18
.L20:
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
    jmp .L13
    jmp .L21
.L17:
    cmp qword [g_jexc], 0
    je .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L22:
.L21:
    push qword [rbp-8]
    cmp qword [rbp-48], 0
    jz .L24
    push qword [rbp-104]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_GDJointConnector__s_contains_2__hOO ; jsig II>I
    add rsp, 16
    jmp .L25
.L24:
    push qword [rbp-32]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_GDJointConnector__s_contains_2__hOO ; jsig II>I
    add rsp, 16
.L25:
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L23
    jmp .L13
    jmp .L26
.L23:
    cmp qword [g_jexc], 0
    je .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L27:
.L26:
    mov rax, [rbp-56]
    cmp rax, [rbp-32]
    jne .L28
    push qword [rbp-64]
    lea rax, [rbp-56]
    push rax
    push qword [rbp-104]
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-56]
    push qword [rbp-32]
    call f_GDInstruction__s_link_2__hOO__xGDGameLayer_GDGameLayer ; jsig II>I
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
    jmp .L30
.L28:
    push qword [rbp+48]
    push qword [rbp+48]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-56]
    push qword [rbp-104]
    push qword [rbp-48]
    call f_jm_create_6__hOSOOOZ__xGDInstruction_String_GDGameLayer_GDGameLayer_GDGameLayer_boolean__of_org_dallbinary_dgame_dcanvas_dGDJointConnector ; jsig IIIIIII>I
    add rsp, 56
    push rax
    call f_GDJointConnector__uset_joint ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDJointConnector__uget_joint ; jsig I>I
    add rsp, 8
    test rax, rax
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L32
    push qword [rbp-104]
    push qword [rbp-32]
    call f_GDInstruction__s_link_2__hOO__xGDGameLayer_GDGameLayer ; jsig II>I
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
    push qword [rbp-16]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_GDJointConnector__sget_ID ; jsig >I
    push rax
    push qword [rbp+48]
    call f_GDJointConnector__uget_joint ; jsig I>I
    add rsp, 8
    push rax
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_set_3__hOSO ; jsig IIII>I
    add rsp, 32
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
.L32:
    jmp .L14
.L30:
    jmp .L13
.L14:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L35
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L35:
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
; jstr c288f461c19bf6d46b61 16 83 101 116 66 114 101 97 107 105 110 103 70 111 114 99 101
; jstr ed8e53d7f5975b278df3 14 83 101 116 69 110 97 98 108 101 77 111 116 111 114
; jstr d8231b604a81b1babd1b 15 83 101 116 77 111 116 111 114 69 110 97 98 108 101 100
; jstr 41c7e04c0271c8679c6d 16 83 101 116 77 111 116 111 114 83 116 114 101 110 103 116 104
; jstr 96d8b229fc9f722e91b9 13 83 101 116 77 111 116 111 114 83 112 101 101 100
; jstr 31adc6538bee812b5af1 20 83 101 116 69 110 97 98 108 101 65 110 103 108 101 76 105 109 105 116 115
; jstr 9d210214812ddc41be64 22 83 101 116 67 108 111 99 107 119 105 115 101 65 110 103 108 101 76 105 109 105 116
; jstr ffc4e350b2ecc1632687 29 83 101 116 67 111 117 110 116 101 114 67 108 111 99 107 119 105 115 101 65 110 103 108 101 76 105 109 105 116
; jstr ad25dc3e71dc86bbf64a 12 83 101 116 70 114 101 113 117 101 110 99 121
; jstr 7ee85d11f4aa5c63f793 15 83 101 116 68 97 109 112 105 110 103 82 97 116 105 111
; jstr 0a0809d4086672fad409 14 83 101 116 77 97 120 68 105 115 116 97 110 99 101
; jstr b58728529f8e8f0995aa 18 66 114 101 97 107 74 111 105 110 116 73 102 78 101 101 100 101 100
f_GDJointConnector__m_update_2__pOS__xGDInstruction_String: ; jsig III>I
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
    mov rax, [rbp+16]
    mov [rbp-24], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
.L1:
    push qword [rbp-24]
    call f_jr_unnull ; jsig I>I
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
    push qword [rbp-40]
    lea rax, [jlso_c288f461c19bf6d46b61]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp+32]
    push qword [rbp-16]
    push 2
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDJointConnector__uset_breakingForce ; jsig II>I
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
    jmp .L2
    jmp .L6
.L4:
    push qword [rbp-40]
    lea rax, [jlso_ed8e53d7f5975b278df3]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L8
    push qword [rbp-40]
    lea rax, [jlso_d8231b604a81b1babd1b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
.L8:
    push qword [rbp+32]
    push qword [rbp-16]
    push 2
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPhysicsJoints__s_enabled_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_GDJointConnector__uset_motor ; jsig II>I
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
    jmp .L2
    jmp .L10
.L7:
    push qword [rbp-40]
    lea rax, [jlso_41c7e04c0271c8679c6d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    push qword [rbp+32]
    push qword [rbp-16]
    push 2
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDJointConnector__uset_torque ; jsig II>I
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
    jmp .L2
    jmp .L13
.L11:
    push qword [rbp-40]
    lea rax, [jlso_96d8b229fc9f722e91b9]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L14
    push qword [rbp+32]
    push qword [rbp-16]
    push 2
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDJointConnector__uset_speed ; jsig II>I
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
    jmp .L2
    jmp .L16
.L14:
    push qword [rbp-40]
    lea rax, [jlso_31adc6538bee812b5af1]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L17
    push qword [rbp+32]
    push qword [rbp-16]
    push 2
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPhysicsJoints__s_enabled_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_GDJointConnector__uset_limits ; jsig II>I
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
    jmp .L2
    jmp .L19
.L17:
    push qword [rbp-40]
    lea rax, [jlso_9d210214812ddc41be64]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L20
    push qword [rbp+32]
    push qword [rbp-16]
    push 2
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDJointConnector__uset_upper ; jsig II>I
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
    jmp .L2
    jmp .L22
.L20:
    push qword [rbp-40]
    lea rax, [jlso_ffc4e350b2ecc1632687]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L23
    push qword [rbp+32]
    push qword [rbp-16]
    push 2
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDJointConnector__uset_lower ; jsig II>I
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
    jmp .L2
    jmp .L25
.L23:
    push qword [rbp-40]
    lea rax, [jlso_ad25dc3e71dc86bbf64a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L26
    push qword [rbp+32]
    push qword [rbp-16]
    push 2
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDJointConnector__uset_frequency ; jsig II>I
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
    jmp .L2
    jmp .L28
.L26:
    push qword [rbp-40]
    lea rax, [jlso_7ee85d11f4aa5c63f793]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L29
    push qword [rbp+32]
    push qword [rbp-16]
    push 2
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDJointConnector__uset_damping ; jsig II>I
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
    jmp .L2
    jmp .L31
.L29:
    push qword [rbp-40]
    lea rax, [jlso_0a0809d4086672fad409]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L32
    push qword [rbp+32]
    push qword [rbp-16]
    push 2
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDJointConnector__uset_distance ; jsig II>I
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
    jmp .L2
    jmp .L34
.L32:
    push qword [rbp-40]
    lea rax, [jlso_b58728529f8e8f0995aa]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L35
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDJointConnector__uget_joint ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L37
    push qword [rbp-16]
    call f_jgetf_state__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDJointConnector__uget_joint ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_reactionForce_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+32]
    call f_GDJointConnector__uget_breakingForce ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L37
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
    push qword [rbp-16]
    call f_jgetf_state__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDJointConnector__uget_joint ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_remove_1__hI__xint ; jsig II>I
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
    push qword [rbp+32]
    push -1
    call f_GDJointConnector__uset_joint ; jsig II>I
    add rsp, 16
    jmp .L40
.L36:
    cmp qword [g_jexc], 0
    je .L41
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L41:
.L40:
    jmp .L2
    jmp .L42
.L35:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L42:
.L34:
.L31:
.L28:
.L25:
.L22:
.L19:
.L16:
.L13:
.L10:
.L6:
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-32]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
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
; jstr 5eb445f26c7a13a09ad9 2 58 58
; jstr 1a74a86b468ebe0e2837 6 67 114 101 97 116 101
f_GDJointConnector__s_execute_4__pOSAI: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 112
    call f_GDJointConnector__clinit ; jsig >I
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
    push qword [rbp-24]
    push qword [rbp-24]
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_lastIndexOf_1__hS ; jsig II>I
    add rsp, 16
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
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
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_1a74a86b468ebe0e2837]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    call f_ArrayList__new_0 ; jsig >I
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
    push qword [rbp-16]
    push qword [rbp-16]
    push 1
    call f_jm_p_1__hI__xint ; jsig II>I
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
    push qword [rbp-16]
    push qword [rbp-16]
    push 3
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jgetf_selection__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
    push qword [rbp-16]
    call f_jgetf_selection__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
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
    push qword [rbp-88]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-96]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
.L8:
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-96]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L10
    jmp .L9
.L10:
    push qword [rbp-96]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-112]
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
    push qword [rbp-16]
    call f_jgetf_state__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-112]
    call f_jm_jointConnector_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-56]
    push qword [rbp-112]
    push qword [rbp-72]
    call f_jm_connect_4__hOSOO__xGDInstruction_String_GDGameLayer_ArrayList__of_org_dallbinary_dgame_dcanvas_dGDJointConnector ; jsig IIIII>I
    add rsp, 40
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
    push qword [rbp-80]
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
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L14
.L2:
    cmp qword [g_jexc], 0
    je .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
.L14:
    push qword [rbp-16]
    push qword [rbp-16]
    push 0
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jgetf_selection__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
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
    cmp qword [rbp-48], 0
    jl .L17
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp-16]
    call f_jgetf_selection__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L18
    push qword [rbp-16]
    call f_jgetf_state__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_selection__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_jointConnector_1__hO ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-56]
    call f_jm_update_2__hOS__xGDInstruction_String__of_org_dallbinary_dgame_dcanvas_dGDJointConnector ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L18
    mov eax, 1
    jmp .L19
.L18:
    xor eax, eax
.L19:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    mov rax, [rbp-40]
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    xor eax, eax
    mov [rbp-80], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-88], rax
.L21:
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
    jl .L23
    jmp .L22
.L23:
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
    jz .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
    inc qword [rbp-80]
    push qword [rbp-8]
    cmp qword [rbp-96], 0
    je .L26
    push qword [rbp-16]
    call f_jgetf_selection__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    call f_jm_contains_1__hO__xGDGameLayer ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_state__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    call f_jm_jointConnector_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-56]
    call f_jm_update_2__hOS__xGDInstruction_String__of_org_dallbinary_dgame_dcanvas_dGDJointConnector ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L28
.L25:
    cmp qword [g_jexc], 0
    je .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L29:
.L28:
    jmp .L21
.L22:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L30
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L30:
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    push qword [rbp-16]
    call f_jgetf_selection__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp-72]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    call f_jr_lmark ; jsig >I
    mov [rbp-88], rax
.L33:
    push qword [rbp-88]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L35
    jmp .L34
.L35:
    push qword [rbp-80]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-96]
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
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_state__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    call f_jm_jointConnector_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-56]
    call f_jm_update_2__hOS__xGDInstruction_String__of_org_dallbinary_dgame_dcanvas_dGDJointConnector ; jsig III>I
    add rsp, 24
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L37
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L38
.L37:
    cmp qword [g_jexc], 0
    je .L39
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L39:
.L38:
    jmp .L33
.L34:
    push qword [rbp-64]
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
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

