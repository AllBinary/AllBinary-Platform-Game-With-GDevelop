; Generated Code Do Not Modify
; jpackage org.allbinary.game.layer

; jclass GDWorldImage extends Object
; jfield GDWorldImage source width height original suppliedFrame rotated lastWidth lastHeight lastAngle panelPixels panelWidth panelHeight panelBorders tiledPanel lastAlpha translucent repeated lastTint
; jreflect GDWorldImage source:18:Image width:18:int height:18:int original:2:int[] suppliedFrame:2:boolean rotated:2:int[] lastWidth:2:int lastHeight:2:int lastAngle:2:int panelPixels:2:int[] panelWidth:2:int panelHeight:2:int panelBorders:2:int[] tiledPanel:2:boolean lastAlpha:2:int translucent:2:Image[] repeated:2:Image[] lastTint:2:int
; jprim GDWorldImage width height suppliedFrame lastWidth lastHeight lastAngle panelWidth panelHeight tiledPanel lastAlpha lastTint
; jfref GDWorldImage source:Image original:int[] rotated:int[] panelPixels:int[] panelBorders:int[] translucent:Image[] repeated:Image[]
section .data
g_GDWorldImage__sinit: dq 0
g_GDWorldImage__sv_loader: dq 0
section .text
f_GDWorldImage__sget_loader: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDWorldImage__clinit ; jsig >I
    push qword [g_GDWorldImage__sv_loader]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDWorldImage__sset_loader: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDWorldImage__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDWorldImage__sv_loader]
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
f_GDWorldImage__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDWorldImage__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDWorldImage__sinit], 1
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
    lea rax, [g_GDWorldImage__sv_loader]
    push rax
    call f_Source__new_0 ; jsig >I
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
f_GDWorldImage__initFields: ; jsig I>I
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
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWorldImage__uset_original ; jsig II>I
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
    call f_GDWorldImage__uset_rotated ; jsig II>I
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
    call f_GDWorldImage__uset_lastAngle ; jsig II>I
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
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWorldImage__uset_panelPixels ; jsig II>I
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
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWorldImage__uset_panelBorders ; jsig II>I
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
    push 255
    call f_GDWorldImage__uset_lastAlpha ; jsig II>I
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
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWorldImage__uset_translucent ; jsig II>I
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
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWorldImage__uset_repeated ; jsig II>I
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
    mov rax, 4294967295
    movsxd rax, eax
    push rax
    call f_GDWorldImage__uset_lastTint ; jsig II>I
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
; jstr 17a635e74518b949c715 26 73 110 99 111 114 114 101 99 116 32 102 114 97 109 101 32 100 105 109 101 110 115 105 111 110 115
f_GDWorldImage__m_setFrame_1__pA__xintA: ; jsig II>I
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
    push qword [rbp-16]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDWorldImage__uget_height ; jsig I>I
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
    jz .L1
    lea rax, [jlso_17a635e74518b949c715]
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
    call f_GDWorldImage__uget_original ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_alen ; jsig I>I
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
    jz .L5
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWorldImage__uset_original ; jsig II>I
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
.L8:
.L7:
    push qword [rbp-16]
    push 0
    push qword [rbp+24]
    call f_GDWorldImage__uget_original ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-16]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_arraycopy ; jsig IIIII>I
    add rsp, 40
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
    push qword [rbp+24]
    push 1
    call f_GDWorldImage__uset_suppliedFrame ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push -1
    call f_GDWorldImage__uset_lastAngle ; jsig II>I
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
f_GDWorldImage__s_install_1__pO: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDWorldImage__clinit ; jsig >I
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
    call f_GDWorldImage__sset_loader ; jsig I>I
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
f_GDWorldImage__s_load_1__pS: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDWorldImage__clinit ; jsig >I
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
    call f_GDWorldImage__sget_loader ; jsig >I
    push rax
    push qword [rbp-16]
    call f_jm_load_1__hS__xString ; jsig II>I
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
f_GDWorldImage__init_1: ; jsig II>I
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
    push qword [rbp+24]
    call f_GDWorldImage__initFields ; jsig I>I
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
    push qword [rbp+24]
    push qword [rbp-16]
    call f_GDWorldImage__s_load_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWorldImage__uset_source ; jsig II>I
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDWorldImage__uget_source ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWorldImage__uset_width ; jsig II>I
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
    push qword [rbp+24]
    call f_GDWorldImage__uget_source ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getHeight_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWorldImage__uset_height ; jsig II>I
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
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDWorldImage__new_1: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDWorldImage__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDWorldImage
    push jsize_GDWorldImage
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GDWorldImage__init_1 ; jsig II>I
    add rsp, 16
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
f_GDWorldImage__m_getSource_0: ; jsig I>I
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
    call f_GDWorldImage__uget_source ; jsig I>I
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
f_GDWorldImage__init_b_1: ; jsig II>I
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
    push qword [rbp+24]
    call f_GDWorldImage__initFields ; jsig I>I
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
    push qword [rbp+24]
    push qword [rbp-16]
    call f_GDWorldImage__uset_source ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_getWidth_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWorldImage__uset_width ; jsig II>I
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
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_getHeight_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWorldImage__uset_height ; jsig II>I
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
f_GDWorldImage__new_b_1: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDWorldImage__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDWorldImage
    push jsize_GDWorldImage
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GDWorldImage__init_b_1 ; jsig II>I
    add rsp, 16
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
; jstr c144354b3eaff689ef8d 8 80 105 120 101 108 97 116 101
f_GDWorldImage__m_filter_3__pSII: ; jsig IIII>I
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
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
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
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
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
    push qword [rbp+40]
    call f_GDWorldImage__uget_source ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    push 0
    push qword [rbp+40]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push 0
    push qword [rbp+40]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getRGB_7__hAIIIIII__xintA_int_int_int_int_int_int ; jsig IIIIIIII>I
    add rsp, 64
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
    push 1
    push qword [rbp-24]
    push qword [rbp+40]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-16]
    lea rax, [jlso_c144354b3eaff689ef8d]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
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
    xor eax, eax
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L5:
    cmp qword [rbp-80], 0
    jnz .L7
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
.L7:
    mov qword [rbp-80], 0
    push qword [rbp-8]
    mov rax, [rbp-72]
    push rax
    push qword [rbp+40]
    call f_GDWorldImage__uget_height ; jsig I>I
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
    jnz .L8
    jmp .L6
.L8:
    xor eax, eax
    mov [rbp-88], rax
    mov rax, 1
    mov [rbp-96], rax
.L9:
    cmp qword [rbp-96], 0
    jnz .L11
    mov rax, [rbp-88]
    add rax, 1
    movsxd rax, eax
    mov [rbp-88], rax
.L11:
    mov qword [rbp-96], 0
    push qword [rbp-8]
    mov rax, [rbp-88]
    push rax
    push qword [rbp+40]
    call f_GDWorldImage__uget_width ; jsig I>I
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
    mov rax, [rbp-72]
    push rax
    push qword [rbp+40]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    add rax, [rbp-88]
    movsxd rax, eax
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    cmp qword [rbp-64], 0
    jz .L13
    push qword [rbp+40]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-88]
    push qword [rbp-56]
    call f_jidiv ; jsig II>I
    add rsp, 16
    imul rax, [rbp-56]
    movsxd rax, eax
    push rax
    push qword [rbp-56]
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
    mov [rbp-112], rax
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
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-72]
    push qword [rbp-56]
    call f_jidiv ; jsig II>I
    add rsp, 16
    imul rax, [rbp-56]
    movsxd rax, eax
    push rax
    push qword [rbp-56]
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
    push qword [rbp-48]
    push qword [rbp-104]
    push qword [rbp-40]
    mov rax, [rbp-120]
    push rax
    push qword [rbp+40]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    add rax, [rbp-112]
    movsxd rax, eax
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
    jz .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
    jmp .L17
.L13:
    push qword [rbp-48]
    push qword [rbp-104]
    push qword [rbp-40]
    push qword [rbp-104]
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
    push qword [rbp-40]
    push qword [rbp-104]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push 24
    call f_jiushr ; jsig II>I
    add rsp, 16
    test rax, rax
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L19
    jmp .L9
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
    push 0
    mov rax, [rbp-72]
    sub rax, [rbp-56]
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
    mov rax, 1
    mov [rbp-120], rax
.L22:
    cmp qword [rbp-120], 0
    jnz .L24
    mov rax, [rbp-112]
    add rax, 1
    movsxd rax, eax
    mov [rbp-112], rax
.L24:
    mov qword [rbp-120], 0
    push qword [rbp-8]
    mov rax, [rbp-112]
    push rax
    push qword [rbp+40]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    mov rax, [rbp-72]
    add rax, [rbp-56]
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setle al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L25
    jmp .L23
.L25:
    push 0
    mov rax, [rbp-88]
    sub rax, [rbp-56]
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-128], rax
    mov rax, 1
    mov [rbp-136], rax
.L26:
    cmp qword [rbp-136], 0
    jnz .L28
    mov rax, [rbp-128]
    add rax, 1
    movsxd rax, eax
    mov [rbp-128], rax
.L28:
    mov qword [rbp-136], 0
    push qword [rbp-8]
    mov rax, [rbp-128]
    push rax
    push qword [rbp+40]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    mov rax, [rbp-88]
    add rax, [rbp-56]
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setle al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L29
    jmp .L27
.L29:
    push qword [rbp-8]
    mov rax, [rbp-128]
    sub rax, [rbp-88]
    movsxd rax, eax
    push rax
    mov rax, [rbp-128]
    sub rax, [rbp-88]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-112]
    sub rax, [rbp-72]
    movsxd rax, eax
    push rax
    mov rax, [rbp-112]
    sub rax, [rbp-72]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-56]
    imul rax, [rbp-56]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jg .L31
    push qword [rbp-40]
    mov rax, [rbp-112]
    push rax
    push qword [rbp+40]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    add rax, [rbp-128]
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push 24
    call f_jiushr ; jsig II>I
    add rsp, 16
    test rax, rax
    jle .L31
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
    push qword [rbp-48]
    push qword [rbp-104]
    push qword [rbp-32]
    call f_jr_aset ; jsig III>I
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
    jmp .L27
    jmp .L34
.L30:
    cmp qword [g_jexc], 0
    je .L35
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L35:
.L34:
    jmp .L26
.L27:
    push qword [rbp-8]
    push qword [rbp-48]
    push qword [rbp-104]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cmp rax, [rbp-32]
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L36
    jmp .L23
    jmp .L37
.L36:
    cmp qword [g_jexc], 0
    je .L38
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L38:
.L37:
    jmp .L22
.L23:
.L17:
    jmp .L9
.L10:
    jmp .L5
.L6:
    push qword [rbp-8]
    push qword [rbp-48]
    push qword [rbp+40]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_Image__s_createRGBImage_4__hAIIZ__xintA_int_int_boolean ; jsig IIII>I
    add rsp, 32
    push rax
    call f_GDWorldImage__new_b_1 ; jsig I>I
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
f_GDWorldImage__s_panelCoordinate_6__pIIIIIZ: ; jsig IIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 80
    call f_GDWorldImage__clinit ; jsig >I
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
    push 0
    push qword [rbp-40]
    push qword [rbp-32]
    push qword [rbp-24]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
    push 0
    push qword [rbp-48]
    push qword [rbp-32]
    push qword [rbp-24]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    sub rax, [rbp-64]
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
    mov rax, [rbp-16]
    cmp rax, [rbp-64]
    jge .L1
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    mov rax, [rbp-24]
    sub rax, [rbp-72]
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-16]
    cmp rax, rcx
    jl .L2
    push qword [rbp-8]
    mov rax, [rbp-24]
    sub rax, [rbp-16]
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-32]
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    mov rax, [rbp-32]
    sub rax, [rbp-64]
    movsxd rax, eax
    sub rax, [rbp-72]
    movsxd rax, eax
    mov [rbp-80], rax
    cmp qword [rbp-80], 0
    jg .L3
    push qword [rbp-8]
    push qword [rbp-64]
    mov rax, [rbp-32]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-8]
    mov rax, [rbp-64]
    push rax
    cmp qword [rbp-56], 0
    jz .L4
    mov rax, [rbp-16]
    sub rax, [rbp-64]
    movsxd rax, eax
    push rax
    push qword [rbp-80]
    call f_jirem ; jsig II>I
    add rsp, 16
    jmp .L5
.L4:
    mov rax, [rbp-16]
    sub rax, [rbp-64]
    movsxd rax, eax
    imul rax, [rbp-80]
    movsxd rax, eax
    push rax
    mov rax, [rbp-24]
    sub rax, [rbp-64]
    movsxd rax, eax
    sub rax, [rbp-72]
    movsxd rax, eax
    push rax
    call f_jidiv ; jsig II>I
    add rsp, 16
.L5:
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
f_GDWorldImage__m_panel_7__pOIIIIAZ__xGraphics_int_int_int_int_intA_boolean: ; jsig IIIIIIII>I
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
    cmp qword [rbp-40], 0
    jle .L2
    cmp qword [rbp-48], 0
    jle .L2
    mov rax, [rbp-40]
    imul rax, [rbp-48]
    cmp rax, 4194304
    jle .L1
.L2:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp+72]
    call f_GDWorldImage__uget_panelWidth ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-40]
    jne .L6
    push qword [rbp+72]
    call f_GDWorldImage__uget_panelHeight ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-48]
    jne .L6
    push qword [rbp+72]
    call f_GDWorldImage__uget_panelBorders ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-56]
    jne .L6
    push qword [rbp+72]
    call f_GDWorldImage__uget_tiledPanel ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-64]
    je .L4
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
    push qword [rbp-8]
    push qword [rbp+72]
    call f_GDWorldImage__uget_original ; jsig I>I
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
    jz .L7
    push qword [rbp+72]
    push qword [rbp+72]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWorldImage__uset_original ; jsig II>I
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
    push qword [rbp+72]
    call f_GDWorldImage__uget_source ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_original ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp+72]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push 0
    push qword [rbp+72]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getRGB_7__hAIIIIII__xintA_int_int_int_int_int_int ; jsig IIIIIIII>I
    add rsp, 64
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
.L7:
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
    push qword [rbp+72]
    call f_GDWorldImage__uget_panelPixels ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-40]
    imul rax, [rbp-48]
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
    jz .L12
    push qword [rbp+72]
    mov rax, [rbp-40]
    imul rax, [rbp-48]
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWorldImage__uset_panelPixels ; jsig II>I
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
    xor eax, eax
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L16:
    cmp qword [rbp-80], 0
    jnz .L18
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
.L18:
    mov qword [rbp-80], 0
    mov rax, [rbp-72]
    cmp rax, [rbp-48]
    jl .L19
    jmp .L17
.L19:
    push qword [rbp-72]
    push qword [rbp-48]
    push qword [rbp+72]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-56]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-64]
    call f_GDWorldImage__s_panelCoordinate_6__hIIIIIZ__xint_int_int_int_int_boolean ; jsig IIIIII>I
    add rsp, 48
    mov [rbp-88], rax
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
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L21:
    cmp qword [rbp-104], 0
    jnz .L23
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L23:
    mov qword [rbp-104], 0
    mov rax, [rbp-96]
    cmp rax, [rbp-40]
    jl .L24
    jmp .L22
.L24:
    push qword [rbp-96]
    push qword [rbp-40]
    push qword [rbp+72]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-56]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-64]
    call f_GDWorldImage__s_panelCoordinate_6__hIIIIIZ__xint_int_int_int_int_boolean ; jsig IIIIII>I
    add rsp, 48
    mov [rbp-112], rax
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
    push qword [rbp+72]
    call f_GDWorldImage__uget_panelPixels ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-72]
    imul rax, [rbp-40]
    movsxd rax, eax
    add rax, [rbp-96]
    movsxd rax, eax
    push rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_original ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-88]
    push rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    add rax, [rbp-112]
    movsxd rax, eax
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
    jz .L26
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L26:
    jmp .L21
.L22:
    jmp .L16
.L17:
    push qword [rbp+72]
    push qword [rbp-40]
    call f_GDWorldImage__uset_panelWidth ; jsig II>I
    add rsp, 16
    push qword [rbp+72]
    push qword [rbp-48]
    call f_GDWorldImage__uset_panelHeight ; jsig II>I
    add rsp, 16
    push qword [rbp+72]
    push qword [rbp-56]
    call f_GDWorldImage__uset_panelBorders ; jsig II>I
    add rsp, 16
    push qword [rbp+72]
    push qword [rbp-64]
    call f_GDWorldImage__uset_tiledPanel ; jsig II>I
    add rsp, 16
.L3:
    push qword [rbp-16]
    push qword [rbp+72]
    call f_GDWorldImage__uget_panelPixels ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-40]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    push 1
    call f_jm_drawRGB_8__hAIIIIIIZ__xintA_int_int_int_int_int_int_boolean ; jsig IIIIIIIII>I
    add rsp, 72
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDWorldImage__m_tileImage_1__pI: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    cmp qword [rbp-16], 255
    jl .L1
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDWorldImage__uget_source ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDWorldImage__uget_lastAlpha ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-16]
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
    push qword [rbp+24]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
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
    push qword [rbp+24]
    call f_GDWorldImage__uget_source ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push 0
    push qword [rbp+24]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push 0
    push qword [rbp+24]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getRGB_7__hAIIIIII__xintA_int_int_int_int_int_int ; jsig IIIIIIII>I
    add rsp, 64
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
    xor eax, eax
    mov [rbp-40], rax
    mov rax, 1
    mov [rbp-48], rax
.L5:
    cmp qword [rbp-48], 0
    jnz .L7
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
.L7:
    mov qword [rbp-48], 0
    push qword [rbp-8]
    mov rax, [rbp-40]
    push rax
    push qword [rbp-32]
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
    jnz .L8
    jmp .L6
.L8:
    push qword [rbp-32]
    push qword [rbp-40]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push 24
    call f_jiushr ; jsig II>I
    add rsp, 16
    imul rax, [rbp-16]
    movsxd rax, eax
    push rax
    push 255
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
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
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-32]
    push qword [rbp-40]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    and rax, 16777215
    push rax
    push qword [rbp-56]
    push 24
    call f_jishl ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    or rax, rcx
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
    jmp .L5
.L6:
    cmp qword [g_jexc], 0
    je .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp+24]
    push 1
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
    push 0
    push qword [rbp-32]
    push qword [rbp+24]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_Image__s_createRGBImage_4__hAIIZ__xintA_int_int_boolean ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-40]
    push rax
    call f_GDWorldImage__uset_translucent ; jsig II>I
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
    push qword [rbp+24]
    push qword [rbp-16]
    call f_GDWorldImage__uset_lastAlpha ; jsig II>I
    add rsp, 16
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L2:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDWorldImage__uget_translucent ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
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
f_GDWorldImage__m_repeatedTile_0: ; jsig I>I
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
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDWorldImage__uget_repeated ; jsig I>I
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
    jz .L1
    call f_jr_lmark ; jsig >I
    mov [rbp-16], rax
    push 256
    push qword [rbp+16]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+16]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    mov [rbp-24], rax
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
    push 256
    push qword [rbp+16]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    push rax
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+16]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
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
    push qword [rbp+16]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp+16]
    call f_GDWorldImage__uget_source ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    push 0
    push qword [rbp+16]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push 0
    push qword [rbp+16]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getRGB_7__hAIIIIII__xintA_int_int_int_int_int_int ; jsig IIIIIIII>I
    add rsp, 64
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
    imul rax, [rbp-32]
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L7:
    cmp qword [rbp-64], 0
    jnz .L9
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L9:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-32]
    jl .L10
    jmp .L8
.L10:
    xor eax, eax
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L11:
    cmp qword [rbp-80], 0
    jnz .L13
    mov rax, [rbp-72]
    push rax
    push qword [rbp+16]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
.L13:
    mov qword [rbp-80], 0
    mov rax, [rbp-72]
    cmp rax, [rbp-24]
    jl .L14
    jmp .L12
.L14:
    push qword [rbp-40]
    push qword [rbp-56]
    push qword [rbp+16]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    push rax
    call f_jirem ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+16]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-48]
    mov rax, [rbp-56]
    imul rax, [rbp-24]
    movsxd rax, eax
    add rax, [rbp-72]
    movsxd rax, eax
    push rax
    push qword [rbp+16]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_arraycopy ; jsig IIIII>I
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
    jmp .L11
.L12:
    jmp .L7
.L8:
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
    push 0
    push qword [rbp-48]
    push qword [rbp-24]
    push qword [rbp-32]
    push 1
    call f_Image__s_createRGBImage_4__hAIIZ__xintA_int_int_boolean ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-56]
    push rax
    call f_GDWorldImage__uset_repeated ; jsig II>I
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
    push qword [rbp-16]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L17
.L1:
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
    push qword [rbp+16]
    call f_GDWorldImage__uget_repeated ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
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
f_GDWorldImage__m_tile_8__pOIIIIIII__xGraphics_int_int_int_int_int_int_int: ; jsig IIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 184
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
    cmp qword [rbp-72], 0
    jg .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+80]
    call f_GDWorldImage__uget_suppliedFrame ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L2
    cmp qword [rbp-72], 255
    jl .L2
    push qword [rbp+80]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L2
    push qword [rbp+80]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L2
    push qword [rbp+80]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    cmp rax, 128
    jg .L2
    push qword [rbp+80]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    cmp rax, 128
    jg .L2
    mov rax, [rbp-40]
    imul rax, [rbp-48]
    push rax
    mov rax, 256
    imul rax, rax, 256
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jle .L2
    mov eax, 1
    jmp .L3
.L2:
    xor eax, eax
.L3:
    mov [rbp-80], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+80]
    call f_GDWorldImage__uget_suppliedFrame ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp+80]
    call f_GDWorldImage__uget_source ; jsig I>I
    add rsp, 8
    jmp .L5
.L4:
    cmp qword [rbp-80], 0
    jz .L6
    push qword [rbp+80]
    call f_jm_repeatedTile_0__of_org_dallbinary_dgame_dlayer_dGDWorldImage ; jsig I>I
    add rsp, 8
    jmp .L7
.L6:
    push qword [rbp+80]
    push qword [rbp-72]
    call f_jm_tileImage_1__hI__xint__of_org_dallbinary_dgame_dlayer_dGDWorldImage ; jsig II>I
    add rsp, 16
.L7:
.L5:
    mov [rbp-88], rax
    push qword [rbp-88]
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
    push qword [rbp-88]
    call f_jm_getWidth_0 ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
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
    push qword [rbp-88]
    call f_jm_getHeight_0 ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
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
    push qword [rbp-16]
    call f_jm_getClipX_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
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
    push qword [rbp-32]
    push qword [rbp-16]
    call f_jm_getClipY_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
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
    mov rax, [rbp-24]
    add rax, [rbp-40]
    movsxd rax, eax
    push rax
    push qword [rbp-16]
    call f_jm_getClipX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getClipWidth_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-128], rax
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
    mov rax, [rbp-32]
    add rax, [rbp-48]
    movsxd rax, eax
    push rax
    push qword [rbp-16]
    call f_jm_getClipY_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getClipHeight_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-136], rax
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
    mov rax, [rbp-120]
    mov [rbp-144], rax
.L15:
    mov rax, [rbp-144]
    cmp rax, [rbp-136]
    jl .L17
    jmp .L16
.L17:
    mov rax, [rbp-144]
    sub rax, [rbp-32]
    movsxd rax, eax
    add rax, [rbp-64]
    movsxd rax, eax
    push rax
    push qword [rbp-104]
    call f_Math__s_floorMod_2__hII ; jsig II>I
    add rsp, 16
    mov [rbp-152], rax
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
    mov rax, [rbp-104]
    sub rax, [rbp-152]
    movsxd rax, eax
    push rax
    mov rax, [rbp-136]
    sub rax, [rbp-144]
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-160], rax
    mov rax, [rbp-112]
    mov [rbp-168], rax
.L19:
    mov rax, [rbp-168]
    cmp rax, [rbp-128]
    jl .L21
    jmp .L20
.L21:
    mov rax, [rbp-168]
    sub rax, [rbp-24]
    movsxd rax, eax
    add rax, [rbp-56]
    movsxd rax, eax
    push rax
    push qword [rbp-96]
    call f_Math__s_floorMod_2__hII ; jsig II>I
    add rsp, 16
    mov [rbp-176], rax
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
    mov rax, [rbp-96]
    sub rax, [rbp-176]
    movsxd rax, eax
    push rax
    mov rax, [rbp-128]
    sub rax, [rbp-168]
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-184], rax
    push qword [rbp-8]
    push qword [rbp+80]
    call f_GDWorldImage__uget_suppliedFrame ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L23
    push qword [rbp-16]
    push qword [rbp+80]
    call f_GDWorldImage__uget_original ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-152]
    imul rax, [rbp-96]
    movsxd rax, eax
    add rax, [rbp-176]
    movsxd rax, eax
    push rax
    push qword [rbp-96]
    push qword [rbp-168]
    push qword [rbp-144]
    push qword [rbp-184]
    push qword [rbp-160]
    push 1
    call f_jm_drawRGB_8__hAIIIIIIZ__xintA_int_int_int_int_int_int_boolean ; jsig IIIIIIIII>I
    add rsp, 72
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
    push qword [rbp-16]
    push qword [rbp-88]
    push qword [rbp-176]
    push qword [rbp-152]
    push qword [rbp-184]
    push qword [rbp-160]
    push 0
    push qword [rbp-168]
    push qword [rbp-144]
    call f_Graphics__sget_LEFT ; jsig >I
    push rax
    call f_Graphics__sget_TOP ; jsig >I
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jm_drawRegion_9__hOIIIIIIII__xImage_int_int_int_int_int_int_int_int ; jsig IIIIIIIIII>I
    add rsp, 80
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
.L25:
    mov rax, [rbp-168]
    add rax, [rbp-184]
    movsxd rax, eax
    mov [rbp-168], rax
    jmp .L19
.L20:
    mov rax, [rbp-144]
    add rax, [rbp-160]
    movsxd rax, eax
    mov [rbp-144], rax
    jmp .L15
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
f_GDWorldImage__m_region_7__pOIIIIII__xGraphics_int_int_int_int_int_int: ; jsig IIIIIIII>I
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
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-32]
    push qword [rbp-48]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-40]
    add rax, [rbp-56]
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, [rbp-32]
    push rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-48]
    add rax, [rbp-64]
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, [rbp-72]
    cmp rax, [rbp-88]
    jge .L1
    mov rax, [rbp-80]
    cmp rax, [rbp-96]
    jge .L1
    push qword [rbp-16]
    push qword [rbp+72]
    call f_GDWorldImage__uget_source ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-72]
    sub rax, [rbp-24]
    movsxd rax, eax
    push rax
    mov rax, [rbp-80]
    sub rax, [rbp-32]
    movsxd rax, eax
    push rax
    mov rax, [rbp-88]
    sub rax, [rbp-72]
    movsxd rax, eax
    push rax
    mov rax, [rbp-96]
    sub rax, [rbp-80]
    movsxd rax, eax
    push rax
    push 0
    push qword [rbp-72]
    push qword [rbp-80]
    call f_Graphics__sget_LEFT ; jsig >I
    push rax
    call f_Graphics__sget_TOP ; jsig >I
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
f_GDWorldImage__s_tint_2__pII: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 56
    call f_GDWorldImage__clinit ; jsig >I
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
    mov rax, 4294967295
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-24]
    cmp rax, rcx
    jne .L1
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-16]
    push 24
    call f_jiushr ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push 24
    call f_jiushr ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push 255
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov [rbp-32], rax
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
    push 16
    call f_jishr ; jsig II>I
    add rsp, 16
    and rax, 255
    push rax
    push qword [rbp-24]
    push 16
    call f_jishr ; jsig II>I
    add rsp, 16
    and rax, 255
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push 255
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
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
    push 8
    call f_jishr ; jsig II>I
    add rsp, 16
    and rax, 255
    push rax
    push qword [rbp-24]
    push 8
    call f_jishr ; jsig II>I
    add rsp, 16
    and rax, 255
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push 255
    call f_jidiv ; jsig II>I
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
    mov rax, [rbp-16]
    and rax, 255
    push rax
    mov rax, [rbp-24]
    and rax, 255
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push 255
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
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
    push qword [rbp-32]
    push 24
    call f_jishl ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-40]
    push 16
    call f_jishl ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    push qword [rbp-48]
    push 8
    call f_jishl ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    or rax, rcx
    or rax, [rbp-56]
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDWorldImage__m_draw_6__pOIIIII__xGraphics_int_int_int_int_int: ; jsig IIIIIII>I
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
    push qword [rbp+64]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    mov rax, 4294967295
    movsxd rax, eax
    push rax
    call f_jm_draw_7__hOIIIIII__xGraphics_int_int_int_int_int_int ; jsig IIIIIIII>I
    add rsp, 64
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
f_GDWorldImage__m_draw_7__pOIIIIII__xGraphics_int_int_int_int_int_int: ; jsig IIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 184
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
    cmp qword [rbp-48], 0
    jle .L2
    cmp qword [rbp-56], 0
    jg .L1
.L2:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-40]
    push 360
    call f_Math__s_floorMod_2__hII ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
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
    push qword [rbp+72]
    call f_GDWorldImage__uget_suppliedFrame ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    cmp qword [rbp-72], 0
    jne .L5
    mov rax, [rbp-48]
    push rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L5
    mov rax, [rbp-56]
    push rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L5
    mov rax, 4294967295
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-64]
    cmp rax, rcx
    jne .L5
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
    push qword [rbp-16]
    push qword [rbp+72]
    call f_GDWorldImage__uget_original ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-48]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-48]
    push qword [rbp-56]
    push 1
    call f_jm_drawRGB_8__hAIIIIIIZ__xintA_int_int_int_int_int_int_boolean ; jsig IIIIIIIII>I
    add rsp, 72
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
.L4:
    push qword [rbp-8]
    push qword [rbp+72]
    call f_GDWorldImage__uget_suppliedFrame ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L9
    mov rax, 4294967295
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-64]
    cmp rax, rcx
    jne .L12
    cmp qword [rbp-72], 0
    jne .L12
    mov rax, [rbp-48]
    push rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L12
    mov rax, [rbp-56]
    push rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L11
.L12:
    mov rax, [rbp-48]
    imul rax, [rbp-56]
    cmp rax, 1048576
    jle .L9
.L11:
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
    push qword [rbp-24]
    push qword [rbp-16]
    call f_jm_getClipX_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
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
    push qword [rbp-32]
    push qword [rbp-16]
    call f_jm_getClipY_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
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
    mov rax, [rbp-24]
    push rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-16]
    call f_jm_getClipX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getClipWidth_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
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
    mov rax, [rbp-32]
    push rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-16]
    call f_jm_getClipY_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getClipHeight_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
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
    mov rax, [rbp-80]
    cmp rax, [rbp-96]
    jge .L17
    mov rax, [rbp-88]
    cmp rax, [rbp-104]
    jge .L17
    push qword [rbp-16]
    push qword [rbp+72]
    call f_GDWorldImage__uget_source ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-80]
    sub rax, [rbp-24]
    movsxd rax, eax
    push rax
    mov rax, [rbp-88]
    sub rax, [rbp-32]
    movsxd rax, eax
    push rax
    mov rax, [rbp-96]
    sub rax, [rbp-80]
    movsxd rax, eax
    push rax
    mov rax, [rbp-104]
    sub rax, [rbp-88]
    movsxd rax, eax
    push rax
    push 0
    push qword [rbp-80]
    push qword [rbp-88]
    call f_Graphics__sget_LEFT ; jsig >I
    push rax
    call f_Graphics__sget_TOP ; jsig >I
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
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
.L17:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    cmp qword [rbp-72], 0
    jne .L19
    mov rax, [rbp-48]
    jmp .L20
.L19:
    mov rax, [rbp-48]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-56]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
.L20:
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
    cmp qword [rbp-72], 0
    jne .L22
    mov rax, [rbp-56]
    jmp .L23
.L22:
    mov rax, [rbp-80]
.L23:
    mov [rbp-88], rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-48]
    sub rax, [rbp-80]
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-96], rax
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
    mov rax, [rbp-32]
    push rax
    mov rax, [rbp-56]
    sub rax, [rbp-88]
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II>I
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
    jz .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
    push qword [rbp-8]
    mov rax, [rbp-96]
    add rax, [rbp-80]
    movsxd rax, eax
    push rax
    push qword [rbp-16]
    call f_jm_getClipX_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jle .L29
    mov rax, [rbp-104]
    add rax, [rbp-88]
    movsxd rax, eax
    push rax
    push qword [rbp-16]
    call f_jm_getClipY_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jle .L29
    mov rax, [rbp-96]
    push rax
    push qword [rbp-16]
    call f_jm_getClipX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getClipWidth_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L29
    mov rax, [rbp-104]
    push rax
    push qword [rbp-16]
    call f_jm_getClipY_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getClipHeight_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L27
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L30
.L26:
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
    push qword [rbp+72]
    call f_GDWorldImage__uget_original ; jsig I>I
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
    jz .L32
    push qword [rbp+72]
    push qword [rbp+72]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWorldImage__uset_original ; jsig II>I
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
    push qword [rbp+72]
    call f_GDWorldImage__uget_source ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_original ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp+72]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push 0
    push qword [rbp+72]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getRGB_7__hAIIIIII__xintA_int_int_int_int_int_int ; jsig IIIIIIII>I
    add rsp, 64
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
    push qword [rbp-8]
    push qword [rbp+72]
    call f_GDWorldImage__uget_rotated ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-80]
    imul rax, [rbp-88]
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
    jz .L37
    push qword [rbp+72]
    mov rax, [rbp-80]
    imul rax, [rbp-88]
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWorldImage__uset_rotated ; jsig II>I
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
.L37:
    cmp qword [g_jexc], 0
    je .L40
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L40:
.L39:
    push qword [rbp-8]
    push qword [rbp+72]
    call f_GDWorldImage__uget_lastAngle ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-72]
    jne .L44
    push qword [rbp+72]
    call f_GDWorldImage__uget_lastWidth ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-48]
    jne .L44
    push qword [rbp+72]
    call f_GDWorldImage__uget_lastHeight ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-56]
    jne .L44
    push qword [rbp+72]
    call f_GDWorldImage__uget_lastTint ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-64]
    je .L42
.L44:
    mov eax, 1
    jmp .L43
.L42:
    xor eax, eax
.L43:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L41
    mov rax, [rbp-72]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_cos_1 ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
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
    mov rax, [rbp-72]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_sin_1 ; jsig I>I
    add rsp, 8
    mov [rbp-120], rax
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
    xor eax, eax
    mov [rbp-128], rax
    mov rax, 1
    mov [rbp-136], rax
.L47:
    cmp qword [rbp-136], 0
    jnz .L49
    mov rax, [rbp-128]
    add rax, 1
    movsxd rax, eax
    mov [rbp-128], rax
.L49:
    mov qword [rbp-136], 0
    mov rax, [rbp-128]
    cmp rax, [rbp-88]
    jl .L50
    jmp .L48
.L50:
    mov rax, [rbp-128]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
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
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-144], rax
    xor eax, eax
    mov [rbp-152], rax
    mov rax, 1
    mov [rbp-160], rax
.L51:
    cmp qword [rbp-160], 0
    jnz .L53
    mov rax, [rbp-152]
    add rax, 1
    movsxd rax, eax
    mov [rbp-152], rax
.L53:
    mov qword [rbp-160], 0
    mov rax, [rbp-152]
    cmp rax, [rbp-80]
    jl .L54
    jmp .L52
.L54:
    mov rax, [rbp-152]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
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
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-168], rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_width ; jsig I>I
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
    push rax
    mov rax, [rbp-112]
    mov rcx, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-120]
    mov rcx, [rbp-144]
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
    push qword [rbp+72]
    call f_GDWorldImage__uget_width ; jsig I>I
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
    mov rax, [rbp-48]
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
    call f_Math__s_floor_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-176], rax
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
    push qword [rbp+72]
    call f_GDWorldImage__uget_height ; jsig I>I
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
    push rax
    mov rax, [rbp-120]
    btc rax, 63
    mov rcx, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-112]
    mov rcx, [rbp-144]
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
    push qword [rbp+72]
    call f_GDWorldImage__uget_height ; jsig I>I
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
    mov rax, [rbp-56]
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
    call f_Math__s_floor_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-184], rax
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
    push qword [rbp+72]
    call f_GDWorldImage__uget_rotated ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-128]
    imul rax, [rbp-80]
    movsxd rax, eax
    add rax, [rbp-152]
    movsxd rax, eax
    push rax
    cmp qword [rbp-176], 0
    jl .L59
    cmp qword [rbp-184], 0
    jl .L59
    mov rax, [rbp-176]
    push rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L59
    mov rax, [rbp-184]
    push rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L57
.L59:
    xor eax, eax
    jmp .L58
.L57:
    push qword [rbp+72]
    call f_GDWorldImage__uget_original ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-184]
    push rax
    push qword [rbp+72]
    call f_GDWorldImage__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    add rax, [rbp-176]
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-64]
    call f_GDWorldImage__s_tint_2__hII__xint_int ; jsig II>I
    add rsp, 16
.L58:
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    jmp .L51
.L52:
    jmp .L47
.L48:
    push qword [rbp+72]
    push qword [rbp-48]
    call f_GDWorldImage__uset_lastWidth ; jsig II>I
    add rsp, 16
    push qword [rbp+72]
    push qword [rbp-56]
    call f_GDWorldImage__uset_lastHeight ; jsig II>I
    add rsp, 16
    push qword [rbp+72]
    push qword [rbp-72]
    call f_GDWorldImage__uset_lastAngle ; jsig II>I
    add rsp, 16
    push qword [rbp+72]
    push qword [rbp-64]
    call f_GDWorldImage__uset_lastTint ; jsig II>I
    add rsp, 16
.L41:
    push qword [rbp-16]
    push qword [rbp+72]
    call f_GDWorldImage__uget_rotated ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-80]
    push qword [rbp-96]
    push qword [rbp-104]
    push qword [rbp-80]
    push qword [rbp-88]
    push 1
    call f_jm_drawRGB_8__hAIIIIIIZ__xintA_int_int_int_int_int_int_boolean ; jsig IIIIIIIII>I
    add rsp, 72
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L61
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L61:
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

; jclass Source extends Object
; jouter Source GDWorldImage
section .data
g_Source__sinit: dq 0
section .text
f_Source__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_Source__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_Source__sinit], 1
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
f_Source__initFields: ; jsig I>I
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
f_Source__init_0: ; jsig I>I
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
    call f_Source__initFields ; jsig I>I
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
f_Source__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_Source__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_Source
    push jsize_Source
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_Source__init_0 ; jsig I>I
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
; jstr 885bf69dc0168f362443 1 47
f_Source__m_load_1__pS: ; jsig II>I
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
    lea rax, [jlso_885bf69dc0168f362443]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_Image__s_createImage_1 ; jsig I>I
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

