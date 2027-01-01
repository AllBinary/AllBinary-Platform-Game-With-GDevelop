; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDPathMotion extends Object
; jfield GDPathMotion provider obstacles speedLimits grids routes navigationCells originX originY columns rows cellWidth cellHeight navigationObstacles
; jreflect GDPathMotion provider:2:Navigation obstacles:18:ArrayList speedLimits:18:WeakHashMap grids:18:WeakHashMap routes:18:WeakHashMap navigationCells:2:String originX:2:int originY:2:int columns:2:int rows:2:int cellWidth:2:int cellHeight:2:int navigationObstacles:2:String
; jprim GDPathMotion originX originY columns rows cellWidth cellHeight
; jfref GDPathMotion provider:Navigation obstacles:ArrayList speedLimits:WeakHashMap grids:WeakHashMap routes:WeakHashMap navigationCells:String navigationObstacles:String
section .data
g_GDPathMotion__sinit: dq 0
g_GDPathMotion__sv_GRID: dq 0
section .text
f_GDPathMotion__sget_GRID: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDPathMotion__clinit ; jsig >I
    push qword [g_GDPathMotion__sv_GRID]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPathMotion__sset_GRID: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDPathMotion__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDPathMotion__sv_GRID]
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
g_GDPathMotion__sv_factory: dq 0
section .text
f_GDPathMotion__sget_factory: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDPathMotion__clinit ; jsig >I
    push qword [g_GDPathMotion__sv_factory]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPathMotion__sset_factory: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDPathMotion__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDPathMotion__sv_factory]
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
g_GDPathMotion__sv_EMPTY: dq 0
section .text
f_GDPathMotion__sget_EMPTY: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDPathMotion__clinit ; jsig >I
    push qword [g_GDPathMotion__sv_EMPTY]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPathMotion__sset_EMPTY: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDPathMotion__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDPathMotion__sv_EMPTY]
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
f_GDPathMotion__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDPathMotion__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDPathMotion__sinit], 1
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
    lea rax, [g_GDPathMotion__sv_GRID]
    push rax
    call f_GDPathMotion_GridNavigation__new_0 ; jsig >I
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
    lea rax, [g_GDPathMotion__sv_factory]
    push rax
    call f_GDPathMotion_GridNavigationFactory__new_0 ; jsig >I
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
    lea rax, [g_GDPathMotion__sv_EMPTY]
    push rax
    call f_GDPathMotion__new_0 ; jsig >I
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
; jstr d41d8cd98f00b204e980 0
f_GDPathMotion__initFields: ; jsig I>I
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
    call f_GDPathMotion__sget_GRID ; jsig >I
    push rax
    call f_GDPathMotion__uset_provider ; jsig II>I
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
    call f_ArrayList__new_0 ; jsig >I
    push rax
    call f_GDPathMotion__uset_obstacles ; jsig II>I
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
    call f_WeakHashMap__new_0 ; jsig >I
    push rax
    call f_GDPathMotion__uset_speedLimits ; jsig II>I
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
    call f_WeakHashMap__new_0 ; jsig >I
    push rax
    call f_GDPathMotion__uset_grids ; jsig II>I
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
    call f_WeakHashMap__new_0 ; jsig >I
    push rax
    call f_GDPathMotion__uset_routes ; jsig II>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDPathMotion__uset_navigationCells ; jsig II>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDPathMotion__uset_navigationObstacles ; jsig II>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPathMotion__init_0: ; jsig I>I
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
    call f_GDPathMotion__initFields ; jsig I>I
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
f_GDPathMotion__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDPathMotion__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDPathMotion
    push jsize_GDPathMotion
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDPathMotion__init_0 ; jsig I>I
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
f_GDPathMotion__s_registerNavigation_1__pO: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDPathMotion__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDPathMotion__sset_factory ; jsig I>I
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
f_GDPathMotion__m_movingAround_3__pODD__xGDGameLayer_double_double: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    call f_GDPathMotion__uget_routes ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
    push qword [rbp-40]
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
    cmp qword [rbp-40], 0
    je .L2
    push qword [rbp-40]
    call f_jgetf_speed__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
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
    jbe .L2
    push qword [rbp-40]
    call f_jgetf_heading__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 360
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_IEEEremainder_2__hDD ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-32]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L2
    mov eax, 1
    jmp .L3
.L2:
    xor eax, eax
.L3:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPathMotion__m_speed_1__pO__xGDGameLayer: ; jsig II>I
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
    push qword [rbp+24]
    call f_GDPathMotion__uget_routes ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    mov [rbp-24], rax
    push qword [rbp-24]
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
    cmp qword [rbp-24], 0
    jne .L2
    xor eax, eax
    jmp .L3
.L2:
    push qword [rbp-24]
    call f_jgetf_speed__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
.L3:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPathMotion__m_found_1__pO__xGDGameLayer: ; jsig II>I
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
    push qword [rbp+24]
    call f_GDPathMotion__uget_routes ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    mov [rbp-24], rax
    push qword [rbp-24]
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
    cmp qword [rbp-24], 0
    je .L2
    push qword [rbp-24]
    call f_jgetf_pending__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L2
    push qword [rbp-24]
    call f_jgetf_failedRefresh__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L2
    push qword [rbp-24]
    call f_jgetf_points__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L2
    mov eax, 1
    jmp .L3
.L2:
    xor eax, eax
.L3:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPathMotion__m_paint_4__pOOII__xGDGameLayer_Graphics_int_int: ; jsig IIIII>I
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
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp+48]
    call f_GDPathMotion__uget_routes ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
    push qword [rbp-48]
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
    cmp qword [rbp-48], 0
    je .L5
    push qword [rbp-48]
    call f_jgetf_pending__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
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
    push qword [rbp-24]
    call f_jm_getColor_0 ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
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
    push qword [rbp-24]
    push 4868682
    call f_jm_setColor_1__hI__xint ; jsig II>I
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
    mov rax, [rbp-32]
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-64], rax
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
    mov rax, [rbp-40]
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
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
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
    push qword [rbp-48]
    call f_jgetf_next__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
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
    mov rax, 1
    mov [rbp-104], rax
.L13:
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-104], 0
    jnz .L15
    mov rax, [rbp-88]
    add rax, 1
    movsxd rax, eax
    mov [rbp-88], rax
.L15:
    mov qword [rbp-104], 0
    push qword [rbp-8]
    mov rax, [rbp-88]
    push rax
    push qword [rbp-48]
    call f_jgetf_points__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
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
    jnz .L16
    jmp .L14
.L16:
    call f_jr_lmark ; jsig >I
    mov [rbp-112], rax
    push qword [rbp-48]
    call f_jgetf_points__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I>I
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
    mov rax, [rbp-32]
    push rax
    push qword [rbp-120]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-128], rax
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
    mov rax, [rbp-40]
    push rax
    push qword [rbp-120]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-136], rax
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
    push qword [rbp-24]
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-128]
    push qword [rbp-136]
    call f_jm_drawLine_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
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
    push qword [rbp-24]
    push qword [rbp-64]
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-128]
    mov rax, [rbp-136]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_drawLine_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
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
    mov rax, [rbp-128]
    mov [rbp-64], rax
    mov rax, [rbp-136]
    mov [rbp-72], rax
    push qword [rbp-112]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L13
.L14:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L22:
    push qword [rbp-24]
    push qword [rbp-56]
    call f_jm_setColor_1__hI__xint ; jsig II>I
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
f_GDPathMotion__m_limit_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_GDPathMotion__uget_speedLimits ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    xor eax, eax
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getOrDefault_2__hOO ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_unbox ; jsig I>I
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
f_GDPathMotion__m_setSpeedLimit_2__pOD__xGDGameLayer_double: ; jsig III>I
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
    call f_GDPathMotion__uget_speedLimits ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-24]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_put_2__hOO ; jsig III>I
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
; jstr dbdd4bdfb4316daf0334 1 124
f_GDPathMotion__m_containsObstacle_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_GDPathMotion__uget_navigationCells ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L1
    push qword [rbp+24]
    call f_GDPathMotion__uget_navigationObstacles ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_dbdd4bdfb4316daf0334]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_name__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_dbdd4bdfb4316daf0334]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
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
f_GDPathMotion__m_traversable_2__pII: ; jsig III>I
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
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    push 0
    push 0
    call f_jm_cost_4__hIIII__xint_int_int_int__of_org_dallbinary_dgame_dcanvas_dGDPathMotion ; jsig IIIII>I
    add rsp, 40
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L1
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
; jstr d91ba5d3a3ddb72887d3 35 73 110 118 97 108 105 100 32 115 99 101 110 101 32 110 97 118 105 103 97 116 105 111 110 32 100 105 109 101 110 115 105 111 110 115
f_GDPathMotion__m_setNavigation_8__pSIIIIIIS: ; jsig IIIIIIIII>I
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
    mov rax, [rbp+72]
    mov [rbp-16], rax
    mov rax, [rbp+64]
    mov [rbp-24], rax
    mov rax, [rbp+56]
    mov [rbp-32], rax
    mov rax, [rbp+48]
    mov [rbp-40], rax
    mov rax, [rbp+40]
    mov [rbp-48], rax
    mov rax, [rbp+32]
    mov [rbp-56], rax
    mov rax, [rbp+24]
    mov [rbp-64], rax
    mov rax, [rbp+16]
    mov [rbp-72], rax
    push qword [rbp-8]
    push qword [rbp+80]
    call f_GDPathMotion__uget_columns ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-40]
    jne .L2
    push qword [rbp+80]
    call f_GDPathMotion__uget_rows ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-48]
    jne .L2
    push qword [rbp+80]
    call f_GDPathMotion__uget_originX ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-24]
    jne .L2
    push qword [rbp+80]
    call f_GDPathMotion__uget_originY ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-32]
    jne .L2
    push qword [rbp+80]
    call f_GDPathMotion__uget_cellWidth ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-56]
    jne .L2
    push qword [rbp+80]
    call f_GDPathMotion__uget_cellHeight ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-64]
    jne .L2
    push qword [rbp+80]
    call f_GDPathMotion__uget_navigationCells ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp+80]
    call f_GDPathMotion__uget_navigationObstacles ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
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
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-40]
    imul rax, [rbp-48]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L9
    cmp qword [rbp-56], 1
    jl .L9
    cmp qword [rbp-64], 1
    jge .L7
.L9:
    mov eax, 1
    jmp .L8
.L7:
    xor eax, eax
.L8:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    lea rax, [jlso_d91ba5d3a3ddb72887d3]
    shr rax, 3
    push rax
    call f_IllegalArgumentException__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I>I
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
    jmp .L11
.L6:
    cmp qword [g_jexc], 0
    je .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
.L11:
    push qword [rbp+80]
    call f_GDPathMotion__sget_factory ; jsig >I
    push rax
    push qword [rbp-16]
    push qword [rbp-40]
    push qword [rbp-48]
    call f_jm_bake_3__hSII__xString_int_int ; jsig IIII>I
    add rsp, 32
    push rax
    call f_GDPathMotion__uset_provider ; jsig II>I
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
    push qword [rbp+80]
    push qword [rbp-16]
    call f_GDPathMotion__uset_navigationCells ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-72]
    call f_GDPathMotion__uset_navigationObstacles ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-24]
    call f_GDPathMotion__uset_originX ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-32]
    call f_GDPathMotion__uset_originY ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-40]
    call f_GDPathMotion__uset_columns ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-48]
    call f_GDPathMotion__uset_rows ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-56]
    call f_GDPathMotion__uset_cellWidth ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-64]
    call f_GDPathMotion__uset_cellHeight ; jsig II>I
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
f_GDPathMotion__m_distanceSquared_1__pO__xGDGameLayer: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_GDPathMotion__uget_routes ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    mov [rbp-24], rax
    push qword [rbp-24]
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
    cmp qword [rbp-24], 0
    jne .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jgetf_targetX__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-32], rax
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
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jgetf_targetY__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-40], rax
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
    mov rax, [rbp-32]
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-40]
    mov rcx, [rbp-40]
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
    call f_jr_d2i ; jsig I>I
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
f_GDPathMotion__m_moving_1__pO__xGDGameLayer: ; jsig II>I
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
    push qword [rbp-16]
    call f_jm_found_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_speed_1__hO__xGDGameLayer ; jsig II>I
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
    jbe .L1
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
f_GDPathMotion__m_reached_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_GDPathMotion__uget_routes ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_containsKey_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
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
f_GDPathMotion__m_stepNavigation_12__pOOSLDDZDDSID__xGDGameLayer_GDInstructionState_String_long_double_double_boolean_double_double_String_int_double: ; jsig IIIIIIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 152
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+104]
    mov [rbp-16], rax
    mov rax, [rbp+96]
    mov [rbp-24], rax
    mov rax, [rbp+88]
    mov [rbp-32], rax
    mov rax, [rbp+80]
    mov [rbp-40], rax
    mov rax, [rbp+72]
    mov [rbp-48], rax
    mov rax, [rbp+64]
    mov [rbp-56], rax
    mov rax, [rbp+56]
    mov [rbp-64], rax
    mov rax, [rbp+48]
    mov [rbp-72], rax
    mov rax, [rbp+40]
    mov [rbp-80], rax
    mov rax, [rbp+32]
    mov [rbp-88], rax
    mov rax, [rbp+24]
    mov [rbp-96], rax
    mov rax, [rbp+16]
    mov [rbp-104], rax
    push qword [rbp-8]
    push qword [rbp-24]
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jm_enabled_2__hOS__xGDGameLayer_String ; jsig III>I
    add rsp, 24
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+112]
    call f_GDPathMotion__uget_routes ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_remove_1__hO__xGDGameLayer ; jsig II>I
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
    push 1
    push qword [rbp+112]
    call f_GDPathMotion__uget_cellWidth ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push 1
    push qword [rbp+112]
    call f_GDPathMotion__uget_cellHeight ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+112]
    push qword [rbp-16]
    push qword [rbp-40]
    push qword [rbp-112]
    push qword [rbp-120]
    push 1
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-80]
    push 0
    push qword [rbp+112]
    call f_GDPathMotion__uget_originX ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+112]
    call f_GDPathMotion__uget_originY ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_step_13__hOLIIZDDZDDIII__xGDGameLayer_long_int_int_boolean_double_double_boolean_double_double_int_int_int ; jsig IIIIIIIIIIIIII>I
    add rsp, 112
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
    push qword [rbp+112]
    push qword [rbp-16]
    call f_jm_moving_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    cmp qword [rbp-96], 0
    jle .L9
    push qword [rbp-88]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L7
.L9:
    mov eax, 1
    jmp .L8
.L7:
    xor eax, eax
.L8:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L10
.L6:
    cmp qword [g_jexc], 0
    je .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
.L10:
    push qword [rbp+112]
    call f_GDPathMotion__uget_routes ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    mov [rbp-128], rax
    push qword [rbp-128]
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
    push qword [rbp-128]
    call f_jgetf_heading__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-104]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-136], rax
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
    mov rax, [rbp-96]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-136]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 4645040803167600640 ; 360.0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    push qword [rbp-96]
    call f_Math__s_floorMod_2__hII ; jsig II>I
    add rsp, 16
    mov [rbp-144], rax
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
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    push qword [rbp-144]
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_getAnimation_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-152], rax
    push qword [rbp-152]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-152]
    call f_jm_setAnimation_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp-16]
    call f_jm_resetAnimation_0 ; jsig I>I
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
; jstr d41d8cd98f00b204e980 0
f_GDPathMotion__m_clear_0: ; jsig I>I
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
    call f_GDPathMotion__sget_GRID ; jsig >I
    push rax
    call f_GDPathMotion__uset_provider ; jsig II>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDPathMotion__uset_navigationCells ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    call f_GDPathMotion__uget_obstacles ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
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
    push qword [rbp+16]
    call f_GDPathMotion__uget_speedLimits ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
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
    call f_GDPathMotion__uget_grids ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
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
    push qword [rbp+16]
    call f_GDPathMotion__uget_routes ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPathMotion__m_beginFrame_0: ; jsig I>I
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
    call f_GDPathMotion__uget_obstacles ; jsig I>I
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
f_GDPathMotion__m_obstacles_3__pOZD__xBasicArrayList_boolean_double: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    call f_GDPathMotion__uget_obstacles ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    cmp qword [rbp-24], 0
    jz .L1
    mov rax, -1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L2
.L1:
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-32]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
.L2:
    push rax
    call f_GDPathMotion_Obstacle__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_add_1__hO__xGDPathMotion_Obstacle ; jsig II>I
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
f_GDPathMotion__m_destination_3__pOII__xGDGameLayer_int_int: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    call f_GDPathMotion__uget_routes ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
    push qword [rbp-40]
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
    cmp qword [rbp-40], 0
    je .L3
    push qword [rbp-40]
    call f_jgetf_targetX__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-24]
    jne .L3
    push qword [rbp-40]
    call f_jgetf_targetY__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-32]
    jne .L3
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
    push qword [rbp-40]
    push 0
    call f_jsetf_failedRefresh__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig II>I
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
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push qword [rbp-32]
    call f_GDPathMotion_Route__new_3 ; jsig III>I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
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
    cmp qword [rbp-40], 0
    je .L10
    push qword [rbp-40]
    call f_jgetf_x__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L10
    push qword [rbp-40]
    call f_jgetf_y__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L10
    mov eax, 1
    jmp .L11
.L10:
    xor eax, eax
.L11:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    push qword [rbp-48]
    push qword [rbp-40]
    call f_jgetf_x__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_x__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig II>I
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
    push qword [rbp-48]
    push qword [rbp-40]
    call f_jgetf_y__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_y__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig II>I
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
    push qword [rbp-48]
    push qword [rbp-40]
    call f_jgetf_speed__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_speed__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig II>I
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
    push qword [rbp-48]
    push qword [rbp-40]
    call f_jgetf_angle__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_angle__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig II>I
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
    push qword [rbp-48]
    push qword [rbp-40]
    call f_jgetf_heading__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_heading__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig II>I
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
.L9:
    cmp qword [g_jexc], 0
    je .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
.L17:
    push qword [rbp+40]
    call f_GDPathMotion__uget_routes ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-48]
    call f_jm_put_2__hOO__xGDGameLayer_GDPathMotion_Route ; jsig III>I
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
    push qword [rbp+40]
    call f_GDPathMotion__uget_grids ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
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
    cmp qword [rbp-56], 0
    je .L21
    push qword [rbp+40]
    push qword [rbp-48]
    push qword [rbp-16]
    push qword [rbp-56]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-56]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-56]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    test rax, rax
    setne al
    movzx eax, al
    push rax
    push qword [rbp-56]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-56]
    push 4
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-56]
    push 5
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_plan_8__hOOIIZIII__xGDPathMotion_Route_GDGameLayer_int_int_boolean_int_int_int__of_org_dallbinary_dgame_dcanvas_dGDPathMotion ; jsig IIIIIIIII>I
    add rsp, 72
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
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jgetf_points__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L24
    cmp qword [rbp-40], 0
    je .L24
    push qword [rbp-40]
    call f_jgetf_next__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jgetf_points__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L24
    push qword [rbp-40]
    call f_jgetf_x__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L24
    push qword [rbp-40]
    call f_jgetf_y__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L24
    mov eax, 1
    jmp .L25
.L24:
    xor eax, eax
.L25:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L23
    push qword [rbp-40]
    push 1
    call f_jsetf_failedRefresh__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig II>I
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
    push qword [rbp+40]
    call f_GDPathMotion__uget_routes ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_put_2__hOO__xGDGameLayer_GDPathMotion_Route ; jsig III>I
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
    jmp .L28
.L23:
    cmp qword [g_jexc], 0
    je .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L29:
.L28:
.L21:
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
f_GDPathMotion__m_cellCost_6__pAIIIII__xdoubleA_int_int_int_int_int: ; jsig IIIIIII>I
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
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jr_aget ; jsig II>I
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
    jp .L2
    jne .L2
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
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp+64]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    call f_jm_cost_4__hIIII__xint_int_int_int__of_org_dallbinary_dgame_dcanvas_dGDPathMotion ; jsig IIIII>I
    add rsp, 40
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
    call f_jr_aget ; jsig II>I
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
f_GDPathMotion__m_cost_4__pIIII: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 144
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
    call f_GDPathMotion__uget_navigationCells ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    mov rax, [rbp-16]
    push rax
    push qword [rbp+48]
    call f_GDPathMotion__uget_originX ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+48]
    call f_GDPathMotion__uget_cellWidth ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_floorDiv_2__hII ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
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
    mov rax, [rbp-24]
    push rax
    push qword [rbp+48]
    call f_GDPathMotion__uget_originY ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+48]
    call f_GDPathMotion__uget_cellHeight ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_floorDiv_2__hII ; jsig II>I
    add rsp, 16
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
    push qword [rbp-8]
    cmp qword [rbp-48], 0
    jl .L7
    cmp qword [rbp-56], 0
    jl .L7
    mov rax, [rbp-48]
    push rax
    push qword [rbp+48]
    call f_GDPathMotion__uget_columns ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L7
    mov rax, [rbp-56]
    push rax
    push qword [rbp+48]
    call f_GDPathMotion__uget_rows ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L5
.L7:
    mov eax, 1
    jmp .L6
.L5:
    xor eax, eax
.L6:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-8]
    mov rax, -1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDPathMotion__uget_navigationCells ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-56]
    push rax
    push qword [rbp+48]
    call f_GDPathMotion__uget_columns ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    add rax, [rbp-48]
    movsxd rax, eax
    push rax
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    cmp rax, 49
    jne .L8
    mov rax, -1
    jmp .L9
.L8:
    mov rax, 1
.L9:
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L10
.L1:
    cmp qword [g_jexc], 0
    je .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
.L10:
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-48], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp+48]
    call f_GDPathMotion__uget_obstacles ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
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
    push qword [rbp-64]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
.L14:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-72]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L16
    jmp .L15
.L16:
    push qword [rbp-72]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    xor eax, eax
    mov [rbp-104], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-112], rax
    mov rax, 1
    mov [rbp-120], rax
.L18:
    push qword [rbp-112]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-120], 0
    jnz .L20
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    mov [rbp-104], rax
.L20:
    mov qword [rbp-120], 0
    push qword [rbp-8]
    mov rax, [rbp-104]
    push rax
    push qword [rbp-88]
    call f_jgetf_objects__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iObstacle ; jsig I>I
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
    jnz .L21
    jmp .L19
.L21:
    call f_jr_lmark ; jsig >I
    mov [rbp-128], rax
    push qword [rbp-88]
    call f_jgetf_objects__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iObstacle ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-136], rax
    push qword [rbp-136]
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
    push qword [rbp-8]
    push qword [rbp-136]
    call f_jm_isDestroyed_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L23
    jmp .L18
    jmp .L24
.L23:
    cmp qword [g_jexc], 0
    je .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
.L24:
    push qword [rbp-136]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-144]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    mov rax, [rbp-16]
    push rax
    push qword [rbp-144]
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    sub rax, [rbp-32]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L28
    mov rax, [rbp-16]
    push rax
    push qword [rbp-144]
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-144]
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    add rax, [rbp-32]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L28
    mov rax, [rbp-24]
    push rax
    push qword [rbp-144]
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    sub rax, [rbp-40]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L28
    mov rax, [rbp-24]
    push rax
    push qword [rbp-144]
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-144]
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    add rax, [rbp-40]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L28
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
    push qword [rbp-8]
    push qword [rbp-88]
    call f_jgetf_cost__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iObstacle ; jsig I>I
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
    jbe .L31
    mov eax, 1
    jmp .L32
.L31:
    xor eax, eax
.L32:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L30
    push qword [rbp-8]
    mov rax, -1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L33
.L30:
    cmp qword [g_jexc], 0
    je .L34
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L34:
.L33:
    lea rax, [rbp-48]
    push rax
    push qword [rbp-48]
    push qword [rbp-88]
    call f_jgetf_cost__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iObstacle ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
    add rsp, 16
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
    jmp .L36
.L27:
    cmp qword [g_jexc], 0
    je .L37
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L37:
.L36:
    push qword [rbp-128]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L18
.L19:
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L38
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L38:
    jmp .L14
.L15:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L39
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L39:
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
f_GDPathMotion__m_plan_8__pOOIIZIII__xGDPathMotion_Route_GDGameLayer_int_int_boolean_int_int_int: ; jsig IIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 336
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+72]
    mov [rbp-16], rax
    mov rax, [rbp+64]
    mov [rbp-24], rax
    mov rax, [rbp+56]
    mov [rbp-32], rax
    mov rax, [rbp+48]
    mov [rbp-40], rax
    mov rax, [rbp+40]
    mov [rbp-48], rax
    mov rax, [rbp+32]
    mov [rbp-56], rax
    mov rax, [rbp+24]
    mov [rbp-64], rax
    mov rax, [rbp+16]
    mov [rbp-72], rax
    push qword [rbp-16]
    push 0
    call f_jsetf_pending__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig II>I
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
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp+80]
    call f_GDPathMotion__uget_provider ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPathMotion__sget_GRID ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp+80]
    push qword [rbp-80]
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_targetX__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_targetY__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_points__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_findRoute_5__hIIIIO ; jsig IIIIII>I
    add rsp, 48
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
    jmp .L5
.L3:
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
    call f_jm_hasPathOrigin_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L9
    push qword [rbp+80]
    call f_GDPathMotion__uget_navigationCells ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L7
.L9:
    xor eax, eax
    jmp .L8
.L7:
    push qword [rbp-80]
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
.L8:
    mov [rbp-88], rax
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
    push qword [rbp-24]
    call f_jm_hasPathOrigin_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L13
    push qword [rbp+80]
    call f_GDPathMotion__uget_navigationCells ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L11
.L13:
    xor eax, eax
    jmp .L12
.L11:
    push qword [rbp-80]
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
.L12:
    mov [rbp-96], rax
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
    mov rax, [rbp-88]
    add rax, [rbp-56]
    movsxd rax, eax
    mov [rbp-104], rax
    mov rax, [rbp-96]
    add rax, [rbp-56]
    movsxd rax, eax
    mov [rbp-112], rax
    push qword [rbp-80]
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    add rax, [rbp-88]
    movsxd rax, eax
    sub rax, [rbp-64]
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    call f_Math__s_floorDiv_2__hII ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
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
    push qword [rbp-80]
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    add rax, [rbp-96]
    movsxd rax, eax
    sub rax, [rbp-72]
    movsxd rax, eax
    push rax
    push qword [rbp-40]
    call f_Math__s_floorDiv_2__hII ; jsig II>I
    add rsp, 16
    mov [rbp-128], rax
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
    push qword [rbp-16]
    call f_jgetf_targetX__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    add rax, [rbp-88]
    movsxd rax, eax
    sub rax, [rbp-64]
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    call f_Math__s_floorDiv_2__hII ; jsig II>I
    add rsp, 16
    mov [rbp-136], rax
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
    push qword [rbp-16]
    call f_jgetf_targetY__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    add rax, [rbp-96]
    movsxd rax, eax
    sub rax, [rbp-72]
    movsxd rax, eax
    push rax
    push qword [rbp-40]
    call f_Math__s_floorDiv_2__hII ; jsig II>I
    add rsp, 16
    mov [rbp-144], rax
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
    push qword [rbp-8]
    mov rax, [rbp-120]
    cmp rax, [rbp-136]
    jne .L22
    mov rax, [rbp-128]
    cmp rax, [rbp-144]
    je .L20
.L22:
    push qword [rbp+80]
    mov rax, [rbp-136]
    imul rax, [rbp-32]
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-64]
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-144]
    imul rax, [rbp-40]
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-72]
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-40]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-104]
    push qword [rbp-112]
    call f_jm_cost_4__hIIII__xint_int_int_int__of_org_dallbinary_dgame_dcanvas_dGDPathMotion ; jsig IIIII>I
    add rsp, 40
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L20
    mov eax, 1
    jmp .L21
.L20:
    xor eax, eax
.L21:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L23
.L19:
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
.L23:
    push qword [rbp-120]
    push qword [rbp-136]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    sub rax, 32
    movsxd rax, eax
    mov [rbp-152], rax
    push qword [rbp-128]
    push qword [rbp-144]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    sub rax, 32
    movsxd rax, eax
    mov [rbp-160], rax
    mov rax, [rbp-136]
    sub rax, [rbp-120]
    movsxd rax, eax
    push rax
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    add rax, 65
    movsxd rax, eax
    mov [rbp-168], rax
    mov rax, [rbp-144]
    sub rax, [rbp-128]
    movsxd rax, eax
    push rax
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    add rax, 65
    movsxd rax, eax
    mov [rbp-176], rax
    cmp qword [rbp-168], 1
    jl .L26
    cmp qword [rbp-176], 1
    jl .L26
    mov rax, [rbp-168]
    imul rax, [rbp-176]
    cmp rax, 1000000
    jle .L25
.L26:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
    mov rax, [rbp-168]
    imul rax, [rbp-176]
    movsxd rax, eax
    mov [rbp-184], rax
    mov rax, [rbp-128]
    sub rax, [rbp-160]
    movsxd rax, eax
    imul rax, [rbp-168]
    movsxd rax, eax
    add rax, [rbp-120]
    movsxd rax, eax
    sub rax, [rbp-152]
    movsxd rax, eax
    mov [rbp-192], rax
    mov rax, [rbp-144]
    sub rax, [rbp-160]
    movsxd rax, eax
    imul rax, [rbp-168]
    movsxd rax, eax
    add rax, [rbp-136]
    movsxd rax, eax
    sub rax, [rbp-152]
    movsxd rax, eax
    mov [rbp-200], rax
    push qword [rbp-184]
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-208], rax
    push qword [rbp-208]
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
    push qword [rbp-184]
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-216], rax
    push qword [rbp-216]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-184]
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-224], rax
    push qword [rbp-224]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-184]
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-232], rax
    push qword [rbp-232]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    call f_PriorityQueue__new_0 ; jsig >I
    mov [rbp-240], rax
    push qword [rbp-240]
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
    push qword [rbp-240]
    push qword [rbp-192]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDPathMotion_Node__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_add_1__hO__xGDPathMotion_Node ; jsig II>I
    add rsp, 16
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
.L33:
    push qword [rbp-8]
    push qword [rbp-240]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L35
    jmp .L34
.L35:
    push qword [rbp-240]
    call f_jm_remove_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_id__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iNode ; jsig I>I
    add rsp, 8
    mov [rbp-248], rax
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
    push qword [rbp-232]
    push qword [rbp-248]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L37
    jmp .L33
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
    push qword [rbp-232]
    push qword [rbp-248]
    push 1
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
    mov rax, [rbp-248]
    cmp rax, [rbp-200]
    jne .L41
    jmp .L34
.L41:
    push qword [rbp-248]
    push qword [rbp-168]
    call f_jirem ; jsig II>I
    add rsp, 16
    mov [rbp-256], rax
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
    push qword [rbp-248]
    push qword [rbp-168]
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov [rbp-264], rax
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
    mov rax, -1
    mov [rbp-272], rax
    mov rax, 1
    mov [rbp-280], rax
.L44:
    cmp qword [rbp-280], 0
    jnz .L46
    mov rax, [rbp-272]
    add rax, 1
    movsxd rax, eax
    mov [rbp-272], rax
.L46:
    mov qword [rbp-280], 0
    cmp qword [rbp-272], 1
    jle .L47
    jmp .L45
.L47:
    mov rax, -1
    mov [rbp-288], rax
    mov rax, 1
    mov [rbp-296], rax
.L48:
    cmp qword [rbp-296], 0
    jnz .L50
    mov rax, [rbp-288]
    add rax, 1
    movsxd rax, eax
    mov [rbp-288], rax
.L50:
    mov qword [rbp-296], 0
    cmp qword [rbp-288], 1
    jle .L51
    jmp .L49
.L51:
    cmp qword [rbp-48], 0
    jnz .L54
    mov rax, [rbp-288]
    imul rax, [rbp-272]
    movsxd rax, eax
    test rax, rax
    jne .L53
.L54:
    mov rax, [rbp-256]
    add rax, [rbp-288]
    movsxd rax, eax
    test rax, rax
    jl .L53
    mov rax, [rbp-256]
    add rax, [rbp-288]
    movsxd rax, eax
    cmp rax, [rbp-168]
    jge .L53
    mov rax, [rbp-264]
    add rax, [rbp-272]
    movsxd rax, eax
    test rax, rax
    jl .L53
    mov rax, [rbp-264]
    add rax, [rbp-272]
    movsxd rax, eax
    cmp rax, [rbp-176]
    jl .L52
.L53:
    jmp .L48
.L52:
    mov rax, [rbp-248]
    add rax, [rbp-288]
    movsxd rax, eax
    push rax
    mov rax, [rbp-272]
    imul rax, [rbp-168]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-304], rax
    push qword [rbp-8]
    push qword [rbp-232]
    push qword [rbp-304]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L55
    jmp .L48
    jmp .L56
.L55:
    cmp qword [g_jexc], 0
    je .L57
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L57:
.L56:
    mov rax, [rbp-256]
    add rax, [rbp-288]
    movsxd rax, eax
    add rax, [rbp-152]
    movsxd rax, eax
    imul rax, [rbp-32]
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-64]
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-312], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L58
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L58:
    mov rax, [rbp-264]
    add rax, [rbp-272]
    movsxd rax, eax
    add rax, [rbp-160]
    movsxd rax, eax
    imul rax, [rbp-40]
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-72]
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-40]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-320], rax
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
    push qword [rbp+80]
    push qword [rbp-216]
    push qword [rbp-304]
    push qword [rbp-312]
    push qword [rbp-320]
    push qword [rbp-104]
    push qword [rbp-112]
    call f_jm_cellCost_6__hAIIIII__xdoubleA_int_int_int_int_int__of_org_dallbinary_dgame_dcanvas_dGDPathMotion ; jsig IIIIIII>I
    add rsp, 56
    mov [rbp-328], rax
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
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-328]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    ja .L64
    mov rax, [rbp-288]
    imul rax, [rbp-272]
    movsxd rax, eax
    test rax, rax
    je .L62
    push qword [rbp+80]
    push qword [rbp-216]
    mov rax, [rbp-304]
    sub rax, [rbp-288]
    movsxd rax, eax
    push rax
    mov rax, [rbp-288]
    imul rax, [rbp-32]
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-312]
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-320]
    push qword [rbp-104]
    push qword [rbp-112]
    call f_jm_cellCost_6__hAIIIII__xdoubleA_int_int_int_int_int__of_org_dallbinary_dgame_dcanvas_dGDPathMotion ; jsig IIIIIII>I
    add rsp, 56
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    ja .L65
    push qword [rbp+80]
    push qword [rbp-216]
    mov rax, [rbp-272]
    imul rax, [rbp-168]
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-304]
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-312]
    mov rax, [rbp-272]
    imul rax, [rbp-40]
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-320]
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-104]
    push qword [rbp-112]
    call f_jm_cellCost_6__hAIIIII__xdoubleA_int_int_int_int_int__of_org_dallbinary_dgame_dcanvas_dGDPathMotion ; jsig IIIIIII>I
    add rsp, 56
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L62
.L65:
.L64:
    mov eax, 1
    jmp .L63
.L62:
    xor eax, eax
.L63:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L61
    jmp .L48
    jmp .L66
.L61:
    cmp qword [g_jexc], 0
    je .L67
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L67:
.L66:
    push qword [rbp-208]
    push qword [rbp-248]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-288]
    imul rax, [rbp-32]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-272]
    imul rax, [rbp-40]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-328]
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
    mov [rbp-336], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L68
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L68:
    push qword [rbp-8]
    push qword [rbp-208]
    push qword [rbp-304]
    call f_jr_aget ; jsig II>I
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
    jp .L72
    je .L70
.L72:
    push qword [rbp-208]
    push qword [rbp-304]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-336]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L70
    mov eax, 1
    jmp .L71
.L70:
    xor eax, eax
.L71:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L69
    jmp .L48
    jmp .L73
.L69:
    cmp qword [g_jexc], 0
    je .L74
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L74:
.L73:
    push qword [rbp-208]
    push qword [rbp-304]
    push qword [rbp-336]
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    push qword [rbp-224]
    push qword [rbp-304]
    push qword [rbp-248]
    call f_jr_aset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L76
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L76:
    push qword [rbp-240]
    push qword [rbp-304]
    mov rax, [rbp-336]
    push rax
    mov rax, [rbp-136]
    sub rax, [rbp-256]
    movsxd rax, eax
    sub rax, [rbp-288]
    movsxd rax, eax
    sub rax, [rbp-152]
    movsxd rax, eax
    imul rax, [rbp-32]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-144]
    sub rax, [rbp-264]
    movsxd rax, eax
    sub rax, [rbp-272]
    movsxd rax, eax
    sub rax, [rbp-160]
    movsxd rax, eax
    imul rax, [rbp-40]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDPathMotion_Node__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_add_1__hO__xGDPathMotion_Node ; jsig II>I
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
    jmp .L48
.L49:
    jmp .L44
.L45:
    jmp .L33
.L34:
    cmp qword [g_jexc], 0
    je .L78
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L78:
    push qword [rbp-8]
    push qword [rbp-232]
    push qword [rbp-200]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L79
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L80
.L79:
    cmp qword [g_jexc], 0
    je .L81
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L81:
.L80:
    push qword [rbp-16]
    call f_jgetf_points__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-248], rax
    push qword [rbp-16]
    call f_jgetf_targetX__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-248]
    mov rcx, [rcx*8+8]
    mov [rcx*8+0], rax
    push qword [rbp-16]
    call f_jgetf_targetY__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-248]
    mov rcx, [rcx*8+8]
    mov [rcx*8+8], rax
    mov rax, [rbp-248]
    push rax
    call f_jm_add_1__hA__xintA ; jsig II>I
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
    mov rax, [rbp-200]
    cmp rax, [rbp-192]
    je .L83
    push qword [rbp-224]
    push qword [rbp-200]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-248], rax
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
    mov rax, 1
    mov [rbp-256], rax
.L85:
    cmp qword [rbp-256], 0
    jnz .L87
    lea rax, [rbp-248]
    push rax
    push qword [rbp-224]
    push qword [rbp-248]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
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
.L87:
    mov qword [rbp-256], 0
    mov rax, [rbp-248]
    cmp rax, [rbp-192]
    jne .L89
    jmp .L86
.L89:
    push qword [rbp-16]
    call f_jgetf_points__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-264], rax
    mov rax, [rbp-64]
    push rax
    push qword [rbp-248]
    push qword [rbp-168]
    call f_jirem ; jsig II>I
    add rsp, 16
    add rax, [rbp-152]
    movsxd rax, eax
    imul rax, [rbp-32]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    sub rax, [rbp-88]
    movsxd rax, eax
    mov rcx, [rbp-264]
    mov rcx, [rcx*8+8]
    mov [rcx*8+0], rax
    mov rax, [rbp-72]
    push rax
    push qword [rbp-248]
    push qword [rbp-168]
    call f_jidiv ; jsig II>I
    add rsp, 16
    add rax, [rbp-160]
    movsxd rax, eax
    imul rax, [rbp-40]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-40]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    sub rax, [rbp-96]
    movsxd rax, eax
    mov rcx, [rbp-264]
    mov rcx, [rcx*8+8]
    mov [rcx*8+8], rax
    mov rax, [rbp-264]
    push rax
    call f_jm_add_1__hA__xintA ; jsig II>I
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
    jmp .L85
.L86:
.L83:
    push qword [rbp-16]
    call f_jgetf_points__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    call f_Collections__s_reverse_1__hO ; jsig I>I
    add rsp, 8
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
f_GDPathMotion__m_findRoute_5__pIIIIO__xint_int_int_int_ArrayList: ; jsig IIIIII>I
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
    push qword [rbp-8]
    push qword [rbp+56]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_traversable_2__hII__xint_int ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L4
    push qword [rbp+56]
    push qword [rbp-32]
    push qword [rbp-40]
    call f_jm_traversable_2__hII__xint_int ; jsig III>I
    add rsp, 24
    test rax, rax
    jnz .L2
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
    push qword [rbp+56]
    call f_GDPathMotion__uget_provider ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-16]
    push rax
    push qword [rbp+56]
    call f_GDPathMotion__uget_originX ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+56]
    call f_GDPathMotion__uget_cellWidth ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_floorDiv_2__hII ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+56]
    call f_GDPathMotion__uget_originY ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+56]
    call f_GDPathMotion__uget_cellHeight ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_floorDiv_2__hII ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+56]
    call f_GDPathMotion__uget_originX ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+56]
    call f_GDPathMotion__uget_cellWidth ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_floorDiv_2__hII ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, [rbp-40]
    push rax
    push qword [rbp+56]
    call f_GDPathMotion__uget_originY ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+56]
    call f_GDPathMotion__uget_cellHeight ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_floorDiv_2__hII ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jm_findPath_4__hDDDD__xfloat_float_float_float ; jsig IIIII>I
    add rsp, 40
    mov [rbp-56], rax
    push qword [rbp-56]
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
    push qword [rbp-8]
    push qword [rbp-56]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L9
.L8:
    cmp qword [g_jexc], 0
    je .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
.L9:
    mov rax, 3
    mov [rbp-64], rax
    mov rax, 1
    mov [rbp-72], rax
.L11:
    cmp qword [rbp-72], 0
    jnz .L13
    mov rax, [rbp-64]
    add rax, 3
    movsxd rax, eax
    mov [rbp-64], rax
.L13:
    mov qword [rbp-72], 0
    push qword [rbp-8]
    mov rax, [rbp-64]
    push rax
    push qword [rbp-56]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    sub rax, 3
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L14
    jmp .L12
.L14:
    push qword [rbp-48]
    push 2
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp+56]
    call f_GDPathMotion__uget_originX ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    push qword [rbp-64]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+56]
    call f_GDPathMotion__uget_cellWidth ; jsig I>I
    add rsp, 8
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
    call f_Math__s_roundFloat_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, [rbp-80]
    mov rcx, [rcx*8+8]
    mov [rcx*8+0], rax
    push qword [rbp+56]
    call f_GDPathMotion__uget_originY ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+56]
    call f_GDPathMotion__uget_cellHeight ; jsig I>I
    add rsp, 8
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
    call f_Math__s_roundFloat_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, [rbp-80]
    mov rcx, [rcx*8+8]
    mov [rcx*8+8], rax
    mov rax, [rbp-80]
    push rax
    call f_jm_add_1__hA__xintA ; jsig II>I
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
    jmp .L11
.L12:
    cmp qword [g_jexc], 0
    je .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
    push qword [rbp-48]
    push 2
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    mov rax, [rbp-32]
    mov rcx, [rbp-64]
    mov rcx, [rcx*8+8]
    mov [rcx*8+0], rax
    mov rax, [rbp-40]
    mov rcx, [rbp-64]
    mov rcx, [rcx*8+8]
    mov [rcx*8+8], rax
    mov rax, [rbp-64]
    push rax
    call f_jm_add_1__hA__xintA ; jsig II>I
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
f_GDPathMotion__m_step_13__pOLIIZDDZDDIII__xGDGameLayer_long_int_int_boolean_double_double_boolean_double_double_int_int_int: ; jsig IIIIIIIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 216
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+112]
    mov [rbp-16], rax
    mov rax, [rbp+104]
    mov [rbp-24], rax
    mov rax, [rbp+96]
    mov [rbp-32], rax
    mov rax, [rbp+88]
    mov [rbp-40], rax
    mov rax, [rbp+80]
    mov [rbp-48], rax
    mov rax, [rbp+72]
    mov [rbp-56], rax
    mov rax, [rbp+64]
    mov [rbp-64], rax
    mov rax, [rbp+56]
    mov [rbp-72], rax
    mov rax, [rbp+48]
    mov [rbp-80], rax
    mov rax, [rbp+40]
    mov [rbp-88], rax
    mov rax, [rbp+32]
    mov [rbp-96], rax
    mov rax, [rbp+24]
    mov [rbp-104], rax
    mov rax, [rbp+16]
    mov [rbp-112], rax
    push qword [rbp+120]
    call f_GDPathMotion__uget_routes ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
    push qword [rbp-120]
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
    push qword [rbp+120]
    call f_GDPathMotion__uget_grids ; jsig I>I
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
    jz .L2
    push qword [rbp+120]
    call f_GDPathMotion__uget_grids ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 6
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-128], rax
    push 1
    push qword [rbp-32]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-128]
    mov rcx, [rcx*8+8]
    mov [rcx*8+0], rax
    push 1
    push qword [rbp-40]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-128]
    mov rcx, [rcx*8+8]
    mov [rcx*8+8], rax
    cmp qword [rbp-48], 0
    jz .L3
    mov rax, 1
    jmp .L4
.L3:
    xor eax, eax
.L4:
    mov rcx, [rbp-128]
    mov rcx, [rcx*8+8]
    mov [rcx*8+16], rax
    mov rax, [rbp-96]
    mov rcx, [rbp-128]
    mov rcx, [rcx*8+8]
    mov [rcx*8+24], rax
    mov rax, [rbp-104]
    mov rcx, [rbp-128]
    mov rcx, [rcx*8+8]
    mov [rcx*8+32], rax
    mov rax, [rbp-112]
    mov rcx, [rbp-128]
    mov rcx, [rcx*8+8]
    mov [rcx*8+40], rax
    mov rax, [rbp-128]
    push rax
    call f_jm_put_2__hOA__xGDGameLayer_intA ; jsig III>I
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
    cmp qword [rbp-120], 0
    je .L9
    cmp qword [rbp-24], 0
    jg .L8
.L9:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-128], rax
    push qword [rbp-128]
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
    push qword [rbp-8]
    push qword [rbp-120]
    call f_jgetf_pending__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    push qword [rbp+120]
    push qword [rbp-120]
    push qword [rbp-16]
    push 1
    push qword [rbp-32]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    push 1
    push qword [rbp-40]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-48]
    push qword [rbp-96]
    push qword [rbp-104]
    push qword [rbp-112]
    call f_jm_plan_8__hOOIIZIII__xGDPathMotion_Route_GDGameLayer_int_int_boolean_int_int_int__of_org_dallbinary_dgame_dcanvas_dGDPathMotion ; jsig IIIIIIIII>I
    add rsp, 72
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
    jmp .L13
.L11:
    cmp qword [g_jexc], 0
    je .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L14:
.L13:
    mov rax, [rbp-24]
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
    mov [rbp-136], rax
    push qword [rbp+120]
    call f_GDPathMotion__uget_speedLimits ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-56]
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getOrDefault_2__hOO__xGDGameLayer_DOUBLE ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    mov [rbp-144], rax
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
    push qword [rbp-120]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L16
    push qword [rbp-144]
    push qword [rbp-120]
    call f_jgetf_speed__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-64]
    mov rcx, [rbp-136]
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
    jmp .L17
.L16:
    mov rax, [rbp-144]
.L17:
    push rax
    call f_jsetf_speed__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig II>I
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
    push qword [rbp-120]
    call f_jgetf_speed__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-136]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-152], rax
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
    call f_jr_lmark ; jsig >I
    mov [rbp-160], rax
.L20:
    push qword [rbp-160]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-120]
    call f_jgetf_next__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-120]
    call f_jgetf_points__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L23
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-152]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L23
    mov eax, 1
    jmp .L24
.L23:
    xor eax, eax
.L24:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L22
    jmp .L21
.L22:
    call f_jr_lmark ; jsig >I
    mov [rbp-168], rax
    push qword [rbp-120]
    call f_jgetf_points__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-120]
    call f_jgetf_next__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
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
    jz .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
    push qword [rbp-176]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-120]
    call f_jgetf_x__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-184], rax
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
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-120]
    call f_jgetf_y__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-192], rax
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
    push qword [rbp-184]
    push qword [rbp-192]
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    mov [rbp-200], rax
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
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-200]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L29
    push qword [rbp-120]
    push qword [rbp-192]
    push qword [rbp-184]
    call f_Math__s_atan2_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_toDegrees_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_heading__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig II>I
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
.L29:
    cmp qword [rbp-72], 0
    jz .L31
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-200]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L31
    push qword [rbp-120]
    call f_jgetf_heading__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp-120]
    call f_jgetf_angle__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 360
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_IEEEremainder_2__hDD ; jsig II>I
    add rsp, 16
    mov [rbp-208], rax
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
    mov rax, [rbp-80]
    mov rcx, [rbp-136]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-216], rax
    push qword [rbp-120]
    push qword [rbp-120]
    call f_jgetf_angle__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-216]
    btc rax, 63
    push rax
    push qword [rbp-208]
    push qword [rbp-216]
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_angle__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig II>I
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
    push qword [rbp-128]
    push qword [rbp-120]
    call f_jgetf_angle__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsx rax, ax
    push rax
    push qword [rbp-16]
    call f_jm_setAngle_2__hIO__xshort_GDGameLayer ; jsig III>I
    add rsp, 24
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
.L31:
    mov rax, [rbp-200]
    mov rcx, [rbp-152]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L35
    push qword [rbp-120]
    push qword [rbp-176]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jsetf_x__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig II>I
    add rsp, 16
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
    push qword [rbp-120]
    push qword [rbp-176]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jsetf_y__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig II>I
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
    mov rax, [rbp-152]
    mov rcx, [rbp-200]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-152], rax
    push qword [rbp-120]
    push qword [rbp-120]
    call f_jgetf_next__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jsetf_next__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig II>I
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
    jmp .L39
.L35:
    push qword [rbp-120]
    push qword [rbp-120]
    call f_jgetf_x__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-184]
    mov rcx, [rbp-152]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-200]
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
    call f_jsetf_x__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig II>I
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
    push qword [rbp-120]
    call f_jgetf_y__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-192]
    mov rcx, [rbp-152]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-200]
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
    call f_jsetf_y__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig II>I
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
    jmp .L21
.L39:
    push qword [rbp-168]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L20
.L21:
    push qword [rbp-160]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L42
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L42:
    push qword [rbp-8]
    push qword [rbp-120]
    call f_jgetf_points__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L43
    push qword [rbp-128]
    push qword [rbp-120]
    call f_jgetf_x__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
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
    jz .L44
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L44:
    push qword [rbp-128]
    push qword [rbp-120]
    call f_jgetf_y__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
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
    jz .L45
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L45:
    push qword [rbp-16]
    call f_jm_updatePosition_0 ; jsig I>I
    add rsp, 8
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
    jmp .L47
.L43:
    cmp qword [g_jexc], 0
    je .L48
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L48:
.L47:
    push qword [rbp-8]
    push qword [rbp-120]
    call f_jgetf_next__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-120]
    call f_jgetf_points__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iRoute ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setge al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L49
    push qword [rbp+120]
    call f_GDPathMotion__uget_routes ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_remove_1__hO__xGDGameLayer ; jsig II>I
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
.L49:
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

; jinterface Navigation
; jouter Navigation GDPathMotion
; jabstract Navigation findPath_4
section .data
g_Navigation__sinit: dq 0
section .text
f_Navigation__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_Navigation__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_Navigation__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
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

; jinterface NavigationFactory
; jouter NavigationFactory GDPathMotion
; jabstract NavigationFactory bake_3
section .data
g_NavigationFactory__sinit: dq 0
section .text
f_NavigationFactory__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_NavigationFactory__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_NavigationFactory__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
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

; jclass GDPathMotion_GridNavigation extends Object implements Navigation
; jouter GDPathMotion_GridNavigation GDPathMotion
section .data
g_GDPathMotion_GridNavigation__sinit: dq 0
section .text
f_GDPathMotion_GridNavigation__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDPathMotion_GridNavigation__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDPathMotion_GridNavigation__sinit], 1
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
f_GDPathMotion_GridNavigation__initFields: ; jsig I>I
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
f_GDPathMotion_GridNavigation__init_0: ; jsig I>I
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
    call f_GDPathMotion_GridNavigation__initFields ; jsig I>I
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
f_GDPathMotion_GridNavigation__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDPathMotion_GridNavigation__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDPathMotion_GridNavigation
    push jsize_GDPathMotion_GridNavigation
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDPathMotion_GridNavigation__init_0 ; jsig I>I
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
f_GDPathMotion_GridNavigation__m_findPath_4__pDDDD: ; jsig IIIII>I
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
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp-8]
    push 0
    call f_jr_newArrayP ; jsig I>I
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

; jclass GDPathMotion_GridNavigationFactory extends Object implements NavigationFactory
; jouter GDPathMotion_GridNavigationFactory GDPathMotion
section .data
g_GDPathMotion_GridNavigationFactory__sinit: dq 0
section .text
f_GDPathMotion_GridNavigationFactory__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDPathMotion_GridNavigationFactory__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDPathMotion_GridNavigationFactory__sinit], 1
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
f_GDPathMotion_GridNavigationFactory__initFields: ; jsig I>I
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
f_GDPathMotion_GridNavigationFactory__init_0: ; jsig I>I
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
    call f_GDPathMotion_GridNavigationFactory__initFields ; jsig I>I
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
f_GDPathMotion_GridNavigationFactory__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDPathMotion_GridNavigationFactory__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDPathMotion_GridNavigationFactory
    push jsize_GDPathMotion_GridNavigationFactory
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDPathMotion_GridNavigationFactory__init_0 ; jsig I>I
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
f_GDPathMotion_GridNavigationFactory__m_bake_3__pSII: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp-8]
    call f_GDPathMotion__sget_GRID ; jsig >I
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

; jclass GDPathMotion_Obstacle extends Object
; jfield GDPathMotion_Obstacle objects cost
; jreflect GDPathMotion_Obstacle objects:16:BasicArrayList cost:16:double
; jprim GDPathMotion_Obstacle cost
; jfref GDPathMotion_Obstacle objects:BasicArrayList
; jouter GDPathMotion_Obstacle GDPathMotion
section .data
g_GDPathMotion_Obstacle__sinit: dq 0
section .text
f_GDPathMotion_Obstacle__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDPathMotion_Obstacle__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDPathMotion_Obstacle__sinit], 1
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
f_GDPathMotion_Obstacle__initFields: ; jsig I>I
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
f_GDPathMotion_Obstacle__init_2: ; jsig III>I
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
    call f_GDPathMotion_Obstacle__initFields ; jsig I>I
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
    push qword [rbp-16]
    call f_GDPathMotion_Obstacle__uset_objects ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDPathMotion_Obstacle__uset_cost ; jsig II>I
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
f_GDPathMotion_Obstacle__new_2: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDPathMotion_Obstacle__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDPathMotion_Obstacle
    push jsize_GDPathMotion_Obstacle
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDPathMotion_Obstacle__init_2 ; jsig III>I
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

; jclass GDPathMotion_Node extends Object implements Comparable
; jfield GDPathMotion_Node id score
; jreflect GDPathMotion_Node id:16:int score:16:double
; jprim GDPathMotion_Node id score
; jouter GDPathMotion_Node GDPathMotion
section .data
g_GDPathMotion_Node__sinit: dq 0
section .text
f_GDPathMotion_Node__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDPathMotion_Node__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDPathMotion_Node__sinit], 1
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
f_GDPathMotion_Node__initFields: ; jsig I>I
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
f_GDPathMotion_Node__init_2: ; jsig III>I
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
    call f_GDPathMotion_Node__initFields ; jsig I>I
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
    push qword [rbp-16]
    call f_GDPathMotion_Node__uset_id ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDPathMotion_Node__uset_score ; jsig II>I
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
f_GDPathMotion_Node__new_2: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDPathMotion_Node__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDPathMotion_Node
    push jsize_GDPathMotion_Node
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDPathMotion_Node__init_2 ; jsig III>I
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
f_GDPathMotion_Node__m_compareTo_1__pO__xGDPathMotion_Node: ; jsig II>I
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
    call f_GDPathMotion_Node__uget_score ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_score__of_org_dallbinary_dgame_dcanvas_dGDPathMotion_iNode ; jsig I>I
    add rsp, 8
    push rax
    call f_Double__s_compare_2__hDD ; jsig II>I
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

; jclass GDPathMotion_Route extends Object
; jfield GDPathMotion_Route points x y speed angle heading targetX targetY next pending failedRefresh
; jreflect GDPathMotion_Route points:16:ArrayList x:0:double y:0:double speed:0:double angle:0:double heading:0:double targetX:0:int targetY:0:int next:0:int pending:0:boolean failedRefresh:0:boolean
; jprim GDPathMotion_Route x y speed angle heading targetX targetY next pending failedRefresh
; jfref GDPathMotion_Route points:ArrayList
; jouter GDPathMotion_Route GDPathMotion
section .data
g_GDPathMotion_Route__sinit: dq 0
section .text
f_GDPathMotion_Route__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDPathMotion_Route__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDPathMotion_Route__sinit], 1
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
f_GDPathMotion_Route__initFields: ; jsig I>I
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
    call f_GDPathMotion_Route__uset_points ; jsig II>I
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
    push 1
    call f_GDPathMotion_Route__uset_pending ; jsig II>I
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
f_GDPathMotion_Route__init_3: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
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
    push qword [rbp+40]
    call f_GDPathMotion_Route__initFields ; jsig I>I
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
    push qword [rbp+40]
    push qword [rbp-16]
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDPathMotion_Route__uset_x ; jsig II>I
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
    push qword [rbp+40]
    push qword [rbp-16]
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDPathMotion_Route__uset_y ; jsig II>I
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
    push qword [rbp+40]
    push qword [rbp-16]
    call f_jm_Angle_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDPathMotion_Route__uset_angle ; jsig II>I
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
    push qword [rbp+40]
    push qword [rbp-24]
    call f_GDPathMotion_Route__uset_targetX ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-32]
    call f_GDPathMotion_Route__uset_targetY ; jsig II>I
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
f_GDPathMotion_Route__new_3: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDPathMotion_Route__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDPathMotion_Route
    push jsize_GDPathMotion_Route
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDPathMotion_Route__init_3 ; jsig IIII>I
    add rsp, 32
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

