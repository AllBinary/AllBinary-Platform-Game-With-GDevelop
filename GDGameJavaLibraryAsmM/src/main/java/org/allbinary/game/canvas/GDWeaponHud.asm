; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDWeaponHud extends Object
; jfield GDWeaponHud slots hotkeys width height bounds selected changedFrame lastInput flashUntil flashColor remaining duration
; jreflect GDWeaponHud slots:18:ArrayList hotkeys:18:boolean width:18:int height:18:int bounds:2:int[] selected:2:int changedFrame:2:long lastInput:2:long flashUntil:2:long flashColor:2:int remaining:2:double duration:2:double
; jprim GDWeaponHud hotkeys width height selected changedFrame lastInput flashUntil flashColor remaining duration
; jfref GDWeaponHud slots:ArrayList bounds:int[]
section .data
g_GDWeaponHud__sinit: dq 0
g_GDWeaponHud__sv_EMPTY: dq 0
section .text
f_GDWeaponHud__sget_EMPTY: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDWeaponHud__clinit ; jsig >I
    push qword [g_GDWeaponHud__sv_EMPTY]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDWeaponHud__sset_EMPTY: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDWeaponHud__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDWeaponHud__sv_EMPTY]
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
g_GDWeaponHud__sv_PANEL: dq 0
section .text
f_GDWeaponHud__sget_PANEL: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDWeaponHud__clinit ; jsig >I
    mov rax, [g_GDWeaponHud__sv_PANEL]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDWeaponHud__sset_PANEL: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDWeaponHud__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDWeaponHud__sv_PANEL], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDWeaponHud__sv_TEXT: dq 0
section .text
f_GDWeaponHud__sget_TEXT: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDWeaponHud__clinit ; jsig >I
    mov rax, [g_GDWeaponHud__sv_TEXT]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDWeaponHud__sset_TEXT: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDWeaponHud__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDWeaponHud__sv_TEXT], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDWeaponHud__sv_ACTIVE: dq 0
section .text
f_GDWeaponHud__sget_ACTIVE: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDWeaponHud__clinit ; jsig >I
    mov rax, [g_GDWeaponHud__sv_ACTIVE]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDWeaponHud__sset_ACTIVE: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDWeaponHud__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDWeaponHud__sv_ACTIVE], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDWeaponHud__sv_LOW: dq 0
section .text
f_GDWeaponHud__sget_LOW: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDWeaponHud__clinit ; jsig >I
    mov rax, [g_GDWeaponHud__sv_LOW]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDWeaponHud__sset_LOW: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDWeaponHud__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDWeaponHud__sv_LOW], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDWeaponHud__sv_DISABLED: dq 0
section .text
f_GDWeaponHud__sget_DISABLED: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDWeaponHud__clinit ; jsig >I
    mov rax, [g_GDWeaponHud__sv_DISABLED]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDWeaponHud__sset_DISABLED: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDWeaponHud__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDWeaponHud__sv_DISABLED], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDWeaponHud__sv_FLASH_MILLIS: dq 0
section .text
f_GDWeaponHud__sget_FLASH_MILLIS: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDWeaponHud__clinit ; jsig >I
    mov rax, [g_GDWeaponHud__sv_FLASH_MILLIS]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDWeaponHud__sset_FLASH_MILLIS: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDWeaponHud__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDWeaponHud__sv_FLASH_MILLIS], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDWeaponHud__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDWeaponHud__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDWeaponHud__sinit], 1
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
    lea rax, [g_GDWeaponHud__sv_EMPTY]
    push rax
    push 0
    push 0
    push 0
    call f_GDWeaponHud__new_3 ; jsig III>I
    add rsp, 24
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
    mov qword [g_GDWeaponHud__sv_PANEL], 1319473
    mov qword [g_GDWeaponHud__sv_TEXT], 15988479
    mov qword [g_GDWeaponHud__sv_ACTIVE], 5430527
    mov qword [g_GDWeaponHud__sv_LOW], 16749653
    mov qword [g_GDWeaponHud__sv_DISABLED], 4214883
    mov qword [g_GDWeaponHud__sv_FLASH_MILLIS], 120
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
f_GDWeaponHud__initFields: ; jsig I>I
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
    call f_GDWeaponHud__uset_slots ; jsig II>I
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
    push 2
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWeaponHud__uset_bounds ; jsig II>I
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
    push -1
    call f_GDWeaponHud__uset_changedFrame ; jsig II>I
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
    push -1
    call f_GDWeaponHud__uset_lastInput ; jsig II>I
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
f_GDWeaponHud__init_3: ; jsig IIII>I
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
    call f_GDWeaponHud__initFields ; jsig I>I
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
    call f_GDWeaponHud__uset_width ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-24]
    call f_GDWeaponHud__uset_height ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-32]
    call f_GDWeaponHud__uset_hotkeys ; jsig II>I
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
f_GDWeaponHud__new_3: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDWeaponHud__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDWeaponHud
    push jsize_GDWeaponHud
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDWeaponHud__init_3 ; jsig IIII>I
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
f_GDWeaponHud__m_setSlot_6__pISIIIZ: ; jsig IIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 96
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
    cmp qword [rbp-16], 1
    jl .L2
    cmp qword [rbp-16], 64
    jle .L1
.L2:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
.L3:
    push qword [rbp-8]
    push qword [rbp+64]
    call f_GDWeaponHud__uget_slots ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-16]
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L5
    jmp .L4
.L5:
    push qword [rbp+64]
    call f_GDWeaponHud__uget_slots ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWeaponHud_Slot__new_0 ; jsig >I
    push rax
    call f_jm_add_1__hO__xGDWeaponHud_Slot ; jsig II>I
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
    jmp .L3
.L4:
    cmp qword [g_jexc], 0
    je .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
    push qword [rbp+64]
    call f_GDWeaponHud__uget_slots ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-16]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
    push qword [rbp-64]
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
    push qword [rbp-64]
    push qword [rbp-24]
    call f_jsetf_name__of_org_dallbinary_dgame_dcanvas_dGDWeaponHud_iSlot ; jsig II>I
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
    push qword [rbp-64]
    push qword [rbp-56]
    call f_jsetf_locked__of_org_dallbinary_dgame_dcanvas_dGDWeaponHud_iSlot ; jsig II>I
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
    push qword [rbp-64]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    call f_GDWeaponHud__s_ammo_4__hOIII__xGDWeaponHud_Slot_int_int_int ; jsig IIII>I
    add rsp, 32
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
    push qword [rbp-8]
    push qword [rbp+64]
    call f_GDWeaponHud__uget_selected ; jsig I>I
    add rsp, 8
    test rax, rax
    jne .L13
    cmp qword [rbp-56], 0
    jnz .L13
    mov eax, 1
    jmp .L14
.L13:
    xor eax, eax
.L14:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp+64]
    push qword [rbp-16]
    call f_GDWeaponHud__uset_selected ; jsig II>I
    add rsp, 16
.L12:
    push qword [rbp+64]
    mov rax, 2
    push rax
    push qword [rbp+64]
    call f_GDWeaponHud__uget_slots ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    imul rax, rax, 4
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWeaponHud__uset_bounds ; jsig II>I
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
    push qword [rbp+64]
    call f_GDWeaponHud__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDWeaponHud__uget_slots ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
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
    xor eax, eax
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L17:
    cmp qword [rbp-88], 0
    jnz .L19
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L19:
    mov qword [rbp-88], 0
    push qword [rbp-8]
    mov rax, [rbp-80]
    push rax
    push qword [rbp+64]
    call f_GDWeaponHud__uget_slots ; jsig I>I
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
    jnz .L20
    jmp .L18
.L20:
    mov rax, 4
    imul rax, [rbp-80]
    movsxd rax, eax
    mov rcx, rax
    mov rax, 2
    add rax, rcx
    movsxd rax, eax
    mov [rbp-96], rax
    push qword [rbp+64]
    call f_GDWeaponHud__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    mov rax, [rbp-72]
    imul rax, [rbp-80]
    movsxd rax, eax
    push rax
    call f_jr_aset ; jsig III>I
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
    push qword [rbp+64]
    call f_GDWeaponHud__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp+64]
    call f_GDWeaponHud__uget_height ; jsig I>I
    add rsp, 8
    imul rax, rax, 2
    movsxd rax, eax
    push rax
    push 3
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aset ; jsig III>I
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
    push qword [rbp+64]
    call f_GDWeaponHud__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-96]
    add rax, 2
    movsxd rax, eax
    push rax
    mov rax, [rbp-72]
    sub rax, 2
    movsxd rax, eax
    push rax
    call f_jr_aset ; jsig III>I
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
    push qword [rbp+64]
    call f_GDWeaponHud__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-96]
    add rax, 3
    movsxd rax, eax
    push rax
    push qword [rbp+64]
    call f_GDWeaponHud__uget_height ; jsig I>I
    add rsp, 8
    push rax
    push 3
    call f_jidiv ; jsig II>I
    add rsp, 16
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
    jmp .L17
.L18:
    cmp qword [g_jexc], 0
    je .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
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
f_GDWeaponHud__s_ammo_4__pOIII: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 40
    call f_GDWeaponHud__clinit ; jsig >I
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
    push qword [rbp-16]
    push 1
    push qword [rbp-32]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_capacity__of_org_dallbinary_dgame_dcanvas_dGDWeaponHud_iSlot ; jsig II>I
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
    push qword [rbp-16]
    push qword [rbp-16]
    call f_jgetf_capacity__of_org_dallbinary_dgame_dcanvas_dGDWeaponHud_iSlot ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_magazine__of_org_dallbinary_dgame_dcanvas_dGDWeaponHud_iSlot ; jsig II>I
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
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jsetf_reserve__of_org_dallbinary_dgame_dcanvas_dGDWeaponHud_iSlot ; jsig II>I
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
f_GDWeaponHud__m_select_2__pIL: ; jsig III>I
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
    cmp qword [rbp-16], 1
    jl .L4
    mov rax, [rbp-16]
    push rax
    push qword [rbp+32]
    call f_GDWeaponHud__uget_slots ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jg .L4
    push qword [rbp+32]
    call f_GDWeaponHud__uget_selected ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-16]
    je .L4
    push qword [rbp+32]
    call f_GDWeaponHud__uget_slots ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-16]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_locked__of_org_dallbinary_dgame_dcanvas_dGDWeaponHud_iSlot ; jsig I>I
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
    push qword [rbp+32]
    push qword [rbp-16]
    call f_GDWeaponHud__uset_selected ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDWeaponHud__uset_changedFrame ; jsig II>I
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
f_GDWeaponHud__m_selected_0: ; jsig I>I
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
    call f_GDWeaponHud__uget_selected ; jsig I>I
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
; jstr 868d44f957dfd8557633 1 113
; jstr 997ebb4ec367eee50edb 3 78 117 109
f_GDWeaponHud__m_changed_2__pOO__xGDInstructionState_GDGameLayer: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-16]
    call f_jm_frameIndex_0 ; jsig I>I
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDWeaponHud__uget_lastInput ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-32]
    je .L3
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_gdLayerName__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_layerVisible_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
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
    push qword [rbp+32]
    push qword [rbp-32]
    call f_GDWeaponHud__uset_lastInput ; jsig II>I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp+32]
    call f_GDWeaponHud__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_titleHit_2__hOA ; jsig III>I
    add rsp, 24
    mov [rbp-40], rax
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
    cmp qword [rbp-40], 0
    jl .L6
    push qword [rbp+32]
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    call f_jm_select_2__hIL__xint_long ; jsig III>I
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
    jmp .L8
.L6:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDWeaponHud__uget_hotkeys ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push qword [rbp-16]
    lea rax, [jlso_868d44f957dfd8557633]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    push qword [rbp+32]
    call f_GDWeaponHud__uget_slots ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L11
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
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDWeaponHud__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDWeaponHud__uget_slots ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jirem ; jsig II>I
    add rsp, 16
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    call f_jm_select_2__hIL__xint_long ; jsig III>I
    add rsp, 24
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
    mov rax, 1
    mov [rbp-48], rax
    mov rax, 1
    mov [rbp-56], rax
.L16:
    cmp qword [rbp-56], 0
    jnz .L18
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    mov [rbp-48], rax
.L18:
    mov qword [rbp-56], 0
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp+32]
    call f_GDWeaponHud__uget_slots ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setle al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L19
    jmp .L17
.L19:
    push qword [rbp-8]
    push qword [rbp-16]
    lea rax, [jlso_997ebb4ec367eee50edb]
    shr rax, 3
    push rax
    push qword [rbp-48]
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L20
    push qword [rbp+32]
    push qword [rbp-48]
    push qword [rbp-32]
    call f_jm_select_2__hIL__xint_long ; jsig III>I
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
    jmp .L16
.L17:
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
.L9:
.L8:
    jmp .L25
.L2:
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
    push qword [rbp+32]
    call f_GDWeaponHud__uget_changedFrame ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-32]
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
f_GDWeaponHud__m_ammo_3__pIII: ; jsig IIII>I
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
    push qword [rbp+40]
    call f_GDWeaponHud__uget_selected ; jsig I>I
    add rsp, 8
    test rax, rax
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+40]
    call f_GDWeaponHud__uget_slots ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDWeaponHud__uget_selected ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_GDWeaponHud__s_ammo_4__hOIII ; jsig IIII>I
    add rsp, 32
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
f_GDWeaponHud__m_reload_2__pDD: ; jsig III>I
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
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDWeaponHud__uset_remaining ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-24]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDWeaponHud__uset_duration ; jsig II>I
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
f_GDWeaponHud__m_flash_2__pLZ: ; jsig III>I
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
    mov rax, [rbp-16]
    push rax
    call f_GDWeaponHud__sget_FLASH_MILLIS ; jsig >I
    mov rcx, rax
    pop rax
    add rax, rcx
    push rax
    call f_GDWeaponHud__uset_flashUntil ; jsig II>I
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
    cmp qword [rbp-24], 0
    jz .L2
    call f_GDWeaponHud__sget_LOW ; jsig >I
    jmp .L3
.L2:
    call f_GDWeaponHud__sget_TEXT ; jsig >I
.L3:
    push rax
    call f_GDWeaponHud__uset_flashColor ; jsig II>I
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
; jstr 3ecfd32b1e25f666804b 9 85 110 108 105 109 105 116 101 100
; jstr c0c313ad62e5a1afc68b 3 32 47 32
; jstr 910f29381ac9dd248a19 1 45
f_GDWeaponHud__m_paint_4__pOIIL__xGraphics_int_int_long: ; jsig IIIII>I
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
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDWeaponHud__uget_selected ; jsig I>I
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
    push qword [rbp+48]
    call f_GDWeaponHud__uget_slots ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDWeaponHud__uget_selected ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-16]
    call f_jm_getColor_0 ; jsig I>I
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
    mov rax, [rbp-40]
    push rax
    push qword [rbp+48]
    call f_GDWeaponHud__uget_flashUntil ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L4
    push qword [rbp+48]
    call f_GDWeaponHud__uget_flashColor ; jsig I>I
    add rsp, 8
    jmp .L5
.L4:
    push qword [rbp-48]
    call f_jgetf_magazine__of_org_dallbinary_dgame_dcanvas_dGDWeaponHud_iSlot ; jsig I>I
    add rsp, 8
    test rax, rax
    jl .L6
    push qword [rbp-48]
    call f_jgetf_magazine__of_org_dallbinary_dgame_dcanvas_dGDWeaponHud_iSlot ; jsig I>I
    add rsp, 8
    imul rax, rax, 4
    movsxd rax, eax
    push rax
    push qword [rbp-48]
    call f_jgetf_capacity__of_org_dallbinary_dgame_dcanvas_dGDWeaponHud_iSlot ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jg .L6
    call f_GDWeaponHud__sget_LOW ; jsig >I
    jmp .L7
.L6:
    call f_GDWeaponHud__sget_ACTIVE ; jsig >I
.L7:
.L5:
    mov [rbp-64], rax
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
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp+48]
    call f_GDWeaponHud__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDWeaponHud__uget_height ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWeaponHud__sget_PANEL ; jsig >I
    push rax
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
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
    push qword [rbp-48]
    call f_jgetf_magazine__of_org_dallbinary_dgame_dcanvas_dGDWeaponHud_iSlot ; jsig I>I
    add rsp, 8
    test rax, rax
    jge .L10
    lea rax, [jlso_3ecfd32b1e25f666804b]
    shr rax, 3
    jmp .L11
.L10:
    push qword [rbp-48]
    call f_jgetf_magazine__of_org_dallbinary_dgame_dcanvas_dGDWeaponHud_iSlot ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_c0c313ad62e5a1afc68b]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-48]
    call f_jgetf_reserve__of_org_dallbinary_dgame_dcanvas_dGDWeaponHud_iSlot ; jsig I>I
    add rsp, 8
    test rax, rax
    jge .L12
    lea rax, [jlso_3ecfd32b1e25f666804b]
    shr rax, 3
    jmp .L13
.L12:
    push qword [rbp-48]
    call f_jgetf_reserve__of_org_dallbinary_dgame_dcanvas_dGDWeaponHud_iSlot ; jsig I>I
    add rsp, 8
    push rax
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
.L13:
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
.L11:
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp-16]
    push qword [rbp-48]
    call f_jgetf_name__of_org_dallbinary_dgame_dcanvas_dGDWeaponHud_iSlot ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-24]
    add rax, 8
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+48]
    call f_GDWeaponHud__uget_height ; jsig I>I
    add rsp, 8
    push rax
    push 6
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_GDWeaponHud__sget_TEXT ; jsig >I
    push rax
    call f_GDSettingsDialog__s_text_5__hOSIII__xGraphics_String_int_int_int ; jsig IIIII>I
    add rsp, 40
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
    push qword [rbp-72]
    mov rax, [rbp-24]
    add rax, 8
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+48]
    call f_GDWeaponHud__uget_height ; jsig I>I
    add rsp, 8
    imul rax, rax, 2
    movsxd rax, eax
    push rax
    push 5
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-64]
    call f_GDSettingsDialog__s_text_5__hOSIII__xGraphics_String_int_int_int ; jsig IIIII>I
    add rsp, 40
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
    push qword [rbp+48]
    call f_GDWeaponHud__uget_remaining ; jsig I>I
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
    jbe .L17
    push qword [rbp+48]
    call f_GDWeaponHud__uget_duration ; jsig I>I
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
    jbe .L17
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+48]
    call f_GDWeaponHud__uget_remaining ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDWeaponHud__uget_duration ; jsig I>I
    add rsp, 8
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
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    jmp .L18
.L17:
    push qword [rbp-48]
    call f_jgetf_magazine__of_org_dallbinary_dgame_dcanvas_dGDWeaponHud_iSlot ; jsig I>I
    add rsp, 8
    test rax, rax
    jge .L19
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L20
.L19:
    push qword [rbp-48]
    call f_jgetf_magazine__of_org_dallbinary_dgame_dcanvas_dGDWeaponHud_iSlot ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-48]
    call f_jgetf_capacity__of_org_dallbinary_dgame_dcanvas_dGDWeaponHud_iSlot ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
.L20:
.L18:
    mov [rbp-80], rax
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
    push qword [rbp-16]
    mov rax, 4278190080
    movsxd rax, eax
    or rax, [rbp-64]
    push rax
    call f_jm_setColor_1__hI__xint ; jsig II>I
    add rsp, 16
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
    push qword [rbp-16]
    mov rax, [rbp-24]
    add rax, 8
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+48]
    call f_GDWeaponHud__uget_height ; jsig I>I
    add rsp, 8
    imul rax, rax, 11
    movsxd rax, eax
    push rax
    push 20
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+48]
    call f_GDWeaponHud__uget_width ; jsig I>I
    add rsp, 8
    sub rax, 16
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-80]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push 4
    call f_jm_fillRect_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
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
    xor eax, eax
    mov [rbp-88], rax
    mov rax, 1
    mov [rbp-96], rax
.L24:
    cmp qword [rbp-96], 0
    jnz .L26
    mov rax, [rbp-88]
    add rax, 1
    movsxd rax, eax
    mov [rbp-88], rax
.L26:
    mov qword [rbp-96], 0
    push qword [rbp-8]
    mov rax, [rbp-88]
    push rax
    push qword [rbp+48]
    call f_GDWeaponHud__uget_slots ; jsig I>I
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
    jnz .L27
    jmp .L25
.L27:
    mov rax, 4
    imul rax, [rbp-88]
    movsxd rax, eax
    mov rcx, rax
    mov rax, 2
    add rax, rcx
    movsxd rax, eax
    mov [rbp-104], rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+48]
    call f_GDWeaponHud__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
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
    jz .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L28:
    mov rax, [rbp-32]
    push rax
    push qword [rbp+48]
    call f_GDWeaponHud__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-104]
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
    jz .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L29:
    push qword [rbp+48]
    call f_GDWeaponHud__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-104]
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-128], rax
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
    push qword [rbp+48]
    call f_GDWeaponHud__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-104]
    add rax, 3
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-136], rax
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
    push qword [rbp+48]
    call f_GDWeaponHud__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-88]
    add rax, 1
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L32
    mov rax, [rbp-64]
    jmp .L33
.L32:
    call f_GDWeaponHud__sget_DISABLED ; jsig >I
.L33:
    push rax
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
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
    push qword [rbp-16]
    push qword [rbp+48]
    call f_GDWeaponHud__uget_slots ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_locked__of_org_dallbinary_dgame_dcanvas_dGDWeaponHud_iSlot ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L35
    lea rax, [jlso_910f29381ac9dd248a19]
    shr rax, 3
    jmp .L36
.L35:
    mov rax, [rbp-88]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
.L36:
    push rax
    mov rax, [rbp-112]
    push rax
    push qword [rbp-128]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    sub rax, 4
    movsxd rax, eax
    push rax
    mov rax, [rbp-120]
    push rax
    push qword [rbp-136]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+48]
    call f_GDWeaponHud__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-88]
    add rax, 1
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L37
    call f_GDWeaponHud__sget_PANEL ; jsig >I
    jmp .L38
.L37:
    call f_GDWeaponHud__sget_TEXT ; jsig >I
.L38:
    push rax
    call f_GDSettingsDialog__s_text_5__hOSIII__xGraphics_String_int_int_int ; jsig IIIII>I
    add rsp, 40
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
    jmp .L24
.L25:
    cmp qword [g_jexc], 0
    je .L40
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L40:
    push qword [rbp-16]
    push qword [rbp-56]
    call f_jm_setColor_1__hI__xint ; jsig II>I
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

; jclass GDWeaponHud_Slot extends Object
; jfield GDWeaponHud_Slot name magazine capacity reserve locked
; jreflect GDWeaponHud_Slot name:0:String magazine:0:int capacity:0:int reserve:0:int locked:0:boolean
; jprim GDWeaponHud_Slot magazine capacity reserve locked
; jfref GDWeaponHud_Slot name:String
; jouter GDWeaponHud_Slot GDWeaponHud
section .data
g_GDWeaponHud_Slot__sinit: dq 0
section .text
f_GDWeaponHud_Slot__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDWeaponHud_Slot__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDWeaponHud_Slot__sinit], 1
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
; jstr d41d8cd98f00b204e980 0
f_GDWeaponHud_Slot__initFields: ; jsig I>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDWeaponHud_Slot__uset_name ; jsig II>I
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
f_GDWeaponHud_Slot__init_0: ; jsig I>I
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
    call f_GDWeaponHud_Slot__initFields ; jsig I>I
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
f_GDWeaponHud_Slot__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDWeaponHud_Slot__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDWeaponHud_Slot
    push jsize_GDWeaponHud_Slot
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDWeaponHud_Slot__init_0 ; jsig I>I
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

