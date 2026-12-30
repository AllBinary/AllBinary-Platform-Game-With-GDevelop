; Generated Code Do Not Modify
; jpackage org.allbinary.game.layer

; jclass GDMinimap extends Object
; jfield GDMinimap dots pixels used count width height shiftX shiftY follow round rotate sweep speed focusX focusY angle radiusX radiusY scaleX scaleY
; jreflect GDMinimap dots:18:ArrayList pixels:2:int[] used:2:int count:2:int width:2:int height:2:int shiftX:2:int shiftY:2:int follow:2:boolean round:2:boolean rotate:2:boolean sweep:2:double speed:2:double focusX:2:double focusY:2:double angle:2:double radiusX:2:double radiusY:2:double scaleX:2:double scaleY:2:double
; jprim GDMinimap used count width height shiftX shiftY follow round rotate sweep speed focusX focusY angle radiusX radiusY scaleX scaleY
; jfref GDMinimap dots:ArrayList pixels:int[]
section .data
g_GDMinimap__sinit: dq 0
g_GDMinimap__sv_NONE: dq 0
section .text
f_GDMinimap__sget_NONE: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDMinimap__clinit ; jsig >I
    push qword [g_GDMinimap__sv_NONE]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDMinimap__sset_NONE: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDMinimap__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDMinimap__sv_NONE]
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
f_GDMinimap__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDMinimap__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDMinimap__sinit], 1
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
    lea rax, [g_GDMinimap__sv_NONE]
    push rax
    call f_GDMinimap__new_0 ; jsig >I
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
f_GDMinimap__initFields: ; jsig I>I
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
    call f_GDMinimap__uset_dots ; jsig II>I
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
    push 0
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDMinimap__uset_pixels ; jsig II>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDMinimap__init_0: ; jsig I>I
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
    call f_GDMinimap__initFields ; jsig I>I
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
f_GDMinimap__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDMinimap__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDMinimap
    push jsize_GDMinimap
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDMinimap__init_0 ; jsig I>I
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
f_GDMinimap__m_begin_14__pOZZZDDDDDDDIIL__xGDGameLayer_boolean_boolean_boolean_double_double_double_double_double_double_double_int_int_long: ; jsig IIIIIIIIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 120
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+120]
    mov [rbp-16], rax
    mov rax, [rbp+112]
    mov [rbp-24], rax
    mov rax, [rbp+104]
    mov [rbp-32], rax
    mov rax, [rbp+96]
    mov [rbp-40], rax
    mov rax, [rbp+88]
    mov [rbp-48], rax
    mov rax, [rbp+80]
    mov [rbp-56], rax
    mov rax, [rbp+72]
    mov [rbp-64], rax
    mov rax, [rbp+64]
    mov [rbp-72], rax
    mov rax, [rbp+56]
    mov [rbp-80], rax
    mov rax, [rbp+48]
    mov [rbp-88], rax
    mov rax, [rbp+40]
    mov [rbp-96], rax
    mov rax, [rbp+32]
    mov [rbp-104], rax
    mov rax, [rbp+24]
    mov [rbp-112], rax
    mov rax, [rbp+16]
    mov [rbp-120], rax
    push qword [rbp+128]
    push 0
    call f_GDMinimap__uset_used ; jsig II>I
    add rsp, 16
    push qword [rbp+128]
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_GDMinimap__uset_width ; jsig II>I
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
    push qword [rbp+128]
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_GDMinimap__uset_height ; jsig II>I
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
    push qword [rbp+128]
    push qword [rbp-104]
    call f_GDMinimap__uset_shiftX ; jsig II>I
    add rsp, 16
    push qword [rbp+128]
    push qword [rbp-112]
    call f_GDMinimap__uset_shiftY ; jsig II>I
    add rsp, 16
    push qword [rbp+128]
    push qword [rbp-24]
    call f_GDMinimap__uset_follow ; jsig II>I
    add rsp, 16
    push qword [rbp+128]
    push qword [rbp-32]
    call f_GDMinimap__uset_round ; jsig II>I
    add rsp, 16
    push qword [rbp+128]
    push qword [rbp-40]
    call f_GDMinimap__uset_rotate ; jsig II>I
    add rsp, 16
    push qword [rbp+128]
    push qword [rbp-64]
    call f_GDMinimap__uset_speed ; jsig II>I
    add rsp, 16
    push qword [rbp+128]
    push qword [rbp+128]
    call f_GDMinimap__uget_sweep ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-120]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 4562254508917369340 ; 0.001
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
    mov rax, 360
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fmod ; jsig DD>D
    add rsp, 16
    push rax
    call f_GDMinimap__uset_sweep ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+128]
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDMinimap__uset_focusX ; jsig II>I
    add rsp, 16
    push qword [rbp+128]
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-96]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-80]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDMinimap__uset_focusY ; jsig II>I
    add rsp, 16
    push qword [rbp+128]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDMinimap__uset_angle ; jsig II>I
    add rsp, 16
    push qword [rbp+128]
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+128]
    call f_GDMinimap__uget_width ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4611686018427387904 ; 2.0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDMinimap__uset_radiusX ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+128]
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+128]
    call f_GDMinimap__uget_height ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4611686018427387904 ; 2.0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDMinimap__uset_radiusY ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+128]
    push qword [rbp+128]
    call f_GDMinimap__uget_radiusX ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    cmp qword [rbp-24], 0
    jz .L3
    mov rax, [rbp-56]
    jmp .L4
.L3:
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
.L4:
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDMinimap__uset_scaleX ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+128]
    push qword [rbp+128]
    call f_GDMinimap__uget_radiusY ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    cmp qword [rbp-24], 0
    jz .L5
    mov rax, [rbp-56]
    jmp .L6
.L5:
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-96]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
.L6:
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDMinimap__uset_scaleY ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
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
f_GDMinimap__m_focus_1__pO__xBasicArrayList: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDMinimap__uget_follow ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-16]
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp-16]
    push 0
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    push qword [rbp+24]
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_CenterX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDMinimap__uget_shiftX ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    call f_jgetf_viewOriginX__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDMinimap__uset_focusX ; jsig II>I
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
    push qword [rbp+24]
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_CenterY_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDMinimap__uget_shiftY ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    call f_jgetf_viewOriginY__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDMinimap__uset_focusY ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDMinimap__uget_rotate ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp+24]
    xor eax, eax
    push rax
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Angle_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDMinimap__uset_angle ; jsig II>I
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
; jstr 9ee390fe2592c56e7da7 6 83 113 117 97 114 101
; jstr 70402136ef101efaa730 8 84 114 105 97 110 103 108 101
; jstr 7d11e998759227d0e9ec 4 83 116 97 114
; jstr 1dd522d8fef3ff503518 7 68 105 97 109 111 110 100
f_GDMinimap__m_mark_6__pOSSDZZ__xBasicArrayList_String_String_double_boolean_boolean: ; jsig IIIIIII>I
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
    mov rax, [rbp+24]
    mov [rbp-48], rax
    mov rax, [rbp+16]
    mov [rbp-56], rax
    push qword [rbp-24]
    call f_GDRichText__s_rgb_1__hS__xString ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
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
    push qword [rbp+64]
    call f_GDMinimap__uget_angle ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_cos_1 ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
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
    push qword [rbp+64]
    call f_GDMinimap__uget_angle ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_sin_1 ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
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
    call f_jr_lmark ; jsig >I
    mov [rbp-88], rax
    xor eax, eax
    mov [rbp-96], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
    mov rax, 1
    mov [rbp-112], rax
.L4:
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-112], 0
    jnz .L6
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L6:
    mov qword [rbp-112], 0
    push qword [rbp-8]
    mov rax, [rbp-96]
    push rax
    push qword [rbp-16]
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
    jnz .L7
    jmp .L5
.L7:
    call f_jr_lmark ; jsig >I
    mov [rbp-120], rax
    push qword [rbp-16]
    push qword [rbp-96]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-128], rax
    push qword [rbp-128]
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
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jm_isDestroyed_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    jmp .L4
    jmp .L10
.L9:
    cmp qword [g_jexc], 0
    je .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
.L10:
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_CenterX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDMinimap__uget_shiftX ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-128]
    call f_jgetf_viewOriginX__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+64]
    call f_GDMinimap__uget_focusX ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-136], rax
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
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_CenterY_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDMinimap__uget_shiftY ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-128]
    call f_jgetf_viewOriginY__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+64]
    call f_GDMinimap__uget_focusY ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-144], rax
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
    mov rax, [rbp-136]
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-144]
    mov rcx, [rbp-80]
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
    push qword [rbp+64]
    call f_GDMinimap__uget_scaleX ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-152], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, [rbp-144]
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-136]
    mov rcx, [rbp-80]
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
    push qword [rbp+64]
    call f_GDMinimap__uget_scaleY ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-160], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+64]
    call f_GDMinimap__uget_round ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L14
    mov rax, [rbp-152]
    push rax
    push qword [rbp+64]
    call f_GDMinimap__uget_radiusX ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-160]
    push rax
    push qword [rbp+64]
    call f_GDMinimap__uget_radiusY ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    jmp .L15
.L14:
    mov rax, [rbp-152]
    push rax
    push qword [rbp+64]
    call f_GDMinimap__uget_radiusX ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-160]
    push rax
    push qword [rbp+64]
    call f_GDMinimap__uget_radiusY ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
.L15:
    mov [rbp-168], rax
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
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L17
    cmp qword [rbp-48], 0
    jnz .L18
    jmp .L4
.L18:
    mov rax, [rbp-152]
    mov rcx, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-152], rax
    mov rax, [rbp-160]
    mov rcx, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-160], rax
.L17:
    push qword [rbp-8]
    push qword [rbp+64]
    call f_GDMinimap__uget_used ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDMinimap__uget_dots ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L19
    push qword [rbp+64]
    call f_GDMinimap__uget_dots ; jsig I>I
    add rsp, 8
    push rax
    push 6
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hA__xintA ; jsig II>I
    add rsp, 16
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
    jmp .L21
.L19:
    cmp qword [g_jexc], 0
    je .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L22:
.L21:
    push qword [rbp+64]
    call f_GDMinimap__uget_dots ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    push qword [rbp+64]
    call f_GDMinimap__uget_used ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    call f_GDMinimap__uset_used ; jsig II>I
    add rsp, 16
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-176]
    push 0
    push qword [rbp-152]
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    push qword [rbp-176]
    push 1
    push qword [rbp-160]
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    call f_jr_aset ; jsig III>I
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
    push qword [rbp-176]
    push 2
    push qword [rbp-64]
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    push qword [rbp-176]
    push 3
    push 1
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aset ; jsig III>I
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
    push qword [rbp-176]
    push 4
    lea rax, [jlso_9ee390fe2592c56e7da7]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L28
    mov rax, 4
    jmp .L29
.L28:
    lea rax, [jlso_70402136ef101efaa730]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L30
    mov rax, 3
    jmp .L31
.L30:
    lea rax, [jlso_7d11e998759227d0e9ec]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L32
    mov rax, 10
    jmp .L33
.L32:
    lea rax, [jlso_1dd522d8fef3ff503518]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
    mov rax, 8
    jmp .L35
.L34:
    xor eax, eax
.L35:
.L33:
.L31:
.L29:
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    push qword [rbp-176]
    push 5
    push qword [rbp+64]
    call f_GDMinimap__uget_angle ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    cmp qword [rbp-56], 0
    jz .L37
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Angle_0 ; jsig I>I
    add rsp, 8
    jmp .L38
.L37:
    xor eax, eax
.L38:
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_aset ; jsig III>I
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
    push qword [rbp-120]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L4
.L5:
    push qword [rbp-88]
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDMinimap__m_finish_0: ; jsig I>I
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
    push qword [rbp+16]
    call f_GDMinimap__uget_used ; jsig I>I
    add rsp, 8
    push rax
    call f_GDMinimap__uset_count ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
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
f_GDMinimap__m_line_5__pIIIII: ; jsig IIIIII>I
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
    push 1
    mov rax, [rbp-32]
    sub rax, [rbp-16]
    movsxd rax, eax
    push rax
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-40]
    sub rax, [rbp-24]
    movsxd rax, eax
    push rax
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
    xor eax, eax
    mov [rbp-64], rax
    mov rax, 1
    mov [rbp-72], rax
.L1:
    cmp qword [rbp-72], 0
    jnz .L3
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    mov [rbp-64], rax
.L3:
    mov qword [rbp-72], 0
    mov rax, [rbp-64]
    cmp rax, [rbp-56]
    jle .L4
    jmp .L2
.L4:
    mov rax, [rbp-16]
    push rax
    mov rax, [rbp-32]
    sub rax, [rbp-16]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, [rbp-64]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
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
    mov rax, [rbp-56]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_Math__s_roundFloat_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-80], rax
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
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-40]
    sub rax, [rbp-24]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, [rbp-64]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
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
    mov rax, [rbp-56]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_Math__s_roundFloat_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-88], rax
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
    cmp qword [rbp-80], 0
    jl .L8
    mov rax, [rbp-80]
    push rax
    push qword [rbp+56]
    call f_GDMinimap__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L8
    cmp qword [rbp-88], 0
    jl .L8
    mov rax, [rbp-88]
    push rax
    push qword [rbp+56]
    call f_GDMinimap__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L8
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
    push qword [rbp+56]
    call f_GDMinimap__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-88]
    push rax
    push qword [rbp+56]
    call f_GDMinimap__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    add rax, [rbp-80]
    movsxd rax, eax
    push rax
    mov rax, 4278190080
    movsxd rax, eax
    or rax, [rbp-48]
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
.L7:
    jmp .L1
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
f_GDMinimap__m_paint_3__pOII__xGraphics_int_int: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 192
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
    push qword [rbp+40]
    call f_GDMinimap__uget_width ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L4
    push qword [rbp+40]
    call f_GDMinimap__uget_height ; jsig I>I
    add rsp, 8
    test rax, rax
    jg .L2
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
.L1:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDMinimap__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDMinimap__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDMinimap__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDMinimap__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDMinimap__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDMinimap__uset_pixels ; jsig II>I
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
    jmp .L7
.L5:
    cmp qword [g_jexc], 0
    je .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L9
.L8:
    push qword [rbp+40]
    call f_GDMinimap__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_Arrays__s_fill_2__hAI ; jsig II>I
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
.L9:
.L7:
    push qword [rbp+40]
    call f_GDMinimap__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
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
    push qword [rbp+40]
    call f_GDMinimap__uget_height ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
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
    call f_GDMinimap__uget_speed ; jsig I>I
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
    jp .L16
    je .L14
.L16:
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
    push qword [rbp+40]
    push qword [rbp-40]
    push qword [rbp-48]
    mov rax, [rbp-40]
    push rax
    push qword [rbp+40]
    call f_GDMinimap__uget_radiusX ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDMinimap__uget_sweep ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_cos_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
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
    mov rax, [rbp-48]
    push rax
    push qword [rbp+40]
    call f_GDMinimap__uget_radiusY ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDMinimap__uget_sweep ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_sin_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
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
    push 5618585
    call f_jm_line_5__hIIIII__xint_int_int_int_int__of_org_dallbinary_dgame_dlayer_dGDMinimap ; jsig IIIIII>I
    add rsp, 48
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
.L13:
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    xor eax, eax
    mov [rbp-64], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L18:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-80], 0
    jnz .L20
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    mov [rbp-64], rax
.L20:
    mov qword [rbp-80], 0
    push qword [rbp-8]
    mov rax, [rbp-64]
    push rax
    push qword [rbp+40]
    call f_GDMinimap__uget_count ; jsig I>I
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
    jnz .L21
    jmp .L19
.L21:
    call f_jr_lmark ; jsig >I
    mov [rbp-88], rax
    push qword [rbp+40]
    call f_GDMinimap__uget_dots ; jsig I>I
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
    jz .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L22:
    mov rax, [rbp-40]
    push rax
    push qword [rbp-96]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-104], rax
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
    mov rax, [rbp-48]
    push rax
    push qword [rbp-96]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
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
    push qword [rbp-96]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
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
    push qword [rbp-8]
    push qword [rbp-96]
    push 4
    call f_jr_aget ; jsig II>I
    add rsp, 16
    test rax, rax
    je .L29
    push qword [rbp-96]
    push 4
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cmp rax, 4
    jne .L27
.L29:
    mov eax, 1
    jmp .L28
.L27:
    xor eax, eax
.L28:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L26
    xor eax, eax
    sub rax, [rbp-120]
    movsxd rax, eax
    mov [rbp-128], rax
    mov rax, 1
    mov [rbp-136], rax
.L30:
    cmp qword [rbp-136], 0
    jnz .L32
    mov rax, [rbp-128]
    add rax, 1
    movsxd rax, eax
    mov [rbp-128], rax
.L32:
    mov qword [rbp-136], 0
    mov rax, [rbp-128]
    cmp rax, [rbp-120]
    jle .L33
    jmp .L31
.L33:
    push qword [rbp-96]
    push 4
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cmp rax, 4
    jne .L34
    mov rax, [rbp-120]
    jmp .L35
.L34:
    mov rax, [rbp-120]
    imul rax, [rbp-120]
    movsxd rax, eax
    push rax
    mov rax, [rbp-128]
    imul rax, [rbp-128]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_sqrt_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
.L35:
    mov [rbp-144], rax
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
    push qword [rbp+40]
    mov rax, [rbp-104]
    sub rax, [rbp-144]
    movsxd rax, eax
    push rax
    mov rax, [rbp-112]
    add rax, [rbp-128]
    movsxd rax, eax
    push rax
    mov rax, [rbp-104]
    add rax, [rbp-144]
    movsxd rax, eax
    push rax
    mov rax, [rbp-112]
    add rax, [rbp-128]
    movsxd rax, eax
    push rax
    push qword [rbp-96]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_line_5__hIIIII__xint_int_int_int_int__of_org_dallbinary_dgame_dlayer_dGDMinimap ; jsig IIIIII>I
    add rsp, 48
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
    jmp .L30
.L31:
    jmp .L38
.L26:
    cmp qword [g_jexc], 0
    je .L39
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L40
.L39:
    push qword [rbp-96]
    push 4
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cmp rax, 8
    jne .L41
    mov rax, 4
    jmp .L42
.L41:
    push qword [rbp-96]
    push 4
    call f_jr_aget ; jsig II>I
    add rsp, 16
.L42:
    mov [rbp-128], rax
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
    mov rax, [rbp-104]
    mov [rbp-136], rax
    mov rax, [rbp-112]
    mov [rbp-144], rax
    xor eax, eax
    mov [rbp-152], rax
    mov rax, 1
    mov [rbp-160], rax
.L44:
    cmp qword [rbp-160], 0
    jnz .L46
    mov rax, [rbp-152]
    add rax, 1
    movsxd rax, eax
    mov [rbp-152], rax
.L46:
    mov qword [rbp-160], 0
    mov rax, [rbp-152]
    cmp rax, [rbp-128]
    jle .L47
    jmp .L45
.L47:
    push qword [rbp-96]
    push 5
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-152]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4645040803167600640 ; 360.0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-128]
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
    push rax
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L48
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L48:
    cmp qword [rbp-128], 10
    jne .L49
    push qword [rbp-152]
    push 2
    call f_jirem ; jsig II>I
    add rsp, 16
    cmp rax, 1
    jne .L49
    push qword [rbp-120]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    jmp .L50
.L49:
    mov rax, [rbp-120]
.L50:
    mov [rbp-176], rax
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
    mov rax, [rbp-104]
    push rax
    mov rax, [rbp-176]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-168]
    call f_Math__s_cos_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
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
    mov [rbp-184], rax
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
    mov rax, [rbp-112]
    push rax
    mov rax, [rbp-176]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-168]
    call f_Math__s_sin_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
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
    mov [rbp-192], rax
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
    cmp qword [rbp-152], 0
    jle .L54
    push qword [rbp+40]
    push qword [rbp-136]
    push qword [rbp-144]
    push qword [rbp-184]
    push qword [rbp-192]
    push qword [rbp-96]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_line_5__hIIIII__xint_int_int_int_int__of_org_dallbinary_dgame_dlayer_dGDMinimap ; jsig IIIIII>I
    add rsp, 48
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
.L54:
    mov rax, [rbp-184]
    mov [rbp-136], rax
    mov rax, [rbp-192]
    mov [rbp-144], rax
    jmp .L44
.L45:
.L40:
.L38:
    push qword [rbp-88]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L18
.L19:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDMinimap__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp+40]
    call f_GDMinimap__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp+40]
    call f_GDMinimap__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDMinimap__uget_height ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jm_drawRGB_8__hAIIIIIIZ__xintA_int_int_int_int_int_int_boolean ; jsig IIIIIIIII>I
    add rsp, 72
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

