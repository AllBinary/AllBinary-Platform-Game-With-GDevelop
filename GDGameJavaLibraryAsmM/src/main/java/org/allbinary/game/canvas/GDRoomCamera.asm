; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDRoomCamera extends Object
; jfield GDRoomCamera active centerX centerY changed moving zooming
; jreflect GDRoomCamera active:18:ArrayList centerX:2:double centerY:2:double changed:0:boolean moving:0:boolean zooming:0:boolean
; jprim GDRoomCamera centerX centerY changed moving zooming
; jfref GDRoomCamera active:ArrayList
section .data
g_GDRoomCamera__sinit: dq 0
section .text
f_GDRoomCamera__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDRoomCamera__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDRoomCamera__sinit], 1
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
f_GDRoomCamera__initFields: ; jsig I>I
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
    call f_GDRoomCamera__uset_active ; jsig II>I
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
f_GDRoomCamera__init_0: ; jsig I>I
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
    call f_GDRoomCamera__initFields ; jsig I>I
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
f_GDRoomCamera__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDRoomCamera__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDRoomCamera
    push jsize_GDRoomCamera
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDRoomCamera__init_0 ; jsig I>I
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
f_GDRoomCamera__m_reset_0: ; jsig I>I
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
    call f_GDRoomCamera__uget_active ; jsig I>I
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
    push qword [rbp+16]
    push 0
    call f_GDRoomCamera__uset_changed ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_GDRoomCamera__uset_moving ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_GDRoomCamera__uset_zooming ; jsig II>I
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
f_GDRoomCamera__s_target_5__pDIIID: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 48
    call f_GDRoomCamera__clinit ; jsig >I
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
    mov rax, [rbp-32]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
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
    mov rax, [rbp-40]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L1
    push qword [rbp-8]
    mov rax, [rbp-24]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-32]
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
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    mov rax, [rbp-24]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-40]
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
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    mov rax, [rbp-24]
    add rax, [rbp-32]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-40]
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
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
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
f_GDRoomCamera__m_follow_10__pOOOSDDDDII__xGDInstructionState_ArrayList_GDObject_String_double_double_double_double_int_int: ; jsig IIIIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 232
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
    push 0
    call f_GDRoomCamera__uset_changed ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push 0
    call f_GDRoomCamera__uset_moving ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push 0
    call f_GDRoomCamera__uset_zooming ; jsig II>I
    add rsp, 16
    push qword [rbp-32]
    call f_jm_CenterX_0 ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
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
    call f_jm_CenterY_0 ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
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
    mov [rbp-112], rax
    mov rax, [rbp-24]
    mov [rbp-120], rax
    push qword [rbp-120]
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
    push qword [rbp-120]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-128], rax
    push qword [rbp-128]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-136], rax
.L5:
    push qword [rbp-136]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L7
    jmp .L6
.L7:
    push qword [rbp-128]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-144]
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
    mov [rbp-152], rax
    push qword [rbp-144]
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
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
    push qword [rbp-8]
    push qword [rbp-144]
    call f_jm_isDestroyed_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L13
    mov rax, [rbp-96]
    push rax
    push qword [rbp-160]
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L13
    mov rax, [rbp-96]
    push rax
    push qword [rbp-160]
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-160]
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L13
    mov rax, [rbp-104]
    push rax
    push qword [rbp-160]
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L13
    mov rax, [rbp-104]
    push rax
    push qword [rbp-160]
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-160]
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L11
.L13:
    mov eax, 1
    jmp .L12
.L11:
    xor eax, eax
.L12:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    jmp .L5
    jmp .L14
.L10:
    cmp qword [g_jexc], 0
    je .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
.L14:
    push qword [rbp-8]
    push qword [rbp+96]
    call f_GDRoomCamera__uget_active ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp+96]
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_cameraLeft_1__hS__xString ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-80]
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
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDRoomCamera__uset_centerX ; jsig II>I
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
    push qword [rbp+96]
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_cameraTop_1__hS__xString ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-88]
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
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDRoomCamera__uset_centerY ; jsig II>I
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
    jmp .L19
.L16:
    cmp qword [g_jexc], 0
    je .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L21
.L20:
    push qword [rbp-8]
    push qword [rbp+96]
    call f_GDRoomCamera__uget_active ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    cmp rax, [rbp-144]
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L22
    push qword [rbp+96]
    push 1
    call f_GDRoomCamera__uset_changed ; jsig II>I
    add rsp, 16
    jmp .L23
.L22:
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
.L23:
.L21:
.L19:
    push qword [rbp+96]
    call f_GDRoomCamera__uget_active ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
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
    push qword [rbp+96]
    call f_GDRoomCamera__uget_active ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-144]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II>I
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
    mov rax, [rbp-96]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-160]
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-160]
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    push qword [rbp-72]
    call f_GDRoomCamera__s_target_5__hDIIID__xdouble_int_int_int_double ; jsig IIIII>I
    add rsp, 40
    mov [rbp-168], rax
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
    mov rax, [rbp-104]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-160]
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-160]
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    push qword [rbp-72]
    call f_GDRoomCamera__s_target_5__hDIIID__xdouble_int_int_int_double ; jsig IIIII>I
    add rsp, 40
    mov [rbp-176], rax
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
    mov rax, [rbp-80]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-160]
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-72]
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
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-88]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-160]
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-72]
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
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    mov [rbp-184], rax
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
    push qword [rbp-64]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L30
    mov rax, [rbp-56]
    jmp .L31
.L30:
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
.L31:
    push rax
    push qword [rbp-184]
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    mov [rbp-192], rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L32
    mov rax, [rbp-48]
    jmp .L33
.L32:
    mov rax, 4591870180066957722 ; 0.1
.L33:
    mov [rbp-200], rax
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_cameraZoom_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-208], rax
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
    mov rax, [rbp-192]
    mov rcx, [rbp-208]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-200]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-208]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 1000
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 1000
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-216], rax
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
    push qword [rbp+96]
    call f_GDRoomCamera__uget_centerX ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-168]
    push rax
    push qword [rbp+96]
    call f_GDRoomCamera__uget_centerX ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-200]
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
    mov rax, 100
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 100
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-224], rax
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
    push qword [rbp+96]
    call f_GDRoomCamera__uget_centerY ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-176]
    push rax
    push qword [rbp+96]
    call f_GDRoomCamera__uget_centerY ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-200]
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
    mov rax, 100
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 100
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-232], rax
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
    push qword [rbp+96]
    mov rax, [rbp-224]
    push rax
    push qword [rbp+96]
    call f_GDRoomCamera__uget_centerX ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L40
    jne .L40
    mov rax, [rbp-232]
    push rax
    push qword [rbp+96]
    call f_GDRoomCamera__uget_centerY ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L41
    je .L38
.L41:
.L40:
    mov eax, 1
    jmp .L39
.L38:
    xor eax, eax
.L39:
    push rax
    call f_GDRoomCamera__uset_moving ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+96]
    mov rax, [rbp-216]
    mov rcx, [rbp-208]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L44
    je .L42
.L44:
    mov eax, 1
    jmp .L43
.L42:
    xor eax, eax
.L43:
    push rax
    call f_GDRoomCamera__uset_zooming ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-224]
    call f_GDRoomCamera__uset_centerX ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-232]
    call f_GDRoomCamera__uset_centerY ; jsig II>I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp-40]
    mov rax, [rbp-80]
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
    mov rax, [rbp-224]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-88]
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
    mov rax, [rbp-232]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp-216]
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jm_easeView_5__hSDDDD__xString_double_double_double_double ; jsig IIIIII>I
    add rsp, 48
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L5
.L6:
    push qword [rbp-112]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L46
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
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

