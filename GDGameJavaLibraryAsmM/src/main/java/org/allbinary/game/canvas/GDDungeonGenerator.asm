; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDDungeonGenerator extends Object
; jfield GDDungeonGenerator random width height tiles rooms steps restarts
; jreflect GDDungeonGenerator random:18:Random width:16:int height:16:int tiles:16:int[] rooms:16:ArrayList steps:0:int restarts:0:int
; jprim GDDungeonGenerator width height steps restarts
; jfref GDDungeonGenerator random:Random tiles:int[] rooms:ArrayList
section .data
g_GDDungeonGenerator__sinit: dq 0
g_GDDungeonGenerator__sv_CORRIDOR: dq 0
section .text
f_GDDungeonGenerator__sget_CORRIDOR: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDDungeonGenerator__clinit ; jsig >I
    mov rax, [g_GDDungeonGenerator__sv_CORRIDOR]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDungeonGenerator__sset_CORRIDOR: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDDungeonGenerator__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDDungeonGenerator__sv_CORRIDOR], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDDungeonGenerator__sv_FLOOR: dq 0
section .text
f_GDDungeonGenerator__sget_FLOOR: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDDungeonGenerator__clinit ; jsig >I
    mov rax, [g_GDDungeonGenerator__sv_FLOOR]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDungeonGenerator__sset_FLOOR: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDDungeonGenerator__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDDungeonGenerator__sv_FLOOR], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDDungeonGenerator__sv_MAX_CELLS: dq 0
section .text
f_GDDungeonGenerator__sget_MAX_CELLS: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDDungeonGenerator__clinit ; jsig >I
    mov rax, [g_GDDungeonGenerator__sv_MAX_CELLS]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDungeonGenerator__sset_MAX_CELLS: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDDungeonGenerator__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDDungeonGenerator__sv_MAX_CELLS], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDungeonGenerator__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDDungeonGenerator__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDDungeonGenerator__sinit], 1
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
    mov qword [g_GDDungeonGenerator__sv_CORRIDOR], -1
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
    mov qword [g_GDDungeonGenerator__sv_FLOOR], -2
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
    mov qword [g_GDDungeonGenerator__sv_MAX_CELLS], 65536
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
f_GDDungeonGenerator__initFields: ; jsig I>I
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
    call f_GDDungeonGenerator__uset_rooms ; jsig II>I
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
; jstr 810a2bafd3e0fe07e252 20 73 110 118 97 108 105 100 32 100 117 110 103 101 111 110 32 103 114 105 100
f_GDDungeonGenerator__init_3: ; jsig IIII>I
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
    call f_GDDungeonGenerator__initFields ; jsig I>I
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
    cmp qword [rbp-16], 3
    jl .L6
    cmp qword [rbp-24], 3
    jl .L6
    mov rax, [rbp-16]
    push rax
    call f_GDDungeonGenerator__sget_MAX_CELLS ; jsig >I
    push rax
    push qword [rbp-24]
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jle .L4
.L6:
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
    lea rax, [jlso_810a2bafd3e0fe07e252]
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
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
    jmp .L8
.L3:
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
    push qword [rbp-16]
    call f_GDDungeonGenerator__uset_width ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-24]
    call f_GDDungeonGenerator__uset_height ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    mov rax, [rbp-16]
    imul rax, [rbp-24]
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDungeonGenerator__uset_tiles ; jsig II>I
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
    push qword [rbp+40]
    push qword [rbp-32]
    call f_GDDungeonGenerator__uset_random ; jsig II>I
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
f_GDDungeonGenerator__new_3: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDDungeonGenerator__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDDungeonGenerator
    push jsize_GDDungeonGenerator
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDDungeonGenerator__init_3 ; jsig IIII>I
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
f_GDDungeonGenerator__m_range_2__pII: ; jsig III>I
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
    mov rax, [rbp-16]
    push rax
    push qword [rbp+32]
    call f_GDDungeonGenerator__uget_random ; jsig I>I
    add rsp, 8
    push rax
    push 1
    mov rax, [rbp-24]
    sub rax, [rbp-16]
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_nextInt_1__hI ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDungeonGenerator__m_free_4__pIIII: ; jsig IIIII>I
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
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    mov rax, [rbp-24]
    sub rax, 1
    movsxd rax, eax
    mov [rbp-48], rax
    mov rax, 1
    mov [rbp-56], rax
.L1:
    cmp qword [rbp-56], 0
    jnz .L3
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    mov [rbp-48], rax
.L3:
    mov qword [rbp-56], 0
    mov rax, [rbp-24]
    add rax, [rbp-40]
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-48]
    cmp rax, rcx
    jle .L4
    jmp .L2
.L4:
    mov rax, [rbp-16]
    sub rax, 1
    movsxd rax, eax
    mov [rbp-64], rax
    mov rax, 1
    mov [rbp-72], rax
.L5:
    cmp qword [rbp-72], 0
    jnz .L7
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    mov [rbp-64], rax
.L7:
    mov qword [rbp-72], 0
    mov rax, [rbp-16]
    add rax, [rbp-32]
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-64]
    cmp rax, rcx
    jle .L8
    jmp .L6
.L8:
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDDungeonGenerator__uget_tiles ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-48]
    push rax
    push qword [rbp+48]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    add rax, [rbp-64]
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    test rax, rax
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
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
    jmp .L5
.L6:
    jmp .L1
.L2:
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
f_GDDungeonGenerator__m_rooms_9__pIIIIIIIZI: ; jsig IIIIIIIIII>I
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
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+88]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    sub rax, 2
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jg .L4
    mov rax, [rbp-40]
    push rax
    push qword [rbp+88]
    call f_GDDungeonGenerator__uget_height ; jsig I>I
    add rsp, 8
    sub rax, 2
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jle .L2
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
    xor eax, eax
    mov [rbp-88], rax
    mov rax, 1
    mov [rbp-96], rax
.L5:
    cmp qword [rbp-96], 0
    jnz .L7
    mov rax, [rbp-88]
    add rax, 1
    movsxd rax, eax
    mov [rbp-88], rax
.L7:
    mov qword [rbp-96], 0
    push qword [rbp-8]
    mov rax, [rbp-88]
    cmp rax, [rbp-56]
    jge .L9
    push qword [rbp+88]
    call f_GDDungeonGenerator__uget_rooms ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-16]
    jge .L9
    mov eax, 1
    jmp .L10
.L9:
    xor eax, eax
.L10:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L8
    jmp .L6
.L8:
    push qword [rbp+88]
    push 1
    push qword [rbp-24]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+88]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    sub rax, 2
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_range_2__hII__xint_int__of_org_dallbinary_dgame_dcanvas_dGDDungeonGenerator ; jsig III>I
    add rsp, 24
    mov [rbp-104], rax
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
    push qword [rbp+88]
    push 1
    push qword [rbp-40]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+88]
    call f_GDDungeonGenerator__uget_height ; jsig I>I
    add rsp, 8
    sub rax, 2
    movsxd rax, eax
    push rax
    push qword [rbp-48]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_range_2__hII__xint_int__of_org_dallbinary_dgame_dcanvas_dGDDungeonGenerator ; jsig III>I
    add rsp, 24
    mov [rbp-112], rax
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
    push qword [rbp+88]
    push 1
    push qword [rbp+88]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    sub rax, [rbp-104]
    movsxd rax, eax
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_range_2__hII__xint_int__of_org_dallbinary_dgame_dcanvas_dGDDungeonGenerator ; jsig III>I
    add rsp, 24
    mov [rbp-120], rax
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
    push qword [rbp+88]
    push 1
    push qword [rbp+88]
    call f_GDDungeonGenerator__uget_height ; jsig I>I
    add rsp, 8
    sub rax, [rbp-112]
    movsxd rax, eax
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_range_2__hII__xint_int__of_org_dallbinary_dgame_dcanvas_dGDDungeonGenerator ; jsig III>I
    add rsp, 24
    mov [rbp-128], rax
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
    push qword [rbp-8]
    push qword [rbp+88]
    push qword [rbp-120]
    push qword [rbp-128]
    push qword [rbp-104]
    push qword [rbp-112]
    call f_jm_free_4__hIIII__xint_int_int_int__of_org_dallbinary_dgame_dcanvas_dGDDungeonGenerator ; jsig IIIII>I
    add rsp, 40
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L15
    jmp .L5
    jmp .L16
.L15:
    cmp qword [g_jexc], 0
    je .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
.L16:
    push qword [rbp+88]
    call f_GDDungeonGenerator__uget_rooms ; jsig I>I
    add rsp, 8
    push rax
    push 4
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-136], rax
    mov rax, [rbp-120]
    mov rcx, [rbp-136]
    mov rcx, [rcx*8+8]
    mov [rcx*8+0], rax
    mov rax, [rbp-128]
    mov rcx, [rbp-136]
    mov rcx, [rcx*8+8]
    mov [rcx*8+8], rax
    mov rax, [rbp-104]
    mov rcx, [rbp-136]
    mov rcx, [rcx*8+8]
    mov [rcx*8+16], rax
    mov rax, [rbp-112]
    mov rcx, [rbp-136]
    mov rcx, [rcx*8+8]
    mov [rcx*8+24], rax
    mov rax, [rbp-136]
    push rax
    call f_jm_add_1__hA__xintA ; jsig II>I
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
    mov rax, [rbp-128]
    mov [rbp-136], rax
    mov rax, 1
    mov [rbp-144], rax
.L19:
    cmp qword [rbp-144], 0
    jnz .L21
    mov rax, [rbp-136]
    add rax, 1
    movsxd rax, eax
    mov [rbp-136], rax
.L21:
    mov qword [rbp-144], 0
    mov rax, [rbp-128]
    add rax, [rbp-112]
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-136]
    cmp rax, rcx
    jl .L22
    jmp .L20
.L22:
    mov rax, [rbp-120]
    mov [rbp-152], rax
    mov rax, 1
    mov [rbp-160], rax
.L23:
    cmp qword [rbp-160], 0
    jnz .L25
    mov rax, [rbp-152]
    add rax, 1
    movsxd rax, eax
    mov [rbp-152], rax
.L25:
    mov qword [rbp-160], 0
    mov rax, [rbp-120]
    add rax, [rbp-104]
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-152]
    cmp rax, rcx
    jl .L26
    jmp .L24
.L26:
    push qword [rbp+88]
    call f_GDDungeonGenerator__uget_tiles ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-136]
    push rax
    push qword [rbp+88]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    add rax, [rbp-152]
    movsxd rax, eax
    push rax
    push qword [rbp+88]
    call f_GDDungeonGenerator__uget_rooms ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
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
    jmp .L23
.L24:
    jmp .L19
.L20:
    jmp .L5
.L6:
    cmp qword [g_jexc], 0
    je .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L28:
    push qword [rbp+88]
    call f_GDDungeonGenerator__uget_rooms ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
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
    cmp qword [rbp-88], 2
    jge .L30
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L30:
    mov rax, 1
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L31:
    cmp qword [rbp-104], 0
    jnz .L33
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L33:
    mov qword [rbp-104], 0
    mov rax, [rbp-96]
    cmp rax, [rbp-88]
    jl .L34
    jmp .L32
.L34:
    push qword [rbp+88]
    mov rax, [rbp-96]
    sub rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-96]
    push qword [rbp-64]
    call f_jm_join_3__hIII__xint_int_int__of_org_dallbinary_dgame_dcanvas_dGDDungeonGenerator ; jsig IIII>I
    add rsp, 32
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
    jmp .L31
.L32:
    cmp qword [rbp-72], 0
    jz .L36
    cmp qword [rbp-88], 2
    jle .L36
    push qword [rbp+88]
    mov rax, [rbp-88]
    sub rax, 1
    movsxd rax, eax
    push rax
    push 0
    push qword [rbp-64]
    call f_jm_join_3__hIII__xint_int_int__of_org_dallbinary_dgame_dcanvas_dGDDungeonGenerator ; jsig IIII>I
    add rsp, 32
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
    xor eax, eax
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L38:
    cmp qword [rbp-104], 0
    jnz .L40
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L40:
    mov qword [rbp-104], 0
    mov rax, [rbp-96]
    cmp rax, [rbp-80]
    jl .L41
    jmp .L39
.L41:
    push qword [rbp+88]
    call f_GDDungeonGenerator__uget_random ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    call f_jm_nextInt_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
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
    push qword [rbp+88]
    push qword [rbp-112]
    mov rax, [rbp-112]
    push rax
    push qword [rbp+88]
    push 1
    mov rax, [rbp-88]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_range_2__hII__xint_int__of_org_dallbinary_dgame_dcanvas_dGDDungeonGenerator ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-88]
    call f_jirem ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-64]
    call f_jm_join_3__hIII__xint_int_int__of_org_dallbinary_dgame_dcanvas_dGDDungeonGenerator ; jsig IIII>I
    add rsp, 32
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
    jmp .L38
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
f_GDDungeonGenerator__m_join_3__pIII: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_rooms ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hI ; jsig II>I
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
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_rooms ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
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
    push qword [rbp-40]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-40]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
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
    push qword [rbp-40]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-40]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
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
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-48]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-48]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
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
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp-48]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-48]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-80], rax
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
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_random ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_nextBoolean_0 ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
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
    push 1
    push qword [rbp-32]
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_height ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
.L8:
    mov rax, [rbp-56]
    cmp rax, [rbp-72]
    jne .L10
    mov rax, [rbp-64]
    cmp rax, [rbp-80]
    jne .L10
    jmp .L9
.L10:
    mov rax, [rbp-56]
    cmp rax, [rbp-72]
    je .L11
    cmp qword [rbp-88], 0
    jnz .L12
    mov rax, [rbp-64]
    cmp rax, [rbp-80]
    jne .L11
.L12:
    mov rax, [rbp-56]
    cmp rax, [rbp-72]
    jge .L13
    mov rax, 1
    jmp .L14
.L13:
    mov rax, -1
.L14:
    mov rcx, rax
    mov rax, [rbp-56]
    add rax, rcx
    movsxd rax, eax
    mov [rbp-56], rax
    jmp .L15
.L11:
    mov rax, [rbp-64]
    cmp rax, [rbp-80]
    jge .L16
    mov rax, 1
    jmp .L17
.L16:
    mov rax, -1
.L17:
    mov rcx, rax
    mov rax, [rbp-64]
    add rax, rcx
    movsxd rax, eax
    mov [rbp-64], rax
.L15:
    push 1
    mov rax, [rbp-64]
    push rax
    push qword [rbp-96]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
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
    mov rax, 1
    mov [rbp-112], rax
.L19:
    cmp qword [rbp-112], 0
    jnz .L21
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    mov [rbp-104], rax
.L21:
    mov qword [rbp-112], 0
    push qword [rbp-8]
    mov rax, [rbp-104]
    push rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_height ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    mov rax, [rbp-64]
    push rax
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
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
    jnz .L22
    jmp .L20
.L22:
    push 1
    mov rax, [rbp-56]
    push rax
    push qword [rbp-96]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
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
    mov rax, 1
    mov [rbp-128], rax
.L24:
    cmp qword [rbp-128], 0
    jnz .L26
    mov rax, [rbp-120]
    add rax, 1
    movsxd rax, eax
    mov [rbp-120], rax
.L26:
    mov qword [rbp-128], 0
    push qword [rbp-8]
    mov rax, [rbp-120]
    push rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    mov rax, [rbp-56]
    push rax
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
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
    jnz .L27
    jmp .L25
.L27:
    mov rax, [rbp-104]
    push rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    add rax, [rbp-120]
    movsxd rax, eax
    mov [rbp-136], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_tiles ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-136]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L28
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_tiles ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-136]
    call f_GDDungeonGenerator__sget_CORRIDOR ; jsig >I
    push rax
    call f_jr_aset ; jsig III>I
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
.L28:
    cmp qword [g_jexc], 0
    je .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L31:
.L30:
    jmp .L24
.L25:
    cmp qword [g_jexc], 0
    je .L32
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L32:
    jmp .L19
.L20:
    cmp qword [g_jexc], 0
    je .L33
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L33:
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_steps ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    call f_GDDungeonGenerator__uset_steps ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    jmp .L8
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
f_GDDungeonGenerator__m_cave_3__pDII: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 288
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
    push 1
    push qword [rbp-32]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
    push qword [rbp-8]
    mov rax, [rbp-40]
    push rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_height ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    sub rax, 1
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setg al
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
    jmp .L2
.L1:
    cmp qword [g_jexc], 0
    je .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
.L2:
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 2
    imul rax, [rbp-40]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_height ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 2
    imul rax, [rbp-40]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_tiles ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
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
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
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
    call f_GDDungeonGenerator__uget_tiles ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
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
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_tiles ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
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
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_height ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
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
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
    mov rax, [rbp-72]
    mov [rbp-80], rax
    push qword [rbp-56]
    push 0
    push qword [rbp-80]
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    push qword [rbp-80]
    push 1
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    mov rax, 1
    mov [rbp-88], rax
    xor eax, eax
    mov [rbp-96], rax
    xor eax, eax
    mov [rbp-104], rax
    push 4
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    mov rax, 1
    mov rcx, [rbp-112]
    mov rcx, [rcx*8+8]
    mov [rcx*8+0], rax
    mov rax, -1
    mov rcx, [rbp-112]
    mov rcx, [rcx*8+8]
    mov [rcx*8+8], rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-112]
    mov rcx, [rcx*8+8]
    mov [rcx*8+16], rax
    xor eax, eax
    push rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov rcx, [rbp-112]
    mov rcx, [rcx*8+8]
    mov [rcx*8+24], rax
    mov rax, [rbp-112]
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
    push 1
    push qword [rbp-24]
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_height ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    call f_jr_lmark ; jsig >I
    mov [rbp-128], rax
.L11:
    push qword [rbp-128]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    mov rax, [rbp-96]
    cmp rax, [rbp-48]
    jge .L14
    cmp qword [rbp-88], 0
    jg .L13
.L14:
    jmp .L12
.L13:
    mov rax, [rbp-120]
    imul rax, rax, 4
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-104]
    cmp rax, rcx
    jl .L15
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_random ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    call f_jm_nextInt_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-136], rax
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
    lea rax, [rbp-80]
    push rax
    push qword [rbp-56]
    push qword [rbp-136]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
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
    push qword [rbp-56]
    push qword [rbp-136]
    push qword [rbp-56]
    lea rax, [rbp-88]
    push rax
    call f_jr_predec ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aset ; jsig III>I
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
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_tiles ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    test rax, rax
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L19
    jmp .L11
    jmp .L20
.L19:
    cmp qword [g_jexc], 0
    je .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L21:
.L20:
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_restarts ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    call f_GDDungeonGenerator__uset_restarts ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
.L15:
    mov rax, [rbp-96]
    mov [rbp-136], rax
    push qword [rbp-80]
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    push rax
    call f_jirem ; jsig II>I
    add rsp, 16
    mov [rbp-144], rax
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
    push qword [rbp-80]
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    push rax
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov [rbp-152], rax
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
    mov [rbp-160], rax
    push qword [rbp-40]
    mov rax, [rbp-152]
    push rax
    push qword [rbp-120]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-168], rax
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
    call f_jr_lmark ; jsig >I
    mov [rbp-176], rax
    mov rax, 1
    mov [rbp-184], rax
.L25:
    push qword [rbp-176]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-184], 0
    jnz .L27
    mov rax, [rbp-168]
    add rax, 1
    movsxd rax, eax
    mov [rbp-168], rax
.L27:
    mov qword [rbp-184], 0
    push qword [rbp-8]
    mov rax, [rbp-168]
    push rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_height ; jsig I>I
    add rsp, 8
    sub rax, [rbp-40]
    movsxd rax, eax
    push rax
    mov rax, [rbp-152]
    push rax
    mov rax, [rbp-120]
    add rax, 1
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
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
    jnz .L28
    jmp .L26
.L28:
    call f_jr_lmark ; jsig >I
    mov [rbp-192], rax
    push qword [rbp-40]
    mov rax, [rbp-144]
    push rax
    push qword [rbp-120]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-200], rax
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
    call f_jr_lmark ; jsig >I
    mov [rbp-208], rax
    mov rax, 1
    mov [rbp-216], rax
.L30:
    push qword [rbp-208]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-216], 0
    jnz .L32
    mov rax, [rbp-200]
    add rax, 1
    movsxd rax, eax
    mov [rbp-200], rax
.L32:
    mov qword [rbp-216], 0
    push qword [rbp-8]
    mov rax, [rbp-200]
    push rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    sub rax, [rbp-40]
    movsxd rax, eax
    push rax
    mov rax, [rbp-144]
    push rax
    mov rax, [rbp-120]
    add rax, 1
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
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
    jnz .L33
    jmp .L31
.L33:
    mov rax, [rbp-168]
    push rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    add rax, [rbp-200]
    movsxd rax, eax
    mov [rbp-224], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_tiles ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-224]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    test rax, rax
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
    jmp .L30
    jmp .L35
.L34:
    cmp qword [g_jexc], 0
    je .L36
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L36:
.L35:
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_tiles ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-224]
    call f_GDDungeonGenerator__sget_FLOOR ; jsig >I
    push rax
    call f_jr_aset ; jsig III>I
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
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-232], rax
    mov rax, [rbp-112]
    mov [rbp-240], rax
    push qword [rbp-240]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    xor eax, eax
    mov [rbp-248], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-256], rax
.L39:
    push qword [rbp-256]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    mov rax, [rbp-248]
    push rax
    push qword [rbp-240]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L41
    jmp .L40
.L41:
    push qword [rbp-240]
    push qword [rbp-248]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-264], rax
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
    inc qword [rbp-248]
    mov rax, [rbp-224]
    add rax, [rbp-264]
    movsxd rax, eax
    mov [rbp-272], rax
    push qword [rbp-272]
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    push rax
    call f_jirem ; jsig II>I
    add rsp, 16
    mov [rbp-280], rax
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
    push qword [rbp-272]
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    push rax
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov [rbp-288], rax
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
    push qword [rbp-8]
    push qword [rbp-64]
    push qword [rbp-272]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L46
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_tiles ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-272]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    test rax, rax
    jne .L46
    mov rax, [rbp-280]
    cmp rax, [rbp-40]
    jl .L46
    mov rax, [rbp-280]
    push rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    sub rax, [rbp-40]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L46
    mov rax, [rbp-288]
    cmp rax, [rbp-40]
    jl .L46
    mov rax, [rbp-288]
    push rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_height ; jsig I>I
    add rsp, 8
    sub rax, [rbp-40]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L46
    mov eax, 1
    jmp .L47
.L46:
    xor eax, eax
.L47:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L45
    push qword [rbp-56]
    lea rax, [rbp-88]
    push rax
    call f_jr_postinc ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-272]
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    push qword [rbp-64]
    push qword [rbp-272]
    push 1
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    jmp .L50
.L45:
    cmp qword [g_jexc], 0
    je .L51
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L51:
.L50:
    jmp .L39
.L40:
    push qword [rbp-232]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L52
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L52:
    jmp .L30
.L31:
    push qword [rbp-192]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L53
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L53:
    jmp .L25
.L26:
    push qword [rbp-160]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L54
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L54:
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_steps ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    call f_GDDungeonGenerator__uset_steps ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, [rbp-136]
    cmp rax, [rbp-96]
    jne .L55
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    jmp .L56
.L55:
    xor eax, eax
.L56:
    mov [rbp-104], rax
    mov rax, [rbp-80]
    push rax
    push qword [rbp-112]
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_random ; jsig I>I
    add rsp, 8
    push rax
    push 4
    call f_jm_nextInt_1__hI ; jsig II>I
    add rsp, 16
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
    jz .L57
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L57:
    push qword [rbp-8]
    push qword [rbp-160]
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    push rax
    call f_jirem ; jsig II>I
    add rsp, 16
    cmp rax, [rbp-40]
    jl .L61
    push qword [rbp-160]
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    push rax
    call f_jirem ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    sub rax, [rbp-40]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L61
    push qword [rbp-160]
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    push rax
    call f_jidiv ; jsig II>I
    add rsp, 16
    cmp rax, [rbp-40]
    jl .L61
    push qword [rbp-160]
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    push rax
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_height ; jsig I>I
    add rsp, 8
    sub rax, [rbp-40]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L59
.L61:
    mov eax, 1
    jmp .L60
.L59:
    xor eax, eax
.L60:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L58
    mov rax, [rbp-72]
    mov [rbp-80], rax
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDDungeonGenerator__uget_restarts ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    call f_GDDungeonGenerator__uset_restarts ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    jmp .L62
.L58:
    cmp qword [g_jexc], 0
    je .L63
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L64
.L63:
    mov rax, [rbp-160]
    mov [rbp-80], rax
.L64:
.L62:
    jmp .L11
.L12:
    push qword [rbp-128]
    call f_jr_lto ; jsig I>I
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
f_GDDungeonGenerator__m_neighbors_1__pI: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    xor eax, eax
    mov [rbp-24], rax
    mov rax, -1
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
    cmp qword [rbp-32], 1
    jle .L4
    jmp .L2
.L4:
    mov rax, -1
    mov [rbp-48], rax
    mov rax, 1
    mov [rbp-56], rax
.L5:
    cmp qword [rbp-56], 0
    jnz .L7
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    mov [rbp-48], rax
.L7:
    mov qword [rbp-56], 0
    cmp qword [rbp-48], 1
    jle .L8
    jmp .L6
.L8:
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    push rax
    call f_jirem ; jsig II>I
    add rsp, 16
    add rax, [rbp-48]
    movsxd rax, eax
    mov [rbp-64], rax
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
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    push rax
    call f_jidiv ; jsig II>I
    add rsp, 16
    add rax, [rbp-32]
    movsxd rax, eax
    mov [rbp-72], rax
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
    cmp qword [rbp-48], 0
    jne .L15
    cmp qword [rbp-32], 0
    je .L14
.L15:
    cmp qword [rbp-64], 0
    jl .L14
    cmp qword [rbp-72], 0
    jl .L14
    mov rax, [rbp-64]
    push rax
    push qword [rbp+24]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L14
    mov rax, [rbp-72]
    push rax
    push qword [rbp+24]
    call f_GDDungeonGenerator__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L12
.L14:
    mov eax, 1
    jmp .L13
.L12:
    xor eax, eax
.L13:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    jmp .L5
.L11:
    push qword [rbp+24]
    call f_GDDungeonGenerator__uget_tiles ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-72]
    push rax
    push qword [rbp+24]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    add rax, [rbp-64]
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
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
    cmp qword [rbp-80], 0
    je .L17
    mov rax, [rbp-24]
    add rax, 1
    movsxd rax, eax
    mov [rbp-24], rax
.L17:
    jmp .L5
.L6:
    jmp .L1
.L2:
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDungeonGenerator__m_entrance_1__pI: ; jsig II>I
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
    call f_GDDungeonGenerator__uget_tiles ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_GDDungeonGenerator__sget_CORRIDOR ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L1
    push qword [rbp+24]
    call f_GDDungeonGenerator__uget_tiles ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-16]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    test rax, rax
    jg .L3
    push qword [rbp+24]
    call f_GDDungeonGenerator__uget_tiles ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-16]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    test rax, rax
    jg .L3
    push qword [rbp+24]
    call f_GDDungeonGenerator__uget_tiles ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-16]
    push rax
    push qword [rbp+24]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    test rax, rax
    jg .L3
    push qword [rbp+24]
    call f_GDDungeonGenerator__uget_tiles ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-16]
    push rax
    push qword [rbp+24]
    call f_GDDungeonGenerator__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    test rax, rax
    jle .L1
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
; jstr 228ba5e0f938357f38f5 3 121 101 115
; jstr 9ca960a7ebf9165bd54f 4 116 114 117 101
; jstr e4390eb627e0ef7a50aa 1 49
f_GDDungeonGenerator__s_enabled_1__pS: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDDungeonGenerator__clinit ; jsig >I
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
    lea rax, [jlso_9ca960a7ebf9165bd54f]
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
; jstr e695710faefc242f3e84 29 95 95 68 117 110 103 101 111 110 71 101 110 101 114 97 116 111 114 46 83 116 101 112 115 84 97 107 101 110
; jstr a5c6fbc82a003997dba0 33 95 95 68 117 110 103 101 111 110 71 101 110 101 114 97 116 111 114 46 87 97 108 107 101 114 82 101 115 116 97 114 116 115
; jstr 8153de6d21b9ac9ebf5e 10 90 111 111 109 84 97 114 103 101 116
; jstr c0414877b92afd3f19dd 25 95 95 68 117 110 103 101 111 110 71 101 110 101 114 97 116 111 114 46 82 111 111 109 73 68
; jstr 4babe4d6ffcf0907220f 28 95 95 68 117 110 103 101 111 110 71 101 110 101 114 97 116 111 114 46 82 111 111 109 87 105 100 116 104
; jstr 4eaff424f8327acb9d0e 29 95 95 68 117 110 103 101 111 110 71 101 110 101 114 97 116 111 114 46 82 111 111 109 72 101 105 103 104 116
; jstr d05f1742d2e69802c361 26 95 95 68 117 110 103 101 111 110 71 101 110 101 114 97 116 111 114 46 86 105 115 105 116 101 100
; jstr 6f40ac6803658a64d10d 33 95 95 68 117 110 103 101 111 110 71 101 110 101 114 97 116 111 114 46 73 115 82 111 111 109 69 110 116 114 97 110 99 101
; jstr c3f18107abcec2f6d7a9 28 95 95 68 117 110 103 101 111 110 71 101 110 101 114 97 116 111 114 46 78 101 105 103 104 98 111 114 115
f_GDDungeonGenerator__s_generate_4__pOZOO: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 184
    call f_GDDungeonGenerator__clinit ; jsig >I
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
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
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
    push qword [rbp-16]
    push 2
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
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
    push qword [rbp-16]
    push 3
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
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
    jle .L7
    cmp qword [rbp-56], 3
    jl .L7
    cmp qword [rbp-64], 3
    jl .L7
    mov rax, [rbp-56]
    push rax
    call f_GDDungeonGenerator__sget_MAX_CELLS ; jsig >I
    push rax
    push qword [rbp-64]
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jg .L7
    mov rax, [rbp-48]
    push rax
    call f_Integer__sget_MAX_VALUE ; jsig >I
    push rax
    push qword [rbp-56]
    push qword [rbp-64]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jle .L5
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L8
.L4:
    cmp qword [g_jexc], 0
    je .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
.L8:
    push qword [rbp-56]
    push qword [rbp-64]
    push qword [rbp-16]
    call f_jgetf_state__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_instanceRandom__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDungeonGenerator__new_3 ; jsig III>I
    add rsp, 24
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp-16]
    cmp qword [rbp-24], 0
    jz .L11
    mov rax, 6
    jmp .L12
.L11:
    mov rax, 8
.L12:
    push rax
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_unquote_1__hS__xString ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp-16]
    cmp qword [rbp-24], 0
    jz .L14
    mov rax, 11
    jmp .L15
.L14:
    mov rax, 19
.L15:
    push rax
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDDungeonGenerator__s_enabled_1__hS__xString ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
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
    push 5
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-96]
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
    push qword [rbp-16]
    cmp qword [rbp-24], 0
    jz .L18
    mov rax, 12
    jmp .L19
.L18:
    mov rax, 20
.L19:
    push rax
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-104]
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
    push qword [rbp-8]
    push qword [rbp-32]
    push qword [rbp-96]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L24
    cmp qword [rbp-24], 0
    jnz .L22
    push qword [rbp-32]
    push qword [rbp-16]
    push 6
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L22
.L24:
    mov eax, 1
    jmp .L23
.L22:
    xor eax, eax
.L23:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L25
.L21:
    cmp qword [g_jexc], 0
    je .L26
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L26:
.L25:
    cmp qword [rbp-24], 0
    jz .L27
    push qword [rbp-72]
    push qword [rbp-16]
    push 8
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push 9
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 10
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_cave_3__hDII__xdouble_int_int ; jsig IIII>I
    add rsp, 32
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
    jmp .L29
.L27:
    push qword [rbp-72]
    push qword [rbp-16]
    push 7
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 9
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 10
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 11
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 12
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 15
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 17
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 16
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDDungeonGenerator__s_enabled_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 18
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_rooms_9__hIIIIIIIZI__xint_int_int_int_int_int_int_boolean_int ; jsig IIIIIIIIII>I
    add rsp, 80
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
    push qword [rbp-16]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_scene__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_e695710faefc242f3e84]
    shr rax, 3
    push rax
    push qword [rbp-72]
    call f_jgetf_steps__of_org_dallbinary_dgame_dcanvas_dGDDungeonGenerator ; jsig I>I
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
    jz .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L31:
    push qword [rbp-16]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_scene__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_a5c6fbc82a003997dba0]
    shr rax, 3
    push rax
    push qword [rbp-72]
    call f_jgetf_restarts__of_org_dallbinary_dgame_dcanvas_dGDDungeonGenerator ; jsig I>I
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
    jz .L32
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L32:
    push qword [rbp-16]
    call f_jgetf_state__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-112]
    call f_jgetf_dungeonLayers__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_add_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
    push qword [rbp-112]
    push qword [rbp-80]
    mov rax, [rbp-56]
    imul rax, [rbp-48]
    movsxd rax, eax
    push rax
    push qword [rbp-16]
    call f_jgetf_util__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_SceneWindowWidth_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-64]
    imul rax, [rbp-48]
    movsxd rax, eax
    push rax
    push qword [rbp-16]
    call f_jgetf_util__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_SceneWindowHeight_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_centerWorldView_3__hSII__xString_int_int ; jsig IIII>I
    add rsp, 32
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
    push qword [rbp-16]
    push qword [rbp-16]
    call f_jgetf_scene__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_8153de6d21b9ac9ebf5e]
    shr rax, 3
    push rax
    call f_jm_numericVariable_2__hOS ; jsig III>I
    add rsp, 24
    mov [rbp-120], rax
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
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-120]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L37
    push qword [rbp-112]
    push qword [rbp-80]
    push qword [rbp-120]
    call f_jm_setCameraZoom_2__hSD__xString_double ; jsig III>I
    add rsp, 24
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
.L37:
    jmp .L39
.L34:
    cmp qword [g_jexc], 0
    je .L40
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L40:
.L39:
    call f_jr_lmark ; jsig >I
    mov [rbp-120], rax
    xor eax, eax
    mov [rbp-128], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-136], rax
    mov rax, 1
    mov [rbp-144], rax
.L41:
    push qword [rbp-136]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-144], 0
    jnz .L43
    mov rax, [rbp-128]
    add rax, 1
    movsxd rax, eax
    mov [rbp-128], rax
.L43:
    mov qword [rbp-144], 0
    push qword [rbp-8]
    mov rax, [rbp-128]
    push rax
    push qword [rbp-72]
    call f_jgetf_rooms__of_org_dallbinary_dgame_dcanvas_dGDDungeonGenerator ; jsig I>I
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
    jnz .L44
    jmp .L42
.L44:
    call f_jr_lmark ; jsig >I
    mov [rbp-152], rax
    push qword [rbp-72]
    call f_jgetf_rooms__of_org_dallbinary_dgame_dcanvas_dGDDungeonGenerator ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-32]
    push qword [rbp-96]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-40]
    push qword [rbp-96]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-80]
    mov rax, [rbp-48]
    push rax
    push qword [rbp-160]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-48]
    push rax
    push qword [rbp-160]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-48]
    push rax
    push qword [rbp-160]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-48]
    push rax
    push qword [rbp-160]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    call f_GDDungeonGenerator__s_place_8__hOOSSIIII ; jsig IIIIIIII>I
    add rsp, 64
    mov [rbp-168], rax
    push qword [rbp-168]
    call f_jr_lin ; jsig I>I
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
    push qword [rbp-112]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-168]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_c0414877b92afd3f19dd]
    shr rax, 3
    push rax
    mov rax, [rbp-128]
    add rax, 1
    movsxd rax, eax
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
    jz .L47
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L47:
    push qword [rbp-112]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-168]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_4babe4d6ffcf0907220f]
    shr rax, 3
    push rax
    push qword [rbp-160]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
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
    jz .L48
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L48:
    push qword [rbp-112]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-168]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_4eaff424f8327acb9d0e]
    shr rax, 3
    push rax
    push qword [rbp-160]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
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
    jz .L49
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L49:
    push qword [rbp-112]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-168]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_d05f1742d2e69802c361]
    shr rax, 3
    push rax
    push 1
    call f_Boolean__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_set_3__hOSO ; jsig IIII>I
    add rsp, 32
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
    push qword [rbp-152]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L41
.L42:
    push qword [rbp-120]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L51
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L51:
    call f_jr_lmark ; jsig >I
    mov [rbp-120], rax
    xor eax, eax
    mov [rbp-128], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-136], rax
    mov rax, 1
    mov [rbp-144], rax
.L52:
    push qword [rbp-136]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-144], 0
    jnz .L54
    mov rax, [rbp-128]
    add rax, 1
    movsxd rax, eax
    mov [rbp-128], rax
.L54:
    mov qword [rbp-144], 0
    push qword [rbp-8]
    mov rax, [rbp-128]
    push rax
    push qword [rbp-72]
    call f_jgetf_tiles__of_org_dallbinary_dgame_dcanvas_dGDDungeonGenerator ; jsig I>I
    add rsp, 8
    push rax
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
    jnz .L55
    jmp .L53
.L55:
    call f_jr_lmark ; jsig >I
    mov [rbp-152], rax
    push qword [rbp-72]
    call f_jgetf_tiles__of_org_dallbinary_dgame_dcanvas_dGDDungeonGenerator ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-160], rax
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
    cmp qword [rbp-160], 0
    jle .L57
    jmp .L52
.L57:
    xor eax, eax
    mov [rbp-168], rax
    push qword [rbp-168]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-176], rax
    push qword [rbp-8]
    mov rax, [rbp-160]
    push rax
    call f_GDDungeonGenerator__sget_FLOOR ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L58
    push qword [rbp-176]
    lea rax, [rbp-168]
    push rax
    push qword [rbp-96]
    call f_jr_lset ; jsig III>I
    add rsp, 24
    jmp .L59
.L58:
    cmp qword [g_jexc], 0
    je .L60
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L61
.L60:
    push qword [rbp-8]
    mov rax, [rbp-160]
    push rax
    call f_GDDungeonGenerator__sget_CORRIDOR ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L62
    push qword [rbp-176]
    lea rax, [rbp-168]
    push rax
    push qword [rbp-16]
    push 6
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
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
    jmp .L64
.L62:
    cmp qword [g_jexc], 0
    je .L65
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L66
.L65:
    push qword [rbp-8]
    push qword [rbp-32]
    push qword [rbp-104]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L68
    push qword [rbp-72]
    push qword [rbp-128]
    call f_jm_neighbors_1__hI__xint ; jsig II>I
    add rsp, 16
    test rax, rax
    je .L68
    mov eax, 1
    jmp .L69
.L68:
    xor eax, eax
.L69:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L67
    push qword [rbp-176]
    lea rax, [rbp-168]
    push rax
    push qword [rbp-104]
    call f_jr_lset ; jsig III>I
    add rsp, 24
    jmp .L70
.L67:
    cmp qword [g_jexc], 0
    je .L71
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L72
.L71:
    push qword [rbp-8]
    cmp qword [rbp-88], 0
    jnz .L74
    push qword [rbp-32]
    push qword [rbp-16]
    push 4
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L74
    mov eax, 1
    jmp .L75
.L74:
    xor eax, eax
.L75:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L73
    push qword [rbp-176]
    lea rax, [rbp-168]
    push rax
    push qword [rbp-16]
    push 4
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lset ; jsig III>I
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
    jmp .L77
.L73:
    cmp qword [g_jexc], 0
    je .L78
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L79
.L78:
    jmp .L52
.L79:
.L77:
.L72:
.L70:
.L66:
.L64:
.L61:
.L59:
    push qword [rbp-112]
    push qword [rbp-32]
    push qword [rbp-168]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-40]
    push qword [rbp-168]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-80]
    mov rax, [rbp-48]
    push rax
    push qword [rbp-128]
    push qword [rbp-56]
    call f_jirem ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-48]
    push rax
    push qword [rbp-128]
    push qword [rbp-56]
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-48]
    push qword [rbp-48]
    call f_GDDungeonGenerator__s_place_8__hOOSSIIII ; jsig IIIIIIII>I
    add rsp, 64
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    mov rax, [rbp-160]
    push rax
    call f_GDDungeonGenerator__sget_CORRIDOR ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L81
    push qword [rbp-112]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_6f40ac6803658a64d10d]
    shr rax, 3
    push rax
    push qword [rbp-72]
    push qword [rbp-128]
    call f_jm_entrance_1__hI__xint ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L82
    mov rax, 1
    jmp .L83
.L82:
    xor eax, eax
.L83:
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
    jz .L84
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L84:
    jmp .L85
.L81:
    cmp qword [g_jexc], 0
    je .L86
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L87
.L86:
    push qword [rbp-8]
    mov rax, [rbp-160]
    push rax
    call f_GDDungeonGenerator__sget_FLOOR ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L89
    push qword [rbp-16]
    push 13
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDDungeonGenerator__s_enabled_1__hS__xString ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L89
    mov eax, 1
    jmp .L90
.L89:
    xor eax, eax
.L90:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L88
    push qword [rbp-112]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_c3f18107abcec2f6d7a9]
    shr rax, 3
    push rax
    push qword [rbp-72]
    push qword [rbp-128]
    call f_jm_neighbors_1__hI__xint ; jsig II>I
    add rsp, 16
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
    jz .L91
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L91:
    jmp .L92
.L88:
    cmp qword [g_jexc], 0
    je .L93
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L93:
.L92:
.L87:
.L85:
    push qword [rbp-152]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L52
.L53:
    push qword [rbp-120]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L94
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L94:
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
f_GDDungeonGenerator__s_place_8__pOOSSIIII: ; jsig IIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 80
    call f_GDDungeonGenerator__clinit ; jsig >I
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
    push qword [rbp-24]
    push qword [rbp-16]
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-40]
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-32]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    call f_GDObject__sget_NO_SHARED_FRAME ; jsig >I
    jmp .L2
.L1:
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jm_worldImage_1__hS__xString ; jsig II>I
    add rsp, 16
.L2:
    push rax
    call f_jm_createSized_7__hOIISIIA ; jsig IIIIIIII>I
    add rsp, 64
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp-80]
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jm_setTextGeometry_2__hII__xint_int ; jsig III>I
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
    push qword [rbp-80]
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_cameraZoom_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_viewZoom__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig II>I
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
    push qword [rbp-80]
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_cameraLeft_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_viewOriginX__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig II>I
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
    push qword [rbp-80]
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_cameraTop_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_viewOriginY__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig II>I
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
    push qword [rbp-80]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

