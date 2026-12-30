; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDRtsSelection extends Object
; jfield GDRtsSelection selected preview startX startY dragging additive subtractive
; jreflect GDRtsSelection selected:18:HashSet preview:18:HashSet startX:2:int startY:2:int dragging:2:boolean additive:2:boolean subtractive:2:boolean
; jprim GDRtsSelection startX startY dragging additive subtractive
; jfref GDRtsSelection selected:HashSet preview:HashSet
section .data
g_GDRtsSelection__sinit: dq 0
section .text
f_GDRtsSelection__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDRtsSelection__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDRtsSelection__sinit], 1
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
f_GDRtsSelection__initFields: ; jsig I>I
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
    call f_HashSet__new_0 ; jsig >I
    push rax
    call f_GDRtsSelection__uset_selected ; jsig II>I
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
    call f_HashSet__new_0 ; jsig >I
    push rax
    call f_GDRtsSelection__uset_preview ; jsig II>I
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
f_GDRtsSelection__init_0: ; jsig I>I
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
    call f_GDRtsSelection__initFields ; jsig I>I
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
f_GDRtsSelection__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDRtsSelection__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDRtsSelection
    push jsize_GDRtsSelection
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDRtsSelection__init_0 ; jsig I>I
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
f_GDRtsSelection__m_reset_0: ; jsig I>I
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
    call f_GDRtsSelection__uget_selected ; jsig I>I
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
    call f_GDRtsSelection__uget_preview ; jsig I>I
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
    push 0
    call f_GDRtsSelection__uset_dragging ; jsig II>I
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
f_GDRtsSelection__m_contains_2__pOZ__xGDGameLayer_boolean: ; jsig III>I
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
    cmp qword [rbp-24], 0
    jz .L1
    push qword [rbp+32]
    call f_GDRtsSelection__uget_preview ; jsig I>I
    add rsp, 8
    jmp .L2
.L1:
    push qword [rbp+32]
    call f_GDRtsSelection__uget_selected ; jsig I>I
    add rsp, 8
.L2:
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xGDGameLayer ; jsig II>I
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
f_GDRtsSelection__m_update_9__pOOOIISSSI__xGDInstructionState_ArrayList_GDGameLayer_int_int_String_String_String_int: ; jsig IIIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 208
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+80]
    mov [rbp-16], rax
    mov rax, [rbp+72]
    mov [rbp-24], rax
    mov rax, [rbp+64]
    mov [rbp-32], rax
    mov rax, [rbp+56]
    mov [rbp-40], rax
    mov rax, [rbp+48]
    mov [rbp-48], rax
    mov rax, [rbp+40]
    mov [rbp-56], rax
    mov rax, [rbp+32]
    mov [rbp-64], rax
    mov rax, [rbp+24]
    mov [rbp-72], rax
    mov rax, [rbp+16]
    mov [rbp-80], rax
    push qword [rbp-32]
    call f_jm_control_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_beginFrame_0 ; jsig I>I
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
    push qword [rbp-56]
    call f_jm_pointerDown_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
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
    cmp qword [rbp-88], 0
    jz .L4
    push qword [rbp+88]
    call f_GDRtsSelection__uget_dragging ; jsig I>I
    add rsp, 8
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
    push qword [rbp+88]
    push 1
    call f_GDRtsSelection__uset_dragging ; jsig II>I
    add rsp, 16
    push qword [rbp+88]
    push qword [rbp-40]
    call f_GDRtsSelection__uset_startX ; jsig II>I
    add rsp, 16
    push qword [rbp+88]
    push qword [rbp-48]
    call f_GDRtsSelection__uset_startY ; jsig II>I
    add rsp, 16
    push qword [rbp+88]
    push qword [rbp-16]
    push qword [rbp-64]
    call f_jm_held_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDRtsSelection__uset_additive ; jsig II>I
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
    push qword [rbp+88]
    push qword [rbp-16]
    push qword [rbp-72]
    call f_jm_held_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDRtsSelection__uset_subtractive ; jsig II>I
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
    push qword [rbp+88]
    call f_GDRtsSelection__uget_additive ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L9
    push qword [rbp+88]
    call f_GDRtsSelection__uget_subtractive ; jsig I>I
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
    push qword [rbp+88]
    call f_GDRtsSelection__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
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
.L8:
.L3:
    push qword [rbp-8]
    push qword [rbp+88]
    call f_GDRtsSelection__uget_dragging ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp+88]
    call f_GDRtsSelection__uget_startX ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+88]
    call f_GDRtsSelection__uget_startX ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+88]
    call f_GDRtsSelection__uget_startY ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+88]
    call f_GDRtsSelection__uget_startY ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, [rbp-96]
    cmp rax, [rbp-104]
    je .L13
    mov rax, [rbp-112]
    cmp rax, [rbp-120]
    je .L13
    mov eax, 1
    jmp .L14
.L13:
    xor eax, eax
.L14:
    mov [rbp-128], rax
    cmp qword [rbp-88], 0
    jz .L15
    cmp qword [rbp-128], 0
    jz .L15
    push qword [rbp-32]
    call f_jm_control_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    push qword [rbp-112]
    push qword [rbp-104]
    push qword [rbp-120]
    push qword [rbp-80]
    call f_jm_rectangle_5__hIIIII__xint_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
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
.L15:
    push qword [rbp+88]
    call f_GDRtsSelection__uget_preview ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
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
    mov [rbp-136], rax
    mov rax, [rbp-24]
    mov [rbp-144], rax
    push qword [rbp-144]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-144]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-152]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-152]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L22
    jmp .L21
.L22:
    push qword [rbp-152]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-168]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-176], rax
    push qword [rbp-8]
    push qword [rbp-168]
    call f_jm_isDestroyed_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L24
    push qword [rbp+88]
    call f_GDRtsSelection__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-168]
    call f_jm_remove_1__hO__xGDGameLayer ; jsig II>I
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
    jmp .L20
    jmp .L26
.L24:
    cmp qword [g_jexc], 0
    je .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L27:
.L26:
    push qword [rbp-168]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-184], rax
    push qword [rbp-184]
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
    call f_jm_CenterX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-168]
    call f_jm_spriteOriginX_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-192], rax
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
    call f_jm_CenterY_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-168]
    call f_jm_spriteOriginY_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-200], rax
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
    cmp qword [rbp-128], 0
    jz .L31
    mov rax, [rbp-192]
    cmp rax, [rbp-96]
    jl .L33
    mov rax, [rbp-192]
    cmp rax, [rbp-104]
    jg .L33
    mov rax, [rbp-200]
    cmp rax, [rbp-112]
    jl .L33
    mov rax, [rbp-200]
    cmp rax, [rbp-120]
    jg .L33
    mov eax, 1
    jmp .L34
.L33:
    xor eax, eax
.L34:
    jmp .L32
.L31:
    push qword [rbp-168]
    push qword [rbp-40]
    push qword [rbp-48]
    call f_jm_pathContains_2__hII__xint_int ; jsig III>I
    add rsp, 24
.L32:
    mov [rbp-208], rax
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
    cmp qword [rbp-208], 0
    jz .L36
    push qword [rbp+88]
    call f_GDRtsSelection__uget_preview ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-168]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II>I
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
.L36:
    push qword [rbp-176]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L20
.L21:
    push qword [rbp-136]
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
    cmp qword [rbp-88], 0
    jnz .L39
    push qword [rbp-8]
    push qword [rbp+88]
    call f_GDRtsSelection__uget_subtractive ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L40
    push qword [rbp+88]
    call f_GDRtsSelection__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+88]
    call f_GDRtsSelection__uget_preview ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_removeAll_1__hO ; jsig II>I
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
.L40:
    push qword [rbp+88]
    call f_GDRtsSelection__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+88]
    call f_GDRtsSelection__uget_preview ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_addAll_1__hO ; jsig II>I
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
.L42:
    push qword [rbp+88]
    call f_GDRtsSelection__uget_preview ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp+88]
    push 0
    call f_GDRtsSelection__uset_dragging ; jsig II>I
    add rsp, 16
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

