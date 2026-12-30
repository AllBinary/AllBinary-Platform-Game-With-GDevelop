; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDPlatformMotion extends Object
; jfield GDPlatformMotion bodies bounds surfaces ladders
; jreflect GDPlatformMotion bodies:18:WeakHashMap bounds:18:IdentityHashMap surfaces:18:ArrayList ladders:18:ArrayList
; jfref GDPlatformMotion bodies:WeakHashMap bounds:IdentityHashMap surfaces:ArrayList ladders:ArrayList
section .data
g_GDPlatformMotion__sinit: dq 0
g_GDPlatformMotion__sv_WHOLE_OBJECT: dq 0
section .text
f_GDPlatformMotion__sget_WHOLE_OBJECT: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDPlatformMotion__clinit ; jsig >I
    push qword [g_GDPlatformMotion__sv_WHOLE_OBJECT]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPlatformMotion__sset_WHOLE_OBJECT: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDPlatformMotion__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDPlatformMotion__sv_WHOLE_OBJECT]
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
f_GDPlatformMotion__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDPlatformMotion__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDPlatformMotion__sinit], 1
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
    lea rax, [g_GDPlatformMotion__sv_WHOLE_OBJECT]
    push rax
    push 0
    call f_jr_newArrayP ; jsig I>I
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
f_GDPlatformMotion__initFields: ; jsig I>I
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
    call f_WeakHashMap__new_0 ; jsig >I
    push rax
    call f_GDPlatformMotion__uset_bodies ; jsig II>I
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
    call f_IdentityHashMap__new_0 ; jsig >I
    push rax
    call f_GDPlatformMotion__uset_bounds ; jsig II>I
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
    call f_ArrayList__new_0 ; jsig >I
    push rax
    call f_GDPlatformMotion__uset_surfaces ; jsig II>I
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
    call f_ArrayList__new_0 ; jsig >I
    push rax
    call f_GDPlatformMotion__uset_ladders ; jsig II>I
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
f_GDPlatformMotion__init_0: ; jsig I>I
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
    call f_GDPlatformMotion__initFields ; jsig I>I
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
f_GDPlatformMotion__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDPlatformMotion__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDPlatformMotion
    push jsize_GDPlatformMotion
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDPlatformMotion__init_0 ; jsig I>I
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
f_GDPlatformMotion__m_body_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_GDPlatformMotion__uget_bodies ; jsig I>I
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
    call f_GDPlatformMotion__uget_bodies ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_GDPlatformMotion_Body__new_0 ; jsig >I
    push rax
    call f_jm_put_2__hOO__xGDGameLayer_GDPlatformMotion_Body ; jsig III>I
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
    call f_GDPlatformMotion__uget_bodies ; jsig I>I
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
f_GDPlatformMotion__m_reset_0: ; jsig I>I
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
    call f_GDPlatformMotion__uget_surfaces ; jsig I>I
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
    call f_GDPlatformMotion__uget_ladders ; jsig I>I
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
    call f_GDPlatformMotion__uget_bodies ; jsig I>I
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
    call f_GDPlatformMotion__uget_bounds ; jsig I>I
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
f_GDPlatformMotion__m_beginFrame_0: ; jsig I>I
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
    call f_GDPlatformMotion__uget_surfaces ; jsig I>I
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
    call f_GDPlatformMotion__uget_ladders ; jsig I>I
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
f_GDPlatformMotion__m_addLadders_1__pO__xBasicArrayList: ; jsig II>I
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
    call f_GDPlatformMotion__uget_ladders ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hO__xBasicArrayList ; jsig II>I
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
f_GDPlatformMotion__m_addLadders_2__pOA__xBasicArrayList_intA: ; jsig III>I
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
    push qword [rbp-16]
    call f_jm_addLadders_1__hO__xBasicArrayList ; jsig II>I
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
    push qword [rbp+32]
    call f_GDPlatformMotion__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_put_2__hOA__xBasicArrayList_intA ; jsig III>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPlatformMotion__m_addJumpThroughTiles_2__pOA__xBasicArrayList_intA: ; jsig III>I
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
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_addSurfaces_2__hOA__xBasicArrayList_intA ; jsig III>I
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
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jm_jumpThrough_2__hOZ__xGDGameLayer_boolean ; jsig III>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPlatformMotion__m_onLadder_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_climbing__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
f_GDPlatformMotion__m_nearLadder_1__pO__xGDGameLayer: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 160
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
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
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
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    push qword [rbp+24]
    call f_GDPlatformMotion__uget_ladders ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp-40]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
.L4:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L6
    jmp .L5
.L6:
    push qword [rbp-48]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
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
    mov [rbp-72], rax
    xor eax, eax
    mov [rbp-80], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-88], rax
    mov rax, 1
    mov [rbp-96], rax
.L8:
    push qword [rbp-88]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-96], 0
    jnz .L10
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L10:
    mov qword [rbp-96], 0
    push qword [rbp-8]
    mov rax, [rbp-80]
    push rax
    push qword [rbp-64]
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
    jnz .L11
    jmp .L9
.L11:
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
    push qword [rbp-64]
    push qword [rbp-80]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-112]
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
    push qword [rbp-8]
    push qword [rbp-112]
    call f_jm_isDestroyed_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    jmp .L8
    jmp .L14
.L13:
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
    push qword [rbp+24]
    call f_GDPlatformMotion__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jm_containsKey_1__hO__xBasicArrayList ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    call f_jr_lmark ; jsig >I
    mov [rbp-120], rax
    push qword [rbp+24]
    call f_GDPlatformMotion__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jm_get_1__hO__xBasicArrayList ; jsig II>I
    add rsp, 16
    mov [rbp-128], rax
    push qword [rbp-128]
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
    xor eax, eax
    mov [rbp-136], rax
    mov rax, 1
    mov [rbp-144], rax
.L18:
    cmp qword [rbp-144], 0
    jnz .L20
    mov rax, [rbp-136]
    add rax, 4
    movsxd rax, eax
    mov [rbp-136], rax
.L20:
    mov qword [rbp-144], 0
    push qword [rbp-8]
    mov rax, [rbp-136]
    push rax
    push qword [rbp-128]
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
    jnz .L21
    jmp .L19
.L21:
    push qword [rbp-112]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    push qword [rbp-136]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-152], rax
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
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    mov rax, [rbp-136]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-160], rax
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
    mov rax, [rbp-24]
    cmp rax, [rbp-152]
    jl .L25
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-152]
    push rax
    push qword [rbp-128]
    mov rax, [rbp-136]
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L25
    push qword [rbp-16]
    call f_jm_getY2_0 ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-160]
    jle .L25
    push qword [rbp-16]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-160]
    push rax
    push qword [rbp-128]
    mov rax, [rbp-136]
    add rax, 3
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L25
    mov eax, 1
    jmp .L26
.L25:
    xor eax, eax
.L26:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L24
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L27
.L24:
    cmp qword [g_jexc], 0
    je .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L28:
.L27:
    jmp .L18
.L19:
    cmp qword [g_jexc], 0
    je .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L29:
    jmp .L8
    jmp .L30
.L16:
    cmp qword [g_jexc], 0
    je .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L31:
.L30:
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp-112]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L33
    mov rax, [rbp-24]
    push rax
    push qword [rbp-112]
    call f_jm_getX2_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L33
    push qword [rbp-16]
    call f_jm_getY2_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-112]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jle .L33
    push qword [rbp-16]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-112]
    call f_jm_getY2_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L33
    mov eax, 1
    jmp .L34
.L33:
    xor eax, eax
.L34:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L32
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L35
.L32:
    cmp qword [g_jexc], 0
    je .L36
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L36:
.L35:
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L8
.L9:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L37
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L37:
    jmp .L4
.L5:
    push qword [rbp-32]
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
f_GDPlatformMotion__m_addSurfaces_1__pO__xBasicArrayList: ; jsig II>I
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
    call f_GDPlatformMotion__uget_surfaces ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hO__xBasicArrayList ; jsig II>I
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
f_GDPlatformMotion__m_contains_3__pOII__xGDGameLayer_int_int: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
    push qword [rbp+40]
    call f_GDPlatformMotion__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_keySet_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp-48]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
.L3:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-56]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L5
    jmp .L4
.L5:
    push qword [rbp-56]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
    push qword [rbp-8]
    push qword [rbp-72]
    push qword [rbp-16]
    call f_jm_contains_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    jmp .L3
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
    push qword [rbp+40]
    call f_GDPlatformMotion__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jm_get_1__hO__xBasicArrayList ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
    push qword [rbp-88]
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
    xor eax, eax
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L11:
    cmp qword [rbp-104], 0
    jnz .L13
    mov rax, [rbp-96]
    add rax, 4
    movsxd rax, eax
    mov [rbp-96], rax
.L13:
    mov qword [rbp-104], 0
    push qword [rbp-8]
    mov rax, [rbp-96]
    push rax
    push qword [rbp-88]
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
    jnz .L14
    jmp .L12
.L14:
    push qword [rbp-16]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    push qword [rbp-96]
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
    jz .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
    push qword [rbp-16]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-120], rax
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
    mov rax, [rbp-24]
    cmp rax, [rbp-112]
    jl .L18
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-112]
    push rax
    push qword [rbp-88]
    mov rax, [rbp-96]
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L18
    mov rax, [rbp-32]
    cmp rax, [rbp-120]
    jl .L18
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-120]
    push rax
    push qword [rbp-88]
    mov rax, [rbp-96]
    add rax, 3
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L18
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
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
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
    jmp .L11
.L12:
    cmp qword [g_jexc], 0
    je .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L22:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L3
.L4:
    push qword [rbp-40]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L23:
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp-16]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L24
    mov rax, [rbp-24]
    push rax
    push qword [rbp-16]
    call f_jm_getX2_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L24
    mov rax, [rbp-32]
    push rax
    push qword [rbp-16]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L24
    mov rax, [rbp-32]
    push rax
    push qword [rbp-16]
    call f_jm_getY2_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L24
    mov eax, 1
    jmp .L25
.L24:
    xor eax, eax
.L25:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPlatformMotion__m_addSurfaces_2__pOA__xBasicArrayList_intA: ; jsig III>I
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
    push qword [rbp-16]
    call f_jm_addSurfaces_1__hO__xBasicArrayList ; jsig II>I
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
    push qword [rbp+32]
    call f_GDPlatformMotion__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_put_2__hOA__xBasicArrayList_intA ; jsig III>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPlatformMotion__m_falling_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
f_GDPlatformMotion__m_grounded_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_grounded__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
f_GDPlatformMotion__m_markFootOrigin_1__pO__xGDGameLayer: ; jsig II>I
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
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    push 1
    call f_jsetf_footOrigin__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
f_GDPlatformMotion__m_canJump_1__pO__xGDGameLayer: ; jsig II>I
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
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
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
    push qword [rbp-24]
    call f_jgetf_paused__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L2
    push qword [rbp-24]
    call f_jgetf_canJump__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L4
    push qword [rbp-24]
    call f_jgetf_remainingMillis__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L2
.L4:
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
f_GDPlatformMotion__m_allowJump_1__pO__xGDGameLayer: ; jsig II>I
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
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    push 1
    call f_jsetf_canJump__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
f_GDPlatformMotion__m_jumpSpeed_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_jumpSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
f_GDPlatformMotion__m_configureEvaluator_6__pODDDDD__xBasicArrayList_double_double_double_double_double: ; jsig IIIIIII>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    xor eax, eax
    mov [rbp-72], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L1:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-88], 0
    jnz .L3
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
.L3:
    mov qword [rbp-88], 0
    push qword [rbp-8]
    mov rax, [rbp-72]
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
    jnz .L4
    jmp .L2
.L4:
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    push qword [rbp-16]
    push qword [rbp-72]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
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
    push qword [rbp+64]
    push qword [rbp-104]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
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
    push qword [rbp-8]
    push qword [rbp-112]
    call f_jgetf_evaluator__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    jmp .L1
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
    push qword [rbp-112]
    push 1
    call f_jsetf_evaluator__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-112]
    push qword [rbp-24]
    call f_jsetf_gravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-112]
    push qword [rbp-32]
    call f_jsetf_maxFall__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-112]
    push qword [rbp-40]
    call f_jsetf_maxSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp+64]
    push qword [rbp-104]
    push qword [rbp-48]
    call f_jm_setJumpSustain_2__hOD__xGDGameLayer_double ; jsig III>I
    add rsp, 24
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
    push qword [rbp+64]
    push qword [rbp-104]
    push qword [rbp-56]
    call f_jm_jumpHeight_2__hOD__xGDGameLayer_double ; jsig III>I
    add rsp, 24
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
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L1
.L2:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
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
f_GDPlatformMotion__m_gravity_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
f_GDPlatformMotion__m_maxFall_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_maxFall__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
f_GDPlatformMotion__m_sustain_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_sustainDuration__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
f_GDPlatformMotion__m_gravity_2__pOD__xGDGameLayer_double: ; jsig III>I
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
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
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
    push qword [rbp-32]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-24]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_gravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-32]
    push 1
    call f_jsetf_customGravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
f_GDPlatformMotion__m_maxFall_2__pOD__xGDGameLayer_double: ; jsig III>I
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
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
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
    push qword [rbp-32]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-24]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_maxFall__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-32]
    push 1
    call f_jsetf_customMaxFall__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
f_GDPlatformMotion__m_sustain_2__pOD__xGDGameLayer_double: ; jsig III>I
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
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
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
    push qword [rbp-32]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-24]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_sustainDuration__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-32]
    push 1
    call f_jsetf_customSustain__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
f_GDPlatformMotion__m_jumpHeight_2__pOD__xGDGameLayer_double: ; jsig III>I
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
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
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
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jgetf_sustainDuration__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jgetf_gravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jgetf_maxFall__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPlatformerTrajectory__s_speedForHeight_4__hDDDD__xdouble_double_double_double ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jm_jumpSpeed_2__hOD__xGDGameLayer_double ; jsig III>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPlatformMotion__m_drawJump_2__pOO__xGDGameLayer_GDPrimitiveDrawing: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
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
    mov rax, 30
    mov [rbp-40], rax
    mov rax, 3
    imul rax, [rbp-40]
    movsxd rax, eax
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    push qword [rbp-48]
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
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
    push qword [rbp-48]
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp-16]
    call f_jm_maximumSpeed_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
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
    xor eax, eax
    mov [rbp-88], rax
    mov rax, 1
    mov [rbp-96], rax
.L6:
    cmp qword [rbp-96], 0
    jnz .L8
    mov rax, [rbp-88]
    add rax, 1
    movsxd rax, eax
    mov [rbp-88], rax
.L8:
    mov qword [rbp-96], 0
    mov rax, [rbp-88]
    cmp rax, [rbp-48]
    jl .L9
    jmp .L7
.L9:
    mov rax, [rbp-88]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-40]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-104], rax
    push qword [rbp-56]
    push qword [rbp-88]
    mov rax, [rbp-80]
    mov rcx, [rbp-104]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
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
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp-64]
    push qword [rbp-88]
    push qword [rbp-104]
    push qword [rbp-32]
    call f_jgetf_sustainDuration__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jgetf_jumpSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jgetf_gravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jgetf_maxFall__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPlatformerTrajectory__s_jumpY_5__hDDDDD__xdouble_double_double_double_double ; jsig IIIII>I
    add rsp, 40
    push rax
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
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp-72]
    push qword [rbp-88]
    push qword [rbp-104]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-32]
    call f_jgetf_jumpSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jgetf_gravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jgetf_maxFall__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPlatformerTrajectory__s_jumpY_5__hDDDDD__xdouble_double_double_double_double ; jsig IIIII>I
    add rsp, 40
    push rax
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
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
    jmp .L6
.L7:
    push qword [rbp-24]
    push qword [rbp-56]
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jm_drawBand_3__hAAA__xintA_intA_intA ; jsig IIII>I
    add rsp, 32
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
; jstr 91576c16bb7f2153fe12 5 74 117 109 112 89
; jstr 70abb13b887a6dd3e2ca 12 74 117 109 112 80 101 97 107 84 105 109 101
; jstr 1b094b9a1ff7ef3e4ee5 9 74 117 109 112 80 101 97 107 89
; jstr 4c430298575106dcc53e 12 74 117 109 112 68 111 119 110 84 105 109 101
f_GDPlatformMotion__m_evaluateJump_4__pOSDD__xGDGameLayer_String_double_double: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 64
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
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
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
    push qword [rbp-48]
    call f_jgetf_jumpSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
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
    push qword [rbp-24]
    lea rax, [jlso_91576c16bb7f2153fe12]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-56]
    push qword [rbp-48]
    call f_jgetf_gravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_maxFall__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPlatformerTrajectory__s_jumpY_5__hDDDDD__xdouble_double_double_double_double ; jsig IIIII>I
    add rsp, 40
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L4
.L3:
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
    push qword [rbp-24]
    lea rax, [jlso_70abb13b887a6dd3e2ca]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L9
    push qword [rbp-24]
    lea rax, [jlso_1b094b9a1ff7ef3e4ee5]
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
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp-40]
    push qword [rbp-56]
    push qword [rbp-48]
    call f_jgetf_gravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_maxFall__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPlatformerTrajectory__s_peakTime_4__hDDDD__xdouble_double_double_double ; jsig IIII>I
    add rsp, 32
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
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_70abb13b887a6dd3e2ca]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    mov rax, [rbp-64]
    jmp .L12
.L11:
    push qword [rbp-64]
    push qword [rbp-40]
    push qword [rbp-56]
    push qword [rbp-48]
    call f_jgetf_gravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_maxFall__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPlatformerTrajectory__s_jumpY_5__hDDDDD__xdouble_double_double_double_double ; jsig IIIII>I
    add rsp, 40
.L12:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L13
.L6:
    cmp qword [g_jexc], 0
    je .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L14:
.L13:
    push qword [rbp-8]
    push qword [rbp-32]
    push qword [rbp-24]
    lea rax, [jlso_4c430298575106dcc53e]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-40]
    push qword [rbp-56]
    push qword [rbp-48]
    call f_jgetf_gravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_maxFall__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPlatformerTrajectory__s_crossingTime_6__hDZDDDD__xdouble_boolean_double_double_double_double ; jsig IIIIII>I
    add rsp, 48
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPlatformMotion__m_jumpSpeed_2__pOD__xGDGameLayer_double: ; jsig III>I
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
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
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
    push qword [rbp-32]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-24]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_jumpSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-32]
    push 1
    call f_jsetf_customJumpSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
f_GDPlatformMotion__m_coyoteTime_2__pOD__xGDGameLayer_double: ; jsig III>I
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
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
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
    push qword [rbp-32]
    call f_jgetf_initialStep__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-32]
    push 0
    call f_jsetf_canJump__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
.L5:
.L4:
    push qword [rbp-32]
    push 0
    mov rax, 1000
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_graceMillis__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
f_GDPlatformMotion__m_canCoyoteJump_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_remainingMillis__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    setg al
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
f_GDPlatformMotion__m_jumping_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_jm_onLadder_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L1
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
f_GDPlatformMotion__m_hasBodies_0: ; jsig I>I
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
    call f_GDPlatformMotion__uget_bodies ; jsig I>I
    add rsp, 8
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
f_GDPlatformMotion__m_usesLayerBounds_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_GDPlatformMotion__uget_bodies ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_containsKey_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_maxSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
f_GDPlatformMotion__m_horizontalSpeed_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_vx__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
f_GDPlatformMotion__m_moving_1__pO__xGDGameLayer: ; jsig II>I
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
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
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
    push qword [rbp-24]
    call f_jgetf_vx__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
    jp .L4
    jne .L4
    push qword [rbp-24]
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
    jp .L4
    jne .L4
    push qword [rbp-24]
    call f_jgetf_move__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    je .L2
.L4:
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
f_GDPlatformMotion__m_movingEvenALittle_1__pO__xGDGameLayer: ; jsig II>I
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
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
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
    push qword [rbp-24]
    call f_jgetf_vx__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
    jp .L4
    jne .L4
    push qword [rbp-24]
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
    jp .L5
    je .L2
.L5:
.L4:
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
f_GDPlatformMotion__m_setMaximumSpeed_2__pOD__xGDGameLayer_double: ; jsig III>I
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
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-24]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_speedLimit__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
f_GDPlatformMotion__m_maximumSpeed_1__pO__xGDGameLayer: ; jsig II>I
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
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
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
    push qword [rbp-24]
    call f_jgetf_speedLimit__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
    jb .L2
    push qword [rbp-24]
    call f_jgetf_speedLimit__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    jmp .L3
.L2:
    push qword [rbp-24]
    call f_jgetf_maxSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
f_GDPlatformMotion__m_ignoreControls_2__pOZ__xGDGameLayer_boolean: ; jsig III>I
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
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    call f_jsetf_ignoreControls__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
f_GDPlatformMotion__m_jumpThrough_2__pOZ__xGDGameLayer_boolean: ; jsig III>I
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
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    call f_jsetf_jumpThrough__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
f_GDPlatformMotion__m_active_2__pOZ__xGDGameLayer_boolean: ; jsig III>I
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
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-24]
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jsetf_paused__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
f_GDPlatformMotion__m_configureDive_4__pODDD__xGDGameLayer_double_double_double: ; jsig IIIII>I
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
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp+48]
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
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
    push qword [rbp-48]
    push qword [rbp-24]
    call f_jsetf_diveSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-48]
    push qword [rbp-32]
    call f_jsetf_diveGravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-48]
    push qword [rbp-40]
    call f_jsetf_diveLimit__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
f_GDPlatformMotion__m_configureDash_7__pODDDDDD__xGDGameLayer_double_double_double_double_double_double: ; jsig IIIIIIII>I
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
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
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
    push qword [rbp-72]
    push qword [rbp-24]
    call f_jsetf_dashInitial__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-72]
    push qword [rbp-32]
    call f_jsetf_dashAcceleration__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-72]
    push qword [rbp-40]
    call f_jsetf_dashMax__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-72]
    push qword [rbp-48]
    call f_jsetf_dashGravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-72]
    push qword [rbp-56]
    call f_jsetf_minDuration__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-72]
    push qword [rbp-64]
    call f_jsetf_maxDuration__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
f_GDPlatformMotion__m_dash_1__pO__xGDGameLayer: ; jsig II>I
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
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    push 1
    call f_jsetf_dashHeld__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
f_GDPlatformMotion__m_dive_1__pO__xGDGameLayer: ; jsig II>I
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
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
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
    push qword [rbp-24]
    call f_jgetf_paused__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L3
    push qword [rbp-24]
    call f_jgetf_grounded__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L3
    push qword [rbp-24]
    call f_jgetf_diving__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L3
    push qword [rbp-24]
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
    jp .L5
    je .L3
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
    push qword [rbp-24]
    push 1
    call f_jsetf_requestDive__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
f_GDPlatformMotion__m_setJumpSustain_2__pOD__xGDGameLayer_double: ; jsig III>I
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
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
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
    push qword [rbp-32]
    call f_jgetf_customSustain__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-32]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-24]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_sustainDuration__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
.L5:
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
f_GDPlatformMotion__m_mapControls_6__pOSSSSS__xGDGameLayer_String_String_String_String_String: ; jsig IIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 64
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
    push qword [rbp+64]
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    push 5
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    push 0
    mov rax, [rbp-24]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-64]
    push 1
    mov rax, [rbp-32]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-64]
    push 2
    mov rax, [rbp-40]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-64]
    push 3
    mov rax, [rbp-48]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-64]
    push 4
    mov rax, [rbp-56]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-64]
    push rax
    call f_jsetf_controls__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
; jstr eefc319184bd4fce570e 2 85 112
; jstr 6861eefc7e645ef24ca7 4 76 101 102 116
; jstr c675e6b15e5c5d21a871 4 68 111 119 110
; jstr f8241dd6e8e5f7836553 5 82 105 103 104 116
; jstr b3c97b5ca4b17ad4e21a 4 74 117 109 112
f_GDPlatformMotion__m_remappedControls_3__pOOZ__xGDGameLayer_GDInstructionState_boolean: ; jsig IIII>I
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
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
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
    push qword [rbp-40]
    call f_jgetf_controls__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    cmp qword [rbp-32], 0
    jz .L3
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_defaultControls_2__hOO__xGDGameLayer_GDInstructionState ; jsig III>I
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
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L5
.L2:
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
    push qword [rbp-40]
    call f_jgetf_ignoreControls__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L10
    push qword [rbp-40]
    call f_jgetf_paused__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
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
    push qword [rbp-8]
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jgetf_controls__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_held_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    push qword [rbp+40]
    push qword [rbp-16]
    lea rax, [jlso_eefc319184bd4fce570e]
    shr rax, 3
    push rax
    call f_jm_control_2__hOS__xGDGameLayer_String ; jsig III>I
    add rsp, 24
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
.L13:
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
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jgetf_controls__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_held_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L17
    push qword [rbp+40]
    push qword [rbp-16]
    lea rax, [jlso_6861eefc7e645ef24ca7]
    shr rax, 3
    push rax
    call f_jm_control_2__hOS__xGDGameLayer_String ; jsig III>I
    add rsp, 24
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
.L17:
    cmp qword [g_jexc], 0
    je .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
.L19:
    push qword [rbp-8]
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jgetf_controls__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_held_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L21
    push qword [rbp+40]
    push qword [rbp-16]
    lea rax, [jlso_c675e6b15e5c5d21a871]
    shr rax, 3
    push rax
    call f_jm_control_2__hOS__xGDGameLayer_String ; jsig III>I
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
    jmp .L23
.L21:
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
.L23:
    push qword [rbp-8]
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jgetf_controls__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_held_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L25
    push qword [rbp+40]
    push qword [rbp-16]
    lea rax, [jlso_f8241dd6e8e5f7836553]
    shr rax, 3
    push rax
    call f_jm_control_2__hOS__xGDGameLayer_String ; jsig III>I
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
    jmp .L27
.L25:
    cmp qword [g_jexc], 0
    je .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L28:
.L27:
    push qword [rbp-40]
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jgetf_controls__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push 4
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_held_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_jumpHeld__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jgetf_controls__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push 4
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L30
    push qword [rbp+40]
    push qword [rbp-16]
    lea rax, [jlso_b3c97b5ca4b17ad4e21a]
    shr rax, 3
    push rax
    call f_jm_control_2__hOS__xGDGameLayer_String ; jsig III>I
    add rsp, 24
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
    jmp .L32
.L30:
    cmp qword [g_jexc], 0
    je .L33
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L33:
.L32:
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
; jstr eefc319184bd4fce570e 2 85 112
; jstr c675e6b15e5c5d21a871 4 68 111 119 110
; jstr 6861eefc7e645ef24ca7 4 76 101 102 116
; jstr f8241dd6e8e5f7836553 5 82 105 103 104 116
; jstr 86e6ced8edcc390af9a2 5 83 112 97 99 101
; jstr db7baed84750ccf8df88 6 76 83 104 105 102 116
; jstr b3c97b5ca4b17ad4e21a 4 74 117 109 112
f_GDPlatformMotion__m_defaultControls_2__pOO__xGDGameLayer_GDInstructionState: ; jsig III>I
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
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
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
    push qword [rbp-32]
    call f_jgetf_ignoreControls__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L5
    push qword [rbp-32]
    call f_jgetf_paused__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDPlatformMotion__uget_ladders ; jsig I>I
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
    jz .L8
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_eefc319184bd4fce570e]
    shr rax, 3
    push rax
    call f_jm_held_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    push qword [rbp+32]
    push qword [rbp-16]
    lea rax, [jlso_eefc319184bd4fce570e]
    shr rax, 3
    push rax
    call f_jm_control_2__hOS__xGDGameLayer_String ; jsig III>I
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
    jmp .L11
.L9:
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
    push qword [rbp-24]
    lea rax, [jlso_c675e6b15e5c5d21a871]
    shr rax, 3
    push rax
    call f_jm_held_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    push qword [rbp+32]
    push qword [rbp-16]
    lea rax, [jlso_c675e6b15e5c5d21a871]
    shr rax, 3
    push rax
    call f_jm_control_2__hOS__xGDGameLayer_String ; jsig III>I
    add rsp, 24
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
.L13:
    cmp qword [g_jexc], 0
    je .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
.L15:
    jmp .L17
.L8:
    cmp qword [g_jexc], 0
    je .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
.L17:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_6861eefc7e645ef24ca7]
    shr rax, 3
    push rax
    call f_jm_held_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L19
    push qword [rbp+32]
    push qword [rbp-16]
    lea rax, [jlso_6861eefc7e645ef24ca7]
    shr rax, 3
    push rax
    call f_jm_control_2__hOS__xGDGameLayer_String ; jsig III>I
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
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_f8241dd6e8e5f7836553]
    shr rax, 3
    push rax
    call f_jm_held_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L23
    push qword [rbp+32]
    push qword [rbp-16]
    lea rax, [jlso_f8241dd6e8e5f7836553]
    shr rax, 3
    push rax
    call f_jm_control_2__hOS__xGDGameLayer_String ; jsig III>I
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
    jmp .L25
.L23:
    cmp qword [g_jexc], 0
    je .L26
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L26:
.L25:
    push qword [rbp-32]
    push qword [rbp-24]
    lea rax, [jlso_86e6ced8edcc390af9a2]
    shr rax, 3
    push rax
    call f_jm_held_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L29
    push qword [rbp-24]
    lea rax, [jlso_eefc319184bd4fce570e]
    shr rax, 3
    push rax
    call f_jm_held_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L29
    push qword [rbp-24]
    lea rax, [jlso_db7baed84750ccf8df88]
    shr rax, 3
    push rax
    call f_jm_held_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L27
.L29:
    mov eax, 1
    jmp .L28
.L27:
    xor eax, eax
.L28:
    push rax
    call f_jsetf_jumpHeld__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_86e6ced8edcc390af9a2]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L34
    push qword [rbp-24]
    lea rax, [jlso_eefc319184bd4fce570e]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L34
    push qword [rbp-24]
    lea rax, [jlso_db7baed84750ccf8df88]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L32
.L34:
    mov eax, 1
    jmp .L33
.L32:
    xor eax, eax
.L33:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L31
    push qword [rbp+32]
    push qword [rbp-16]
    lea rax, [jlso_b3c97b5ca4b17ad4e21a]
    shr rax, 3
    push rax
    call f_jm_control_2__hOS__xGDGameLayer_String ; jsig III>I
    add rsp, 24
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
.L31:
    cmp qword [g_jexc], 0
    je .L37
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L37:
.L36:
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
; jstr f8241dd6e8e5f7836553 5 82 105 103 104 116
; jstr 6861eefc7e645ef24ca7 4 76 101 102 116
; jstr eefc319184bd4fce570e 2 85 112
; jstr c675e6b15e5c5d21a871 4 68 111 119 110
; jstr b3c97b5ca4b17ad4e21a 4 74 117 109 112
f_GDPlatformMotion__m_touchControls_5__pOOSOO__xGDGameLayer_GDInstructionState_String_BasicArrayList_BasicArrayList: ; jsig IIIIII>I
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
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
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
    call f_jgetf_paused__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L5
    push qword [rbp-24]
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jm_enabled_2__hOS__xGDGameLayer_String ; jsig III>I
    add rsp, 24
    test rax, rax
    jnz .L3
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
    push qword [rbp-56]
    push 0
    call f_jsetf_touchJumpHeld__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    xor eax, eax
    mov [rbp-72], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L9:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-88], 0
    jnz .L11
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
.L11:
    mov qword [rbp-88], 0
    push qword [rbp-8]
    mov rax, [rbp-72]
    push rax
    push qword [rbp-40]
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
    jnz .L12
    jmp .L10
.L12:
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    push qword [rbp-40]
    push qword [rbp-72]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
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
    push qword [rbp-8]
    push qword [rbp-24]
    push qword [rbp-104]
    push 0
    call f_jm_joystick_2__hOZ__xGDGameLayer_boolean ; jsig III>I
    add rsp, 24
    push rax
    mov rax, 4596373779694328218 ; 0.2
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L15
    mov eax, 1
    jmp .L16
.L15:
    xor eax, eax
.L16:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L14
    jmp .L9
    jmp .L17
.L14:
    cmp qword [g_jexc], 0
    je .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
.L17:
    push qword [rbp-24]
    push qword [rbp-104]
    push 1
    call f_jm_joystick_2__hOZ__xGDGameLayer_boolean ; jsig III>I
    add rsp, 24
    mov [rbp-112], rax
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
    push qword [rbp-112]
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov [rbp-120], rax
    mov rax, 4634450307168862208 ; 67.5
    mov rcx, rax
    mov rax, [rbp-120]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L20
    push qword [rbp+56]
    push qword [rbp-16]
    lea rax, [jlso_f8241dd6e8e5f7836553]
    shr rax, 3
    push rax
    call f_jm_control_2__hOS__xGDGameLayer_String ; jsig III>I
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
.L20:
    mov rax, 4637616900656857088 ; 112.5
    mov rcx, rax
    mov rax, [rbp-120]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L22
    push qword [rbp+56]
    push qword [rbp-16]
    lea rax, [jlso_6861eefc7e645ef24ca7]
    shr rax, 3
    push rax
    call f_jm_control_2__hOS__xGDGameLayer_String ; jsig III>I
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
.L22:
    push qword [rbp-8]
    push qword [rbp+56]
    call f_GDPlatformMotion__uget_ladders ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L25
    mov rax, 4627026404658118656 ; 22.5
    mov rcx, rax
    mov rax, [rbp-120]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L25
    mov rax, 4639745555168231424 ; 157.5
    mov rcx, rax
    mov rax, [rbp-120]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L25
    mov eax, 1
    jmp .L26
.L25:
    xor eax, eax
.L26:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L24
    push qword [rbp+56]
    push qword [rbp-16]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-112]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L27
    lea rax, [jlso_eefc319184bd4fce570e]
    shr rax, 3
    jmp .L28
.L27:
    lea rax, [jlso_c675e6b15e5c5d21a871]
    shr rax, 3
.L28:
    push rax
    call f_jm_control_2__hOS__xGDGameLayer_String ; jsig III>I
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
    jmp .L30
.L24:
    cmp qword [g_jexc], 0
    je .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L31:
.L30:
    jmp .L10
    jmp .L9
.L10:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L32
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L32:
    push qword [rbp-24]
    push qword [rbp-48]
    call f_jm_pressingAny_1__hO__xBasicArrayList ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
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
    cmp qword [rbp-64], 0
    jz .L35
    push qword [rbp-56]
    call f_jgetf_touchJumpHeld__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L35
    mov eax, 1
    jmp .L36
.L35:
    xor eax, eax
.L36:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
    push qword [rbp+56]
    push qword [rbp-16]
    lea rax, [jlso_b3c97b5ca4b17ad4e21a]
    shr rax, 3
    push rax
    call f_jm_control_2__hOS__xGDGameLayer_String ; jsig III>I
    add rsp, 24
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
    jmp .L38
.L34:
    cmp qword [g_jexc], 0
    je .L39
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L39:
.L38:
    push qword [rbp-56]
    push qword [rbp-64]
    call f_jsetf_touchJumpHeld__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-56]
    push qword [rbp-56]
    call f_jgetf_jumpHeld__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    or rax, [rbp-64]
    push rax
    call f_jsetf_jumpHeld__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
; jstr b3c97b5ca4b17ad4e21a 4 74 117 109 112
; jstr ac07289e5f81ea8bf460 6 76 97 100 100 101 114
; jstr eefc319184bd4fce570e 2 85 112
; jstr c675e6b15e5c5d21a871 4 68 111 119 110
; jstr f8241dd6e8e5f7836553 5 82 105 103 104 116
; jstr 6861eefc7e645ef24ca7 4 76 101 102 116
f_GDPlatformMotion__m_control_2__pOS__xGDGameLayer_String: ; jsig III>I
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
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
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
    lea rax, [jlso_b3c97b5ca4b17ad4e21a]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_equalsIgnoreCase_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-32]
    push 1
    call f_jsetf_jump__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-32]
    push 1
    call f_jsetf_jumpHeld__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    jmp .L5
.L2:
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
    lea rax, [jlso_ac07289e5f81ea8bf460]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_equalsIgnoreCase_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    push qword [rbp-32]
    push 1
    call f_jsetf_grabLadder__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
.L10:
.L9:
    push qword [rbp-8]
    lea rax, [jlso_eefc319184bd4fce570e]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_equalsIgnoreCase_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    push qword [rbp-32]
    push -1
    call f_jsetf_climb__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-8]
    lea rax, [jlso_c675e6b15e5c5d21a871]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_equalsIgnoreCase_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L15
    push qword [rbp-32]
    push 1
    call f_jsetf_climb__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
.L15:
    cmp qword [g_jexc], 0
    je .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
.L17:
    push qword [rbp-8]
    lea rax, [jlso_f8241dd6e8e5f7836553]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_equalsIgnoreCase_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L19
    push qword [rbp-32]
    push qword [rbp-32]
    call f_jgetf_move__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jsetf_move__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-8]
    lea rax, [jlso_6861eefc7e645ef24ca7]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_equalsIgnoreCase_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L23
    push qword [rbp-32]
    push qword [rbp-32]
    call f_jgetf_move__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jsetf_move__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    jmp .L25
.L23:
    cmp qword [g_jexc], 0
    je .L26
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L26:
.L25:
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
f_GDPlatformMotion__m_step_8__pOLDDDDDD__xGDGameLayer_long_double_double_double_double_double_double: ; jsig IIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 368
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
    cmp qword [rbp-24], 0
    jle .L4
    push qword [rbp-16]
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
    push qword [rbp+80]
    push qword [rbp-16]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp-80]
    call f_jgetf_customJumpSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp-80]
    push qword [rbp-48]
    call f_jsetf_jumpSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
.L11:
.L10:
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_customGravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp-80]
    push qword [rbp-32]
    call f_jsetf_gravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_customMaxFall__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp-80]
    push qword [rbp-40]
    call f_jsetf_maxFall__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-80]
    call f_jgetf_paused__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L21
.L20:
    cmp qword [g_jexc], 0
    je .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L22:
.L21:
    push qword [rbp-80]
    push qword [rbp-56]
    call f_jsetf_maxSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp+80]
    push qword [rbp-16]
    call f_jm_maximumSpeed_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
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
    push qword [rbp-24]
    push 100
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4652007308841189376 ; 1000.0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-96], rax
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_remainingMillis__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L25
    push qword [rbp-80]
    push 0
    push qword [rbp-80]
    call f_jgetf_remainingMillis__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    sub rax, [rbp-24]
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_remainingMillis__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    jmp .L27
.L25:
    cmp qword [g_jexc], 0
    je .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L28:
.L27:
    push qword [rbp+80]
    call f_GDPlatformMotion__uget_ladders ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L29
    push qword [rbp-80]
    call f_jgetf_climbing__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L31
    push qword [rbp-80]
    call f_jgetf_grabLadder__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L31
    push qword [rbp-80]
    call f_jgetf_climb__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    je .L29
.L31:
    push qword [rbp+80]
    push qword [rbp-16]
    call f_jm_nearLadder_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L29
    mov eax, 1
    jmp .L30
.L29:
    xor eax, eax
.L30:
    mov [rbp-104], rax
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
    push qword [rbp-80]
    cmp qword [rbp-104], 0
    jz .L33
    push qword [rbp-80]
    call f_jgetf_jump__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L35
    push qword [rbp-80]
    call f_jgetf_climb__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    je .L33
.L35:
    mov eax, 1
    jmp .L34
.L33:
    xor eax, eax
.L34:
    push rax
    call f_jsetf_climbing__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-80]
    push 0
    call f_jsetf_grabLadder__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_climbing__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L38
    push qword [rbp-80]
    push 0
    call f_jsetf_jump__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-80]
    push 1
    call f_jsetf_canJump__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-80]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jsetf_sustainLeft__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    jmp .L42
.L38:
    cmp qword [g_jexc], 0
    je .L43
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L43:
.L42:
    push qword [rbp-80]
    call f_jgetf_canJump__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L46
    push qword [rbp-80]
    call f_jgetf_remainingMillis__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L44
.L46:
    push qword [rbp-80]
    call f_jgetf_jump__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L44
    mov eax, 1
    jmp .L45
.L44:
    xor eax, eax
.L45:
    mov [rbp-112], rax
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
    cmp qword [rbp-112], 0
    jz .L48
    push qword [rbp-80]
    push 0
    call f_jsetf_remainingMillis__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L49
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L49:
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_jumpSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    btc rax, 63
    push rax
    call f_jsetf_vy__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_evaluator__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L51
    push qword [rbp-80]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jsetf_flightTime__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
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
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_jumpSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_flightSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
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
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_sustainDuration__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_flightSustain__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L54
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L54:
    jmp .L55
.L51:
    cmp qword [g_jexc], 0
    je .L56
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L56:
.L55:
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_sustainDuration__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_sustainLeft__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-80]
    push 0
    call f_jsetf_canJump__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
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
.L48:
    push qword [rbp-80]
    push 0
    call f_jsetf_jump__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_dashing__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L61
    push qword [rbp-80]
    call f_jgetf_move__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    je .L61
    mov eax, 1
    jmp .L62
.L61:
    xor eax, eax
.L62:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L60
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_move__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jge .L63
    mov rax, -1
    jmp .L64
.L63:
    mov rax, 1
.L64:
    push rax
    call f_jsetf_facing__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
.L60:
    cmp qword [g_jexc], 0
    je .L67
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L67:
.L66:
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_dashHeld__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L69
    push qword [rbp-80]
    call f_jgetf_dashReady__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L69
    push qword [rbp-80]
    call f_jgetf_maxDuration__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
    jbe .L69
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
    push qword [rbp-80]
    push 0
    call f_jsetf_dashReady__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-80]
    push 1
    call f_jsetf_dashing__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-80]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jsetf_dashTime__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_facing__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-80]
    call f_jgetf_dashInitial__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_vx__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-80]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jsetf_vy__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-80]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jsetf_remainderY__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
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
    jmp .L77
.L68:
    cmp qword [g_jexc], 0
    je .L78
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L78:
.L77:
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_dashing__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L80
    push qword [rbp-80]
    call f_jgetf_requestDive__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L82
    push qword [rbp-80]
    call f_jgetf_dashTime__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_maxDuration__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jae .L82
    push qword [rbp-80]
    call f_jgetf_dashHeld__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L80
    push qword [rbp-80]
    call f_jgetf_dashTime__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_minDuration__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L80
.L82:
    mov eax, 1
    jmp .L81
.L80:
    xor eax, eax
.L81:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L79
    push qword [rbp-80]
    push 0
    call f_jsetf_dashing__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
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
    jmp .L84
.L79:
    cmp qword [g_jexc], 0
    je .L85
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L85:
.L84:
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_dashHeld__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L87
    push qword [rbp-80]
    call f_jgetf_grounded__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L87
    push qword [rbp-80]
    call f_jgetf_dashing__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L87
    mov eax, 1
    jmp .L88
.L87:
    xor eax, eax
.L88:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L86
    push qword [rbp-80]
    push 1
    call f_jsetf_dashReady__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    jmp .L90
.L86:
    cmp qword [g_jexc], 0
    je .L91
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L91:
.L90:
    push qword [rbp-80]
    push 0
    call f_jsetf_dashHeld__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_dashing__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L93
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_dashTime__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-96]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_dashTime__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_facing__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-80]
    call f_jgetf_dashMax__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_vx__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_dashAcceleration__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-96]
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
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_vx__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L95
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L95:
    jmp .L96
.L93:
    cmp qword [g_jexc], 0
    je .L97
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L98
.L97:
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_move__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L99
    push qword [rbp-80]
    mov rax, [rbp-88]
    btc rax, 63
    push rax
    push qword [rbp-88]
    push qword [rbp-80]
    call f_jgetf_vx__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_move__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_Math__s_signum_1__hD ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-96]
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
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_vx__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    jmp .L101
.L99:
    cmp qword [g_jexc], 0
    je .L102
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L103
.L102:
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_vx__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_signum_1__hD ; jsig I>I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-80]
    call f_jgetf_vx__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-72]
    mov rcx, [rbp-96]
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
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_vx__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
.L103:
.L101:
.L98:
.L96:
    push qword [rbp-80]
    push 0
    call f_jsetf_move__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L105
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L105:
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_requestDive__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L107
    push qword [rbp-80]
    call f_jgetf_diveLimit__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
    jbe .L107
    mov eax, 1
    jmp .L108
.L107:
    xor eax, eax
.L108:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L106
    push qword [rbp-80]
    push 1
    call f_jsetf_diving__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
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
    push qword [rbp-80]
    push 0
    call f_jsetf_remainingMillis__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-80]
    push 0
    call f_jsetf_canJump__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_diveSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_vy__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    push qword [rbp-80]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jsetf_remainderY__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    jmp .L114
.L106:
    cmp qword [g_jexc], 0
    je .L115
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L115:
.L114:
    push qword [rbp-80]
    push 0
    call f_jsetf_requestDive__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L116
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L116:
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_jumpHeld__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L118
    push qword [rbp-80]
    call f_jgetf_evaluator__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L118
    mov eax, 1
    jmp .L119
.L118:
    xor eax, eax
.L119:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L117
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_flightTime__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_flightSustain__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_flightSustain__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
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
    jmp .L121
.L117:
    cmp qword [g_jexc], 0
    je .L122
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L122:
.L121:
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_jumpHeld__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L126
    push qword [rbp-80]
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
    jae .L126
    push qword [rbp-80]
    call f_jgetf_dashing__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L126
    push qword [rbp-80]
    call f_jgetf_diving__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L124
.L126:
    mov eax, 1
    jmp .L125
.L124:
    xor eax, eax
.L125:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L123
    push qword [rbp-80]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jsetf_sustainLeft__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L127
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L127:
    jmp .L128
.L123:
    cmp qword [g_jexc], 0
    je .L129
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L129:
.L128:
    push qword [rbp-80]
    push 0
    call f_jsetf_jumpHeld__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L130
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L130:
    push qword [rbp-96]
    push qword [rbp-80]
    call f_jgetf_sustainLeft__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L131
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L131:
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_sustainLeft__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-120]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_sustainLeft__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L132
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L132:
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_remainderX__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_vx__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-96]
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
    call f_jsetf_remainderX__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L133
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L133:
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_evaluator__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L135
    push qword [rbp-80]
    call f_jgetf_flightSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
    jbe .L135
    push qword [rbp-80]
    call f_jgetf_diving__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L135
    push qword [rbp-80]
    call f_jgetf_dashing__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L135
    push qword [rbp-80]
    call f_jgetf_climbing__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L135
    mov eax, 1
    jmp .L136
.L135:
    xor eax, eax
.L136:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L134
    push qword [rbp-80]
    call f_jgetf_flightTime__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_flightSustain__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_flightSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_gravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_maxFall__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPlatformerTrajectory__s_jumpY_5__hDDDDD__xdouble_double_double_double_double ; jsig IIIII>I
    add rsp, 40
    mov [rbp-128], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L137
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L137:
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_flightTime__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-96]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_flightTime__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L138
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L138:
    push qword [rbp-80]
    call f_jgetf_flightTime__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_flightSustain__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_flightSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_gravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_maxFall__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPlatformerTrajectory__s_jumpY_5__hDDDDD__xdouble_double_double_double_double ; jsig IIIII>I
    add rsp, 40
    mov [rbp-136], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L139
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L139:
    push qword [rbp-80]
    mov rax, [rbp-136]
    mov rcx, [rbp-128]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-96]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_vy__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L140
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L140:
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_remainderY__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-136]
    mov rcx, [rbp-128]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_remainderY__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L141
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L141:
    jmp .L142
.L134:
    cmp qword [g_jexc], 0
    je .L143
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L144
.L143:
    push qword [rbp-80]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jsetf_flightSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L145
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L145:
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_diving__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L146
    push qword [rbp-80]
    call f_jgetf_diveLimit__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_diveGravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-96]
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
    jmp .L147
.L146:
    push qword [rbp-80]
    call f_jgetf_maxFall__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_dashing__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L148
    push qword [rbp-80]
    call f_jgetf_dashGravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    jmp .L149
.L148:
    push qword [rbp-80]
    call f_jgetf_gravity__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
.L149:
    push rax
    mov rax, [rbp-96]
    mov rcx, [rbp-120]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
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
    call f_jr_dmin ; jsig II>I
    add rsp, 16
.L147:
    push rax
    call f_jsetf_vy__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L150
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L150:
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_climbing__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L151
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_climb__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_vy__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L152
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L152:
    jmp .L153
.L151:
    cmp qword [g_jexc], 0
    je .L154
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L154:
.L153:
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_remainderY__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-96]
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
    call f_jsetf_remainderY__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L155
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L155:
.L144:
.L142:
    push qword [rbp-80]
    push 0
    call f_jsetf_climb__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L156
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L156:
    push qword [rbp-80]
    call f_jgetf_remainderX__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-128], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L157
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L157:
    push qword [rbp-80]
    call f_jgetf_remainderY__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-136], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L158
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L158:
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_remainderX__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-128]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_remainderX__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L159
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L159:
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_remainderY__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-136]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_remainderY__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L160
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L160:
    push qword [rbp-16]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    add rax, [rbp-128]
    movsxd rax, eax
    mov [rbp-144], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L161
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L161:
    push qword [rbp-16]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    add rax, [rbp-136]
    movsxd rax, eax
    mov [rbp-152], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L162
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L162:
    push qword [rbp-16]
    call f_jm_getY2_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    mov [rbp-160], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L163
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L163:
    push qword [rbp-80]
    call f_jgetf_grounded__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L164
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L164:
    push qword [rbp-80]
    push 0
    call f_jsetf_grounded__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L165
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L165:
    call f_jr_lmark ; jsig >I
    mov [rbp-176], rax
    push qword [rbp+80]
    call f_GDPlatformMotion__uget_surfaces ; jsig I>I
    add rsp, 8
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L166
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L166:
    push qword [rbp-184]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-192], rax
    push qword [rbp-192]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L167
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L167:
    call f_jr_lmark ; jsig >I
    mov [rbp-200], rax
.L168:
    push qword [rbp-200]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-192]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L170
    jmp .L169
.L170:
    push qword [rbp-192]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-208], rax
    push qword [rbp-208]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L171
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L171:
    call f_jr_lmark ; jsig >I
    mov [rbp-216], rax
    push qword [rbp+80]
    call f_GDPlatformMotion__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-208]
    call f_GDPlatformMotion__sget_WHOLE_OBJECT ; jsig >I
    push rax
    call f_jm_getOrDefault_2__hOA ; jsig III>I
    add rsp, 24
    mov [rbp-224], rax
    push qword [rbp-224]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L172
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L172:
    call f_jr_lmark ; jsig >I
    mov [rbp-232], rax
    xor eax, eax
    mov [rbp-240], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-248], rax
    mov rax, 1
    mov [rbp-256], rax
.L173:
    push qword [rbp-248]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-256], 0
    jnz .L175
    mov rax, [rbp-240]
    add rax, 1
    movsxd rax, eax
    mov [rbp-240], rax
.L175:
    mov qword [rbp-256], 0
    push qword [rbp-8]
    mov rax, [rbp-240]
    push rax
    push qword [rbp-208]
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
    jnz .L176
    jmp .L174
.L176:
    call f_jr_lmark ; jsig >I
    mov [rbp-264], rax
    push qword [rbp-208]
    push qword [rbp-240]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-272], rax
    push qword [rbp-272]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L177
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L177:
    push qword [rbp-8]
    mov rax, [rbp-272]
    cmp rax, [rbp-16]
    je .L181
    push qword [rbp-272]
    call f_jm_isDestroyed_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L179
.L181:
    mov eax, 1
    jmp .L180
.L179:
    xor eax, eax
.L180:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L178
    jmp .L173
    jmp .L182
.L178:
    cmp qword [g_jexc], 0
    je .L183
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L183:
.L182:
    push qword [rbp-272]
    call f_jgetf_field__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_GDMarchingField__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    mov [rbp-280], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L184
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L184:
    push qword [rbp-272]
    call f_jgetf_grid__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_GDMutableGrid__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    mov [rbp-288], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L185
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L185:
    cmp qword [rbp-280], 0
    jz .L186
    push qword [rbp-272]
    call f_jgetf_field__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_hitboxes_0 ; jsig I>I
    add rsp, 8
    jmp .L187
.L186:
    cmp qword [rbp-288], 0
    jz .L188
    push qword [rbp-272]
    call f_jgetf_grid__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_bounds__of_org_dallbinary_dgame_dlayer_dGDMutableGrid ; jsig I>I
    add rsp, 8
    jmp .L189
.L188:
    mov rax, [rbp-224]
.L189:
.L187:
    mov [rbp-296], rax
    push qword [rbp-296]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L190
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L190:
    push qword [rbp-296]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    mov [rbp-304], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L191
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L191:
    cmp qword [rbp-280], 0
    jnz .L193
    cmp qword [rbp-288], 0
    jz .L192
.L193:
    cmp qword [rbp-304], 0
    jz .L192
    jmp .L173
.L192:
    xor eax, eax
    mov [rbp-312], rax
    mov rax, 1
    mov [rbp-320], rax
.L194:
    cmp qword [rbp-320], 0
    jnz .L196
    mov rax, [rbp-312]
    add rax, 4
    movsxd rax, eax
    mov [rbp-312], rax
.L196:
    mov qword [rbp-320], 0
    push qword [rbp-8]
    mov rax, [rbp-312]
    push rax
    push 4
    push qword [rbp-296]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L197
    jmp .L195
.L197:
    cmp qword [rbp-280], 0
    jz .L198
    xor eax, eax
    jmp .L199
.L198:
    push qword [rbp-272]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
.L199:
    push rax
    cmp qword [rbp-304], 0
    jz .L200
    xor eax, eax
    jmp .L201
.L200:
    push qword [rbp-296]
    push qword [rbp-312]
    call f_jr_aget ; jsig II>I
    add rsp, 16
.L201:
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-328], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L202
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L202:
    cmp qword [rbp-304], 0
    jz .L203
    push qword [rbp-272]
    call f_jm_getX2_0 ; jsig I>I
    add rsp, 8
    jmp .L204
.L203:
    mov rax, [rbp-328]
    push rax
    push qword [rbp-296]
    mov rax, [rbp-312]
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
.L204:
    mov [rbp-336], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L205
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L205:
    push qword [rbp-8]
    mov rax, [rbp-144]
    cmp rax, [rbp-336]
    jge .L209
    push qword [rbp-16]
    call f_jm_getX2_0 ; jsig I>I
    add rsp, 8
    add rax, [rbp-128]
    movsxd rax, eax
    cmp rax, [rbp-328]
    jg .L207
.L209:
    mov eax, 1
    jmp .L208
.L207:
    xor eax, eax
.L208:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L206
    jmp .L194
    jmp .L210
.L206:
    cmp qword [g_jexc], 0
    je .L211
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L211:
.L210:
    cmp qword [rbp-280], 0
    jz .L212
    xor eax, eax
    jmp .L213
.L212:
    push qword [rbp-272]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
.L213:
    push rax
    cmp qword [rbp-304], 0
    jz .L214
    xor eax, eax
    jmp .L215
.L214:
    push qword [rbp-296]
    mov rax, [rbp-312]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
.L215:
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-344], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L216
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L216:
    cmp qword [rbp-304], 0
    jz .L217
    push qword [rbp-272]
    call f_jm_getY2_0 ; jsig I>I
    add rsp, 8
    jmp .L218
.L217:
    mov rax, [rbp-344]
    push rax
    push qword [rbp-296]
    mov rax, [rbp-312]
    add rax, 3
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
.L218:
    mov [rbp-352], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L219
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L219:
    push qword [rbp-80]
    call f_jgetf_initialStep__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L220
    push qword [rbp-80]
    call f_jgetf_footOrigin__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L220
    push qword [rbp-16]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-344]
    jne .L220
    mov eax, 1
    jmp .L221
.L220:
    xor eax, eax
.L221:
    mov [rbp-360], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L222
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L222:
    push qword [rbp-80]
    call f_jgetf_initialStep__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L225
    cmp qword [rbp-288], 0
    jz .L223
.L225:
    push qword [rbp+80]
    push qword [rbp-272]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_jumpThrough__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L223
    cmp qword [rbp-360], 0
    jnz .L226
    push qword [rbp-16]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    cmp rax, [rbp-344]
    jg .L223
.L226:
    push qword [rbp-16]
    call f_jm_getY2_0 ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-344]
    jle .L223
    mov eax, 1
    jmp .L224
.L223:
    xor eax, eax
.L224:
    mov [rbp-368], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L227
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L227:
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
    jb .L229
    push qword [rbp-16]
    call f_jm_getY2_0 ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-344]
    jle .L231
    cmp qword [rbp-368], 0
    jz .L229
.L231:
    mov rax, [rbp-152]
    add rax, [rbp-160]
    movsxd rax, eax
    cmp rax, [rbp-344]
    jl .L229
    mov eax, 1
    jmp .L230
.L229:
    xor eax, eax
.L230:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L228
    mov rax, [rbp-344]
    sub rax, [rbp-160]
    movsxd rax, eax
    mov [rbp-152], rax
    push qword [rbp-80]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jsetf_flightSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L232
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L232:
    push qword [rbp-80]
    push 1
    call f_jsetf_grounded__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L233
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L233:
    push qword [rbp-80]
    push 0
    call f_jsetf_diving__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L234
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L234:
    push qword [rbp-80]
    push 1
    call f_jsetf_canJump__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L235
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L235:
    push qword [rbp-80]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jsetf_vy__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L236
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L236:
    push qword [rbp-80]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jsetf_remainderY__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L237
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L237:
    jmp .L238
.L228:
    cmp qword [g_jexc], 0
    je .L239
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L240
.L239:
    push qword [rbp-8]
    push qword [rbp+80]
    push qword [rbp-272]
    call f_jm_body_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_jumpThrough__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L242
    push qword [rbp-80]
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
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
    jbe .L242
    push qword [rbp-16]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-352]
    jl .L242
    mov rax, [rbp-152]
    cmp rax, [rbp-352]
    jg .L242
    mov eax, 1
    jmp .L243
.L242:
    xor eax, eax
.L243:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L241
    mov rax, [rbp-352]
    mov [rbp-152], rax
    push qword [rbp-80]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jsetf_flightSpeed__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L244
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L244:
    push qword [rbp-80]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jsetf_vy__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L245
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L245:
    push qword [rbp-80]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jsetf_remainderY__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L246
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L246:
    jmp .L247
.L241:
    cmp qword [g_jexc], 0
    je .L248
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L248:
.L247:
.L240:
.L238:
    jmp .L194
.L195:
    cmp qword [g_jexc], 0
    je .L249
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L249:
    push qword [rbp-264]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L173
.L174:
    push qword [rbp-232]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L250
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L250:
    push qword [rbp-216]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L168
.L169:
    push qword [rbp-176]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L251
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L251:
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_grounded__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L252
    push qword [rbp-80]
    push 0
    call f_jsetf_remainingMillis__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L253
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L253:
    jmp .L254
.L252:
    cmp qword [g_jexc], 0
    je .L255
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L256
.L255:
    push qword [rbp-8]
    cmp qword [rbp-168], 0
    jz .L258
    cmp qword [rbp-112], 0
    jnz .L258
    push qword [rbp-80]
    call f_jgetf_graceMillis__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    test rax, rax
    jl .L258
    mov eax, 1
    jmp .L259
.L258:
    xor eax, eax
.L259:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L257
    push qword [rbp-80]
    push 0
    call f_jsetf_canJump__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L260
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L260:
    push qword [rbp-80]
    push qword [rbp-80]
    call f_jgetf_graceMillis__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_remainingMillis__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L261
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L261:
    jmp .L262
.L257:
    cmp qword [g_jexc], 0
    je .L263
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L263:
.L262:
.L256:
.L254:
    push qword [rbp-80]
    push 0
    call f_jsetf_initialStep__of_org_dallbinary_dgame_dcanvas_dGDPlatformMotion_iBody ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L264
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L264:
    push qword [rbp-16]
    push qword [rbp-144]
    push qword [rbp-152]
    push qword [rbp-16]
    call f_jm_getZP_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setPosition_3__hIII__xint_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L265
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L265:
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_updateGDObject_1__hL__xlong ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L266
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L266:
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

; jclass GDPlatformMotion_Body extends Object
; jfield GDPlatformMotion_Body controls vx vy remainderX remainderY grounded footOrigin graceMillis remainingMillis initialStep paused canJump jump jumpHeld touchJumpHeld jumpSpeed customJumpSpeed evaluator customSustain gravity maxFall customGravity customMaxFall flightTime flightSpeed flightSustain sustainLeft sustainDuration diving requestDive dashHeld dashing dashReady facing dashTime dashInitial dashAcceleration dashMax dashGravity minDuration maxDuration diveSpeed diveGravity diveLimit move speedLimit maxSpeed ignoreControls jumpThrough climbing grabLadder climb
; jreflect GDPlatformMotion_Body controls:2:String[] vx:0:double vy:0:double remainderX:0:double remainderY:0:double grounded:0:boolean footOrigin:0:boolean graceMillis:0:long remainingMillis:0:long initialStep:0:boolean paused:0:boolean canJump:0:boolean jump:0:boolean jumpHeld:0:boolean touchJumpHeld:0:boolean jumpSpeed:0:double customJumpSpeed:0:boolean evaluator:0:boolean customSustain:0:boolean gravity:0:double maxFall:0:double customGravity:0:boolean customMaxFall:0:boolean flightTime:0:double flightSpeed:0:double flightSustain:0:double sustainLeft:0:double sustainDuration:0:double diving:0:boolean requestDive:0:boolean dashHeld:0:boolean dashing:0:boolean dashReady:0:boolean facing:0:int dashTime:0:double dashInitial:0:double dashAcceleration:0:double dashMax:0:double dashGravity:0:double minDuration:0:double maxDuration:0:double diveSpeed:0:double diveGravity:0:double diveLimit:0:double move:0:int speedLimit:0:double maxSpeed:0:double ignoreControls:0:boolean jumpThrough:0:boolean climbing:0:boolean grabLadder:0:boolean climb:0:int
; jprim GDPlatformMotion_Body vx vy remainderX remainderY grounded footOrigin graceMillis remainingMillis initialStep paused canJump jump jumpHeld touchJumpHeld jumpSpeed customJumpSpeed evaluator customSustain gravity maxFall customGravity customMaxFall flightTime flightSpeed flightSustain sustainLeft sustainDuration diving requestDive dashHeld dashing dashReady facing dashTime dashInitial dashAcceleration dashMax dashGravity minDuration maxDuration diveSpeed diveGravity diveLimit move speedLimit maxSpeed ignoreControls jumpThrough climbing grabLadder climb
; jfref GDPlatformMotion_Body controls:String[]
; jouter GDPlatformMotion_Body GDPlatformMotion
section .data
g_GDPlatformMotion_Body__sinit: dq 0
section .text
f_GDPlatformMotion_Body__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDPlatformMotion_Body__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDPlatformMotion_Body__sinit], 1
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
f_GDPlatformMotion_Body__initFields: ; jsig I>I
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
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPlatformMotion_Body__uset_controls ; jsig II>I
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
    push -1
    call f_GDPlatformMotion_Body__uset_graceMillis ; jsig II>I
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
    push 1
    call f_GDPlatformMotion_Body__uset_initialStep ; jsig II>I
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
    push 1
    call f_GDPlatformMotion_Body__uset_canJump ; jsig II>I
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
    mov rax, 1000
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDPlatformMotion_Body__uset_gravity ; jsig II>I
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
    mov rax, 700
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDPlatformMotion_Body__uset_maxFall ; jsig II>I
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
    push 1
    call f_GDPlatformMotion_Body__uset_dashReady ; jsig II>I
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
    push 1
    call f_GDPlatformMotion_Body__uset_facing ; jsig II>I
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
    mov rax, -1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDPlatformMotion_Body__uset_speedLimit ; jsig II>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDPlatformMotion_Body__init_0: ; jsig I>I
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
    call f_GDPlatformMotion_Body__initFields ; jsig I>I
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
f_GDPlatformMotion_Body__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDPlatformMotion_Body__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDPlatformMotion_Body
    push jsize_GDPlatformMotion_Body
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDPlatformMotion_Body__init_0 ; jsig I>I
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

