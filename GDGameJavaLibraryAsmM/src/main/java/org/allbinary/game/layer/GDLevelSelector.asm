; Generated Code Do Not Modify
; jpackage org.allbinary.game.layer

; jclass GDLevelSelector extends Object
; jfield GDLevelSelector positions total slots atlas showStars stars unlocked chosen page
; jreflect GDLevelSelector positions:18:int[] total:18:int slots:18:int atlas:18:Image[] showStars:18:boolean stars:2:Any[] unlocked:1:int chosen:1:int page:1:int
; jprim GDLevelSelector total slots showStars unlocked chosen page
; jfref GDLevelSelector positions:int[] atlas:Image[] stars:Any[]
section .data
g_GDLevelSelector__sinit: dq 0
g_GDLevelSelector__sv_NONE: dq 0
section .text
f_GDLevelSelector__sget_NONE: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDLevelSelector__clinit ; jsig >I
    push qword [g_GDLevelSelector__sv_NONE]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDLevelSelector__sset_NONE: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDLevelSelector__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDLevelSelector__sv_NONE]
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
f_GDLevelSelector__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDLevelSelector__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDLevelSelector__sinit], 1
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
    lea rax, [g_GDLevelSelector__sv_NONE]
    push rax
    call f_GDLevelSelector__new_0 ; jsig >I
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
f_GDLevelSelector__initFields: ; jsig I>I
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
    call f_GDLevelSelector__uset_stars ; jsig II>I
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
f_GDLevelSelector__init_0: ; jsig I>I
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
    call f_GDLevelSelector__initFields ; jsig I>I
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
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDLevelSelector__uset_positions ; jsig II>I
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
    push 0
    call f_GDLevelSelector__uset_total ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_GDLevelSelector__uset_slots ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_GDLevelSelector__uset_atlas ; jsig II>I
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
    push 0
    call f_GDLevelSelector__uset_showStars ; jsig II>I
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
f_GDLevelSelector__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDLevelSelector__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDLevelSelector
    push jsize_GDLevelSelector
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDLevelSelector__init_0 ; jsig I>I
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
f_GDLevelSelector__init_5: ; jsig IIIIII>I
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
    push qword [rbp+56]
    call f_GDLevelSelector__initFields ; jsig I>I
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
    push qword [rbp+56]
    push qword [rbp-48]
    call f_GDLevelSelector__uset_positions ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp-24]
    call f_GDLevelSelector__uset_total ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp-32]
    call f_GDLevelSelector__uset_unlocked ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp-48]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    sub rax, 3
    movsxd rax, eax
    push rax
    call f_GDLevelSelector__uset_slots ; jsig II>I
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
    push qword [rbp+56]
    push qword [rbp-40]
    call f_GDLevelSelector__uset_showStars ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push 1
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
    push 0
    push qword [rbp-16]
    call f_GDWorldImage__s_load_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-56]
    push rax
    call f_GDLevelSelector__uset_atlas ; jsig II>I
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
f_GDLevelSelector__new_5: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDLevelSelector__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDLevelSelector
    push jsize_GDLevelSelector
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+48]
    push qword [rbp+40]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDLevelSelector__init_5 ; jsig IIIIII>I
    add rsp, 48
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
f_GDLevelSelector__m_setStars_1__pA__xAnyA: ; jsig II>I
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
    call f_GDLevelSelector__uset_stars ; jsig II>I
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
f_GDLevelSelector__m_goToLevel_1__pI: ; jsig II>I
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
    call f_GDLevelSelector__uget_slots ; jsig I>I
    add rsp, 8
    test rax, rax
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+24]
    push 0
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDLevelSelector__uget_total ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    call f_GDLevelSelector__uget_slots ; jsig I>I
    add rsp, 8
    push rax
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    call f_GDLevelSelector__uset_page ; jsig II>I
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
f_GDLevelSelector__m_click_2__pII: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    xor eax, eax
    mov [rbp-32], rax
    mov rax, 1
    mov [rbp-40], rax
.L1:
    cmp qword [rbp-40], 0
    jnz .L3
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    mov [rbp-32], rax
.L3:
    mov qword [rbp-40], 0
    push qword [rbp-8]
    mov rax, [rbp-32]
    push rax
    push qword [rbp+32]
    call f_GDLevelSelector__uget_slots ; jsig I>I
    add rsp, 8
    add rax, 2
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
    jnz .L4
    jmp .L2
.L4:
    mov rax, [rbp-16]
    push rax
    push qword [rbp+32]
    call f_GDLevelSelector__uget_positions ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-32]
    imul rax, rax, 2
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-48], rax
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
    push qword [rbp+32]
    call f_GDLevelSelector__uget_positions ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-32]
    imul rax, rax, 2
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-56], rax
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
    mov rax, [rbp-32]
    push rax
    push qword [rbp+32]
    call f_GDLevelSelector__uget_slots ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L7
    mov rax, 96
    jmp .L8
.L7:
    mov rax, 64
.L8:
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    cmp qword [rbp-48], 0
    jl .L10
    cmp qword [rbp-56], 0
    jl .L10
    mov rax, [rbp-48]
    cmp rax, [rbp-64]
    jge .L10
    mov rax, [rbp-56]
    cmp rax, [rbp-64]
    jl .L9
.L10:
    jmp .L1
.L9:
    push qword [rbp-8]
    mov rax, [rbp-32]
    push rax
    push qword [rbp+32]
    call f_GDLevelSelector__uget_slots ; jsig I>I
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
    jz .L11
    push qword [rbp+32]
    push 0
    push qword [rbp+32]
    call f_GDLevelSelector__uget_page ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDLevelSelector__uset_page ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    jmp .L12
.L11:
    push qword [rbp-8]
    mov rax, [rbp-32]
    push rax
    push qword [rbp+32]
    call f_GDLevelSelector__uget_slots ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDLevelSelector__uget_page ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    call f_GDLevelSelector__uget_slots ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    call f_GDLevelSelector__uget_total ; jsig I>I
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
    jz .L14
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDLevelSelector__uget_page ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    call f_GDLevelSelector__uset_page ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
.L14:
    jmp .L15
.L13:
    push qword [rbp+32]
    call f_GDLevelSelector__uget_page ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDLevelSelector__uget_slots ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    add rax, [rbp-32]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    mov rax, [rbp-72]
    push rax
    push qword [rbp+32]
    call f_GDLevelSelector__uget_unlocked ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jg .L17
    mov rax, [rbp-72]
    push rax
    push qword [rbp+32]
    call f_GDLevelSelector__uget_total ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jg .L17
    mov eax, 1
    jmp .L18
.L17:
    xor eax, eax
.L18:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp+32]
    push qword [rbp-72]
    call f_GDLevelSelector__uset_chosen ; jsig II>I
    add rsp, 16
.L16:
.L15:
.L12:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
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
f_GDLevelSelector__m_region_6__pOIIIII__xGraphics_int_int_int_int_int: ; jsig IIIIIII>I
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
    push qword [rbp-16]
    push qword [rbp+64]
    call f_GDLevelSelector__uget_atlas ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push 10
    call f_jirem ; jsig II>I
    add rsp, 16
    imul rax, rax, 96
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    push 10
    call f_jidiv ; jsig II>I
    add rsp, 16
    imul rax, rax, 96
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    push qword [rbp-40]
    push 0
    push qword [rbp-48]
    push qword [rbp-56]
    call f_Graphics__sget_TOP ; jsig >I
    push rax
    call f_Graphics__sget_LEFT ; jsig >I
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jm_drawRegion_9__hOIIIIIIII ; jsig IIIIIIIIII>I
    add rsp, 80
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
f_GDLevelSelector__m_paint_3__pOII__xGraphics_int_int: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    xor eax, eax
    mov [rbp-40], rax
    mov rax, 1
    mov [rbp-48], rax
.L1:
    cmp qword [rbp-48], 0
    jnz .L3
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
.L3:
    mov qword [rbp-48], 0
    push qword [rbp-8]
    mov rax, [rbp-40]
    push rax
    push qword [rbp+40]
    call f_GDLevelSelector__uget_slots ; jsig I>I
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
    push qword [rbp+40]
    call f_GDLevelSelector__uget_page ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDLevelSelector__uget_slots ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    add rax, [rbp-40]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    mov rax, [rbp-56]
    push rax
    push qword [rbp+40]
    call f_GDLevelSelector__uget_total ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDLevelSelector__uget_positions ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 2
    imul rax, [rbp-40]
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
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
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDLevelSelector__uget_positions ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 2
    imul rax, [rbp-40]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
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
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
    push qword [rbp+40]
    push qword [rbp-16]
    mov rax, [rbp-56]
    push rax
    push qword [rbp+40]
    call f_GDLevelSelector__uget_unlocked ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jg .L8
    mov rax, [rbp-56]
    jmp .L9
.L8:
    xor eax, eax
.L9:
    push rax
    push 96
    push 96
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jm_region_6__hOIIIII__xGraphics_int_int_int_int_int__of_org_dallbinary_dgame_dlayer_dGDLevelSelector ; jsig IIIIIII>I
    add rsp, 56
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
    push qword [rbp+40]
    call f_GDLevelSelector__uget_showStars ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    mov rax, [rbp-56]
    push rax
    push qword [rbp+40]
    call f_GDLevelSelector__uget_stars ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jg .L12
    push qword [rbp+40]
    call f_GDLevelSelector__uget_stars ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-56]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Number
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp+40]
    call f_GDLevelSelector__uget_stars ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-56]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_Number ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_intValue_0 ; jsig I>I
    add rsp, 8
    jmp .L13
.L12:
    xor eax, eax
.L13:
    mov [rbp-80], rax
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
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDLevelSelector__uget_total ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    push 0
    push 3
    push qword [rbp-80]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push 91
    push 35
    mov rax, [rbp-64]
    add rax, 2
    movsxd rax, eax
    push rax
    mov rax, [rbp-72]
    add rax, 98
    movsxd rax, eax
    push rax
    call f_jm_region_6__hOIIIII__xGraphics_int_int_int_int_int__of_org_dallbinary_dgame_dlayer_dGDLevelSelector ; jsig IIIIIII>I
    add rsp, 56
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
.L11:
    jmp .L1
.L2:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDLevelSelector__uget_total ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDLevelSelector__uget_slots ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDLevelSelector__uget_total ; jsig I>I
    add rsp, 8
    add rax, 7
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDLevelSelector__uget_page ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push 96
    push 40
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDLevelSelector__uget_positions ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDLevelSelector__uget_positions ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    sub rax, 2
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDLevelSelector__uget_positions ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDLevelSelector__uget_positions ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_region_6__hOIIIII__xGraphics_int_int_int_int_int__of_org_dallbinary_dgame_dlayer_dGDLevelSelector ; jsig IIIIIII>I
    add rsp, 56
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
    mov [rbp-40], rax
    mov rax, 1
    mov [rbp-48], rax
.L18:
    cmp qword [rbp-48], 0
    jnz .L20
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
.L20:
    mov qword [rbp-48], 0
    cmp qword [rbp-40], 2
    jl .L21
    jmp .L19
.L21:
    mov rax, 2
    push rax
    push qword [rbp+40]
    call f_GDLevelSelector__uget_slots ; jsig I>I
    add rsp, 8
    add rax, [rbp-40]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDLevelSelector__uget_total ; jsig I>I
    add rsp, 8
    add rax, 5
    movsxd rax, eax
    add rax, [rbp-40]
    movsxd rax, eax
    push rax
    push 64
    push 64
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDLevelSelector__uget_positions ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDLevelSelector__uget_positions ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_region_6__hOIIIII__xGraphics_int_int_int_int_int__of_org_dallbinary_dgame_dlayer_dGDLevelSelector ; jsig IIIIIII>I
    add rsp, 56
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
    jmp .L18
.L19:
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

