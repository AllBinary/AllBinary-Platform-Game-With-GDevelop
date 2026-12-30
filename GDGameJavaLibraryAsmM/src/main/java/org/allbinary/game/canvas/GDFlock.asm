; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDFlock extends Object
; jfield GDFlock flock stepped birds
; jreflect GDFlock flock:18:WeakHashMap stepped:18:IdentityHashMap birds:2:GDFlock_Bird[]
; jfref GDFlock flock:WeakHashMap stepped:IdentityHashMap birds:GDFlock_Bird[]
section .data
g_GDFlock__sinit: dq 0
section .text
f_GDFlock__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDFlock__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDFlock__sinit], 1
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
f_GDFlock__initFields: ; jsig I>I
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
    call f_GDFlock__uset_flock ; jsig II>I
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
    call f_GDFlock__uset_stepped ; jsig II>I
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
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_GDFlock__uset_birds ; jsig II>I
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
f_GDFlock__init_0: ; jsig I>I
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
    call f_GDFlock__initFields ; jsig I>I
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
f_GDFlock__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDFlock__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDFlock
    push jsize_GDFlock
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDFlock__init_0 ; jsig I>I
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
f_GDFlock__m_bird_1__pO__xGDGameLayer: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDFlock__uget_flock ; jsig I>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
    call f_GDFlock_Bird__new_0 ; jsig >I
    mov [rbp-32], rax
    push qword [rbp-32]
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
    push qword [rbp-32]
    push qword [rbp-16]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_x__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig II>I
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
    push qword [rbp-16]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_y__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig II>I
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
    push qword [rbp+24]
    call f_GDFlock__uget_flock ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jm_put_2__hOO__xGDGameLayer_GDFlock_Bird ; jsig III>I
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
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L6
.L1:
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
    push qword [rbp+24]
    call f_GDFlock__uget_flock ; jsig I>I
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
f_GDFlock__m_set_3__pOSD__xGDGameLayer_String_double: ; jsig IIII>I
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
    call f_jm_bird_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDFlock ; jsig II>I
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
    push qword [rbp-40]
    push qword [rbp-40]
    call f_jgetf_changed__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_GDFlock__s_settingMask_1__hS__xString ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jsetf_changed__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig II>I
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
    push qword [rbp-40]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_GDFlock__s_apply_3__hOSD__xGDFlock_Bird_String_double ; jsig III>I
    add rsp, 24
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
; jstr 6dbe68075a3e994adab5 8 77 97 120 83 112 101 101 100
; jstr 3906b85b0087cc8fa62a 15 77 97 120 65 99 99 101 108 101 114 97 116 105 111 110
; jstr dd3574b6697677c43075 15 65 108 105 103 110 109 101 110 116 87 101 105 103 104 116
; jstr 215027f0d71b83f119a6 16 83 101 112 97 114 97 116 105 111 110 87 101 105 103 104 116
; jstr a3e269ee074945b2134d 14 67 111 104 101 115 105 111 110 87 101 105 103 104 116
; jstr 0d545b0e167e75b87d3a 15 65 108 105 103 110 109 101 110 116 82 97 100 105 117 115
; jstr 3567b8fb5fe4d62fdf1f 16 83 101 112 97 114 97 116 105 111 110 82 97 100 105 117 115
; jstr afbdb084001d612b7b5a 14 67 111 104 101 115 105 111 110 82 97 100 105 117 115
f_GDFlock__s_settingMask_1__pS: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    call f_GDFlock__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
.L1:
    push qword [rbp-16]
    call f_jr_unnull ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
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
    lea rax, [jlso_6dbe68075a3e994adab5]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L5
.L4:
    push qword [rbp-32]
    lea rax, [jlso_3906b85b0087cc8fa62a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 2
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L7
.L6:
    push qword [rbp-32]
    lea rax, [jlso_dd3574b6697677c43075]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 4
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L9
.L8:
    push qword [rbp-32]
    lea rax, [jlso_215027f0d71b83f119a6]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 8
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L11
.L10:
    push qword [rbp-32]
    lea rax, [jlso_a3e269ee074945b2134d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 16
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L13
.L12:
    push qword [rbp-32]
    lea rax, [jlso_0d545b0e167e75b87d3a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push 32
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L15
.L14:
    push qword [rbp-32]
    lea rax, [jlso_3567b8fb5fe4d62fdf1f]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp-8]
    push 64
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L17
.L16:
    push qword [rbp-32]
    lea rax, [jlso_afbdb084001d612b7b5a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L18
    push qword [rbp-8]
    push 128
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L19
.L18:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
.L17:
.L15:
.L13:
.L11:
.L9:
.L7:
.L5:
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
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
f_GDFlock__m_needsConfiguration_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_jm_bird_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDFlock ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_configured__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig I>I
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
f_GDFlock__m_initial_3__pOSD__xGDGameLayer_String_double: ; jsig IIII>I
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
    call f_jm_bird_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDFlock ; jsig II>I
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
    call f_jgetf_changed__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_GDFlock__s_settingMask_1__hS__xString ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    and rax, rcx
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-40]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_GDFlock__s_apply_3__hOSD__xGDFlock_Bird_String_double ; jsig III>I
    add rsp, 24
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
; jstr 6dbe68075a3e994adab5 8 77 97 120 83 112 101 101 100
; jstr 3906b85b0087cc8fa62a 15 77 97 120 65 99 99 101 108 101 114 97 116 105 111 110
; jstr dd3574b6697677c43075 15 65 108 105 103 110 109 101 110 116 87 101 105 103 104 116
; jstr 215027f0d71b83f119a6 16 83 101 112 97 114 97 116 105 111 110 87 101 105 103 104 116
; jstr a3e269ee074945b2134d 14 67 111 104 101 115 105 111 110 87 101 105 103 104 116
; jstr 0d545b0e167e75b87d3a 15 65 108 105 103 110 109 101 110 116 82 97 100 105 117 115
; jstr 3567b8fb5fe4d62fdf1f 16 83 101 112 97 114 97 116 105 111 110 82 97 100 105 117 115
; jstr afbdb084001d612b7b5a 14 67 111 104 101 115 105 111 110 82 97 100 105 117 115
f_GDFlock__s_apply_3__pOSD: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 48
    call f_GDFlock__clinit ; jsig >I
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
.L1:
    push qword [rbp-24]
    call f_jr_unnull ; jsig I>I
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
    push qword [rbp-48]
    lea rax, [jlso_6dbe68075a3e994adab5]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-16]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-32]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_speed__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig II>I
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
    push qword [rbp-48]
    lea rax, [jlso_3906b85b0087cc8fa62a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    push qword [rbp-16]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-32]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_acceleration__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig II>I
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
    jmp .L2
    jmp .L9
.L7:
    push qword [rbp-48]
    lea rax, [jlso_dd3574b6697677c43075]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jsetf_alignment__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig II>I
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
    jmp .L2
    jmp .L12
.L10:
    push qword [rbp-48]
    lea rax, [jlso_215027f0d71b83f119a6]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jsetf_separation__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig II>I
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
    jmp .L2
    jmp .L15
.L13:
    push qword [rbp-48]
    lea rax, [jlso_a3e269ee074945b2134d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jsetf_cohesion__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig II>I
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
    jmp .L2
    jmp .L18
.L16:
    push qword [rbp-48]
    lea rax, [jlso_0d545b0e167e75b87d3a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L19
    push qword [rbp-16]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-32]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_alignmentRadius__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig II>I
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
    jmp .L2
    jmp .L21
.L19:
    push qword [rbp-48]
    lea rax, [jlso_3567b8fb5fe4d62fdf1f]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L22
    push qword [rbp-16]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-32]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_separationRadius__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig II>I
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
    jmp .L2
    jmp .L24
.L22:
    push qword [rbp-48]
    lea rax, [jlso_afbdb084001d612b7b5a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L25
    push qword [rbp-16]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-32]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_cohesionRadius__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig II>I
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
    jmp .L2
.L25:
.L24:
.L21:
.L18:
.L15:
.L12:
.L9:
.L6:
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-40]
    call f_jr_lto ; jsig I>I
    add rsp, 8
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
f_GDFlock__m_seek_3__pOOD__xGDGameLayer_GDGameLayer_double: ; jsig IIII>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_CenterX_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_CenterY_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-32]
    call f_jm_seek_4__hODDD__xGDGameLayer_double_double_double ; jsig IIIII>I
    add rsp, 40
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
f_GDFlock__m_seek_4__pODDD__xGDGameLayer_double_double_double: ; jsig IIIII>I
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
    push qword [rbp+48]
    push qword [rbp-16]
    call f_jm_bird_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDFlock ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_CenterX_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_CenterY_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp-40]
    call f_jm_point_3__hDDD__xdouble_double_double ; jsig IIII>I
    add rsp, 32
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
f_GDFlock__m_avoid_5__pODDDD__xGDGameLayer_double_double_double_double: ; jsig IIIIII>I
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
    push qword [rbp+56]
    push qword [rbp-16]
    call f_jm_bird_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDFlock ; jsig II>I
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
    push qword [rbp-56]
    call f_jgetf_vx__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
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
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L5
    je .L4
.L5:
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-40]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L3
.L4:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    mov rax, [rbp-24]
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_CenterX_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-72], rax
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
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_CenterY_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-80], rax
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
    push qword [rbp-56]
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp-56]
    call f_jgetf_vx__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig I>I
    add rsp, 8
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
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-88], rax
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
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L9
    mov rax, [rbp-88]
    mov rcx, [rbp-40]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L9
    push qword [rbp-56]
    mov rax, [rbp-80]
    btc rax, 63
    push rax
    push qword [rbp-72]
    push qword [rbp-48]
    call f_jm_point_3__hDDD__xdouble_double_double ; jsig IIII>I
    add rsp, 32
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
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-88]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L12
    mov rax, [rbp-40]
    btc rax, 63
    mov rcx, rax
    mov rax, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L12
    push qword [rbp-56]
    push qword [rbp-80]
    mov rax, [rbp-72]
    btc rax, 63
    push rax
    push qword [rbp-48]
    call f_jm_point_3__hDDD__xdouble_double_double ; jsig IIII>I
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
.L12:
.L11:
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
f_GDFlock__m_step_4__pOLLZ__xBasicArrayList_long_long_boolean: ; jsig IIIII>I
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
    call f_GDFlock__uget_stepped ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_containsKey_1__hO__xBasicArrayList ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp+48]
    call f_GDFlock__uget_stepped ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hO__xBasicArrayList ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-24]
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
    push qword [rbp+48]
    call f_GDFlock__uget_stepped ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    call f_Long__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_put_2__hOO__xBasicArrayList_LONG ; jsig III>I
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
    push qword [rbp-16]
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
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
    push qword [rbp+48]
    call f_GDFlock__uget_birds ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-48]
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp+48]
    push qword [rbp-48]
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_GDFlock__uset_birds ; jsig II>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    xor eax, eax
    mov [rbp-64], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L12:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-80], 0
    jnz .L14
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    mov [rbp-64], rax
.L14:
    mov qword [rbp-80], 0
    mov rax, [rbp-64]
    cmp rax, [rbp-48]
    jl .L15
    jmp .L13
.L15:
    call f_jr_lmark ; jsig >I
    mov [rbp-88], rax
    push qword [rbp-16]
    push qword [rbp-64]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-96]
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
    push qword [rbp+48]
    push qword [rbp-96]
    call f_jm_bird_1__hO__xGDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDFlock ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-104]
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
    push qword [rbp-8]
    push qword [rbp-96]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jgetf_x__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L18
    push qword [rbp-104]
    push qword [rbp-96]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_x__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig II>I
    add rsp, 16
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
    jmp .L20
.L18:
    cmp qword [g_jexc], 0
    je .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L21:
.L20:
    push qword [rbp-8]
    push qword [rbp-96]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jgetf_y__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L22
    push qword [rbp-104]
    push qword [rbp-96]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_y__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig II>I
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
    jmp .L24
.L22:
    cmp qword [g_jexc], 0
    je .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
.L24:
    push qword [rbp-104]
    push qword [rbp-40]
    call f_jsetf_rotate__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig II>I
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
    push qword [rbp-104]
    push 1
    call f_jsetf_configured__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig II>I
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
    push qword [rbp+48]
    call f_GDFlock__uget_birds ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-104]
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    push qword [rbp-88]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L12
.L13:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L29:
    cmp qword [rbp-64], 0
    jnz .L31
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L31:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-48]
    jl .L32
    jmp .L30
.L32:
    push qword [rbp+48]
    call f_GDFlock__uget_birds ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+48]
    call f_GDFlock__uget_birds ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_steer_2__hAI ; jsig III>I
    add rsp, 24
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
    jmp .L29
.L30:
    push 0
    push qword [rbp-32]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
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
    mov [rbp-56], rax
    xor eax, eax
    mov [rbp-64], rax
    mov rax, 1
    mov [rbp-72], rax
.L34:
    cmp qword [rbp-72], 0
    jnz .L36
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    mov [rbp-64], rax
.L36:
    mov qword [rbp-72], 0
    mov rax, [rbp-64]
    cmp rax, [rbp-48]
    jl .L37
    jmp .L35
.L37:
    push qword [rbp+48]
    call f_GDFlock__uget_birds ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-64]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_move_2__hOD__xGDGameLayer_double ; jsig III>I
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
    jmp .L34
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
f_GDFlock__m_remove_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_GDFlock__uget_flock ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_remove_1__hO__xGDGameLayer ; jsig II>I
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
f_GDFlock__m_clear_0: ; jsig I>I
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
    call f_GDFlock__uget_flock ; jsig I>I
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
    call f_GDFlock__uget_stepped ; jsig I>I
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
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_GDFlock__uset_birds ; jsig II>I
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

; jclass GDFlock_Bird extends Object
; jfield GDFlock_Bird x y vx vy ax ay requestX requestY speed acceleration cohesion separation alignment cohesionRadius separationRadius alignmentRadius rotate configured changed
; jreflect GDFlock_Bird x:0:double y:0:double vx:0:double vy:0:double ax:0:double ay:0:double requestX:0:double requestY:0:double speed:0:double acceleration:0:double cohesion:0:double separation:0:double alignment:0:double cohesionRadius:0:double separationRadius:0:double alignmentRadius:0:double rotate:0:boolean configured:0:boolean changed:0:int
; jprim GDFlock_Bird x y vx vy ax ay requestX requestY speed acceleration cohesion separation alignment cohesionRadius separationRadius alignmentRadius rotate configured changed
; jouter GDFlock_Bird GDFlock
section .data
g_GDFlock_Bird__sinit: dq 0
section .text
f_GDFlock_Bird__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDFlock_Bird__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDFlock_Bird__sinit], 1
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
f_GDFlock_Bird__initFields: ; jsig I>I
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
    mov rax, 360
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDFlock_Bird__uset_speed ; jsig II>I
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
    mov rax, 360
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDFlock_Bird__uset_acceleration ; jsig II>I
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
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDFlock_Bird__uset_cohesion ; jsig II>I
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
    mov rax, 10
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDFlock_Bird__uset_separation ; jsig II>I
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
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDFlock_Bird__uset_alignment ; jsig II>I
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
    mov rax, 64
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDFlock_Bird__uset_cohesionRadius ; jsig II>I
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
    mov rax, 32
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDFlock_Bird__uset_separationRadius ; jsig II>I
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
    mov rax, 48
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDFlock_Bird__uset_alignmentRadius ; jsig II>I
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
    push 1
    call f_GDFlock_Bird__uset_rotate ; jsig II>I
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
f_GDFlock_Bird__init_0: ; jsig I>I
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
    call f_GDFlock_Bird__initFields ; jsig I>I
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
f_GDFlock_Bird__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDFlock_Bird__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDFlock_Bird
    push jsize_GDFlock_Bird
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDFlock_Bird__init_0 ; jsig I>I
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
f_GDFlock_Bird__m_point_3__pDDD: ; jsig IIII>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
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
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L2
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDFlock_Bird__uget_requestX ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-32]
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-40]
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
    call f_GDFlock_Bird__uset_requestX ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDFlock_Bird__uget_requestY ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-32]
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-40]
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
    call f_GDFlock_Bird__uset_requestY ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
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
f_GDFlock_Bird__m_steer_2__pAI__xGDFlock_BirdA_int: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 168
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
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-32], rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-40], rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-48], rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-56], rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-64], rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-72], rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_separationRadius ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_separationRadius ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-80], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_alignmentRadius ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_alignmentRadius ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_cohesionRadius ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_cohesionRadius ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
    xor eax, eax
    mov [rbp-112], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-120], rax
    mov rax, 1
    mov [rbp-128], rax
.L1:
    push qword [rbp-120]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-128], 0
    jnz .L3
    mov rax, [rbp-112]
    add rax, 1
    movsxd rax, eax
    mov [rbp-112], rax
.L3:
    mov qword [rbp-128], 0
    mov rax, [rbp-112]
    cmp rax, [rbp-24]
    jl .L4
    jmp .L2
.L4:
    call f_jr_lmark ; jsig >I
    mov [rbp-136], rax
    push qword [rbp-16]
    push qword [rbp-112]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-144], rax
    push qword [rbp-144]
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
    mov rax, [rbp-144]
    cmp rax, [rbp+32]
    jne .L6
    jmp .L1
.L6:
    push qword [rbp-144]
    call f_jgetf_x__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_x ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-152], rax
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
    push qword [rbp-144]
    call f_jgetf_y__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_y ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-160], rax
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
    mov rax, [rbp-152]
    mov rcx, [rbp-152]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-160]
    mov rcx, [rbp-160]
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
    mov [rbp-168], rax
    mov rcx, [rbp-80]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L9
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L9
    mov rax, [rbp-152]
    mov rcx, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-32], rax
    mov rax, [rbp-160]
    mov rcx, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-40], rax
.L9:
    mov rax, [rbp-168]
    mov rcx, [rbp-88]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L10
    lea rax, [rbp-48]
    push rax
    mov rax, [rbp-48]
    push rax
    push qword [rbp-144]
    call f_jgetf_vx__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jasg ; jsig II>I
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
    lea rax, [rbp-56]
    push rax
    mov rax, [rbp-56]
    push rax
    push qword [rbp-144]
    call f_jgetf_vy__of_org_dallbinary_dgame_dcanvas_dGDFlock_iBird ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jasg ; jsig II>I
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
.L10:
    mov rax, [rbp-168]
    mov rcx, [rbp-96]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L13
    mov rax, [rbp-64]
    mov rcx, [rbp-152]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-64], rax
    mov rax, [rbp-72]
    mov rcx, [rbp-160]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-72], rax
.L13:
    push qword [rbp-136]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L1
.L2:
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp+32]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_separation ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_point_3__hDDD__xdouble_double_double ; jsig IIII>I
    add rsp, 32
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
    push qword [rbp+32]
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_alignment ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_point_3__hDDD__xdouble_double_double ; jsig IIII>I
    add rsp, 32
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
    push qword [rbp+32]
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_cohesion ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_point_3__hDDD__xdouble_double_double ; jsig IIII>I
    add rsp, 32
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
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_requestX ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_requestY ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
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
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-104]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L18
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_speed ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-104]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    jmp .L19
.L18:
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
.L19:
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_requestX ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-112]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_vx ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDFlock_Bird__uset_ax ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_requestY ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-112]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_vy ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDFlock_Bird__uset_ay ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_ax ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_ay ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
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
    mov rax, [rbp-120]
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_acceleration ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L22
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
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_ax ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_acceleration ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-120]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDFlock_Bird__uset_ax ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_ay ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_acceleration ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-120]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDFlock_Bird__uset_ay ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
.L21:
    push qword [rbp+32]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDFlock_Bird__uset_requestX ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDFlock_Bird__uset_requestY ; jsig II>I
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
f_GDFlock_Bird__m_move_2__pOD__xGDGameLayer_double: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_vx ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_vy ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_vx ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_ax ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-24]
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
    call f_GDFlock_Bird__uset_vx ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_vy ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_ay ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-24]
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
    call f_GDFlock_Bird__uset_vy ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_vx ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_vy ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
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
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_speed ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L3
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
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_vx ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_speed ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDFlock_Bird__uset_vx ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_vy ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_speed ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDFlock_Bird__uset_vy ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
.L2:
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_x ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_vx ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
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
    call f_GDFlock_Bird__uset_x ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_y ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-40]
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_vy ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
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
    call f_GDFlock_Bird__uset_y ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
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
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_x ; jsig I>I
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
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_y ; jsig I>I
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
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_rotate ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L9
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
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
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_vy ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDFlock_Bird__uget_vx ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_atan2_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_toDegrees_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    push 360
    call f_Math__s_floorMod_2__hII ; jsig II>I
    add rsp, 16
    movsx rax, ax
    mov [rbp-64], rax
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
    push qword [rbp-16]
    call f_jgetf_worldImage__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp-56]
    push qword [rbp-64]
    call f_jm_setAngle_1__hI__xshort ; jsig II>I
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
    jmp .L16
.L15:
    push qword [rbp-56]
    push qword [rbp-64]
    push qword [rbp-16]
    call f_jm_setAngle_2__hIO__xshort_GDGameLayer ; jsig III>I
    add rsp, 24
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
.L16:
.L14:
.L8:
    push qword [rbp-16]
    call f_jm_updatePosition_0 ; jsig I>I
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

