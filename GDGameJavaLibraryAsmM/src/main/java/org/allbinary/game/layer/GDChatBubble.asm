; Generated Code Do Not Modify
; jpackage org.allbinary.game.layer

; jclass GDChatBubble extends Object
; jfield GDChatBubble background tag message title lines x y width height style nameStyle nameLayers pixels heading
; jreflect GDChatBubble background:18:int tag:18:int message:2:String title:2:String lines:2:String[] x:2:int y:2:int width:2:int height:2:int style:18:GDRichText nameStyle:18:GDRichText nameLayers:2:GDGameLayer[] pixels:2:int[] heading:2:int[]
; jprim GDChatBubble background tag x y width height
; jfref GDChatBubble message:String title:String lines:String[] style:GDRichText nameStyle:GDRichText nameLayers:GDGameLayer[] pixels:int[] heading:int[]
section .data
g_GDChatBubble__sinit: dq 0
g_GDChatBubble__sv_NONE: dq 0
section .text
f_GDChatBubble__sget_NONE: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDChatBubble__clinit ; jsig >I
    push qword [g_GDChatBubble__sv_NONE]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDChatBubble__sset_NONE: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDChatBubble__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDChatBubble__sv_NONE]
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
; jstr d55c049a98d64724743e 11 50 53 53 59 50 53 53 59 50 53 53
; jstr d41d8cd98f00b204e980 0
f_GDChatBubble__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDChatBubble__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDChatBubble__sinit], 1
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
    lea rax, [g_GDChatBubble__sv_NONE]
    push rax
    lea rax, [jlso_d55c049a98d64724743e]
    shr rax, 3
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDChatBubble__new_2 ; jsig II>I
    add rsp, 16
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
; jstr d41d8cd98f00b204e980 0
f_GDChatBubble__initFields: ; jsig I>I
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
    call f_GDChatBubble__uset_message ; jsig II>I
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
    call f_GDChatBubble__uset_title ; jsig II>I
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
    call f_GDChatBubble__uset_lines ; jsig II>I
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
    call f_GDRichText__new_0 ; jsig >I
    push rax
    call f_GDChatBubble__uset_style ; jsig II>I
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
    call f_GDRichText__new_0 ; jsig >I
    push rax
    call f_GDChatBubble__uset_nameStyle ; jsig II>I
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
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_GDChatBubble__uset_nameLayers ; jsig II>I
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
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDChatBubble__uset_pixels ; jsig II>I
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
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDChatBubble__uset_heading ; jsig II>I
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
f_GDChatBubble__init_2: ; jsig III>I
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
    call f_GDChatBubble__initFields ; jsig I>I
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
    call f_GDRichText__s_rgb_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_GDChatBubble__uset_background ; jsig II>I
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
    push qword [rbp+32]
    push qword [rbp-24]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp+32]
    call f_GDChatBubble__uget_background ; jsig I>I
    add rsp, 8
    jmp .L5
.L4:
    push qword [rbp-24]
    call f_GDRichText__s_rgb_1__hS__xString ; jsig I>I
    add rsp, 8
.L5:
    push rax
    call f_GDChatBubble__uset_tag ; jsig II>I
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
f_GDChatBubble__new_2: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDChatBubble__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDChatBubble
    push jsize_GDChatBubble
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDChatBubble__init_2 ; jsig III>I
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
; jstr 8f7cbbbe0e8f898a6fa9 1 10
f_GDChatBubble__m_update_4__pIISS: ; jsig IIIII>I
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
    call f_GDChatBubble__uset_x ; jsig II>I
    add rsp, 16
    push qword [rbp+48]
    push qword [rbp-24]
    call f_GDChatBubble__uset_y ; jsig II>I
    add rsp, 16
    push qword [rbp+48]
    push qword [rbp-40]
    call f_GDChatBubble__uset_title ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDChatBubble__uget_message ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+48]
    push qword [rbp-32]
    call f_GDChatBubble__uset_message ; jsig II>I
    add rsp, 16
    push qword [rbp+48]
    push qword [rbp-32]
    lea rax, [jlso_8f7cbbbe0e8f898a6fa9]
    shr rax, 3
    push rax
    push -1
    call f_jm_split_2__hSI ; jsig III>I
    add rsp, 24
    push rax
    call f_GDChatBubble__uset_lines ; jsig II>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDChatBubble__m_nameLayer_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_GDChatBubble__uget_nameLayers ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    je .L4
    push qword [rbp+24]
    call f_GDChatBubble__uget_nameLayers ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cmp rax, [rbp-16]
    je .L2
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
    push qword [rbp+24]
    push 1
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
    push 0
    mov rax, [rbp-16]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-24]
    push rax
    call f_GDChatBubble__uset_nameLayers ; jsig II>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDChatBubble__m_paint_2__pOO__xGraphics_GDGameLayer: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    call f_GDChatBubble__uget_style ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDChatBubble__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    cmp rax, 4
    jle .L1
    mov rax, 16
    jmp .L2
.L1:
    mov rax, 20
.L2:
    push rax
    call f_jsetf_size__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig II>I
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
    push qword [rbp+32]
    call f_GDChatBubble__uget_style ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jsetf_color__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig II>I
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
    push 100
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    add rax, 48
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-32], rax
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
    push 60
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    add rax, 36
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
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
    push qword [rbp+32]
    call f_GDChatBubble__uget_x ; jsig I>I
    add rsp, 8
    sub rax, 32
    movsxd rax, eax
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+32]
    call f_GDChatBubble__uget_y ; jsig I>I
    add rsp, 8
    sub rax, 24
    movsxd rax, eax
    sub rax, [rbp-40]
    movsxd rax, eax
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    mov rax, [rbp-32]
    push rax
    push qword [rbp+32]
    call f_GDChatBubble__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L10
    mov rax, [rbp-40]
    push rax
    push qword [rbp+32]
    call f_GDChatBubble__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L8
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
    push qword [rbp+32]
    push qword [rbp-32]
    call f_GDChatBubble__uset_width ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-40]
    call f_GDChatBubble__uset_height ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    mov rax, [rbp-40]
    add rax, 24
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-32]
    imul rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDChatBubble__uset_pixels ; jsig II>I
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
    xor eax, eax
    mov [rbp-64], rax
    mov rax, 1
    mov [rbp-72], rax
.L12:
    cmp qword [rbp-72], 0
    jnz .L14
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    mov [rbp-64], rax
.L14:
    mov qword [rbp-72], 0
    mov rax, [rbp-40]
    add rax, 24
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-64]
    cmp rax, rcx
    jl .L15
    jmp .L13
.L15:
    push 0
    mov rax, 10
    push rax
    push qword [rbp-64]
    mov rax, [rbp-40]
    sub rax, 1
    movsxd rax, eax
    sub rax, [rbp-64]
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
    mov rax, [rbp-64]
    cmp rax, [rbp-40]
    jge .L16
    mov rax, 10
    push rax
    mov rax, [rbp-80]
    imul rax, [rbp-80]
    movsxd rax, eax
    mov rcx, rax
    mov rax, 100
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
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    jmp .L17
.L16:
    xor eax, eax
.L17:
    mov [rbp-88], rax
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
    mov rax, [rbp-64]
    cmp rax, [rbp-40]
    jge .L19
    mov rax, [rbp-88]
    jmp .L20
.L19:
    mov rax, 32
.L20:
    mov [rbp-96], rax
    mov rax, [rbp-64]
    cmp rax, [rbp-40]
    jge .L21
    mov rax, [rbp-32]
    sub rax, [rbp-88]
    movsxd rax, eax
    jmp .L22
.L21:
    mov rax, 32
    add rax, [rbp-40]
    movsxd rax, eax
    add rax, 24
    movsxd rax, eax
    sub rax, [rbp-64]
    movsxd rax, eax
.L22:
    mov [rbp-104], rax
    mov rax, [rbp-96]
    mov [rbp-112], rax
    mov rax, 1
    mov [rbp-120], rax
.L23:
    cmp qword [rbp-120], 0
    jnz .L25
    mov rax, [rbp-112]
    add rax, 1
    movsxd rax, eax
    mov [rbp-112], rax
.L25:
    mov qword [rbp-120], 0
    mov rax, [rbp-112]
    cmp rax, [rbp-104]
    jl .L26
    jmp .L24
.L26:
    push qword [rbp+32]
    call f_GDChatBubble__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-64]
    imul rax, [rbp-32]
    movsxd rax, eax
    add rax, [rbp-112]
    movsxd rax, eax
    push rax
    mov rax, 4278190080
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    call f_GDChatBubble__uget_background ; jsig I>I
    add rsp, 8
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
    jz .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L27:
    jmp .L23
.L24:
    jmp .L12
.L13:
.L7:
    push qword [rbp-16]
    push qword [rbp+32]
    call f_GDChatBubble__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-32]
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-32]
    mov rax, [rbp-40]
    add rax, 24
    movsxd rax, eax
    push rax
    push 1
    call f_jm_drawRGB_8__hAIIIIIIZ__xintA_int_int_int_int_int_int_boolean ; jsig IIIIIIIII>I
    add rsp, 72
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDChatBubble__uget_title ; jsig I>I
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
    jz .L29
    mov rax, 15
    push rax
    push qword [rbp+32]
    call f_GDChatBubble__uget_title ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    imul rax, rax, 10
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-64], rax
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
    push qword [rbp+32]
    call f_GDChatBubble__uget_heading ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-64]
    imul rax, rax, 24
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
    jz .L31
    push qword [rbp+32]
    mov rax, [rbp-64]
    imul rax, rax, 24
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDChatBubble__uset_heading ; jsig II>I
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
    xor eax, eax
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L33:
    cmp qword [rbp-80], 0
    jnz .L35
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
.L35:
    mov qword [rbp-80], 0
    push qword [rbp-8]
    mov rax, [rbp-72]
    push rax
    push qword [rbp+32]
    call f_GDChatBubble__uget_heading ; jsig I>I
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
    jnz .L36
    jmp .L34
.L36:
    push qword [rbp+32]
    call f_GDChatBubble__uget_heading ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    mov rax, 4278190080
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    call f_GDChatBubble__uget_tag ; jsig I>I
    add rsp, 8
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
    jz .L37
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L37:
    jmp .L33
.L34:
    cmp qword [g_jexc], 0
    je .L38
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L38:
    jmp .L39
.L31:
    cmp qword [g_jexc], 0
    je .L40
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L40:
.L39:
    push qword [rbp-16]
    push qword [rbp+32]
    call f_GDChatBubble__uget_heading ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-64]
    mov rax, [rbp-48]
    sub rax, 3
    movsxd rax, eax
    push rax
    mov rax, [rbp-56]
    sub rax, 15
    movsxd rax, eax
    push rax
    push qword [rbp-64]
    push 24
    push 1
    call f_jm_drawRGB_8__hAIIIIIIZ__xintA_int_int_int_int_int_int_boolean ; jsig IIIIIIIII>I
    add rsp, 72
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
    push qword [rbp+32]
    call f_GDChatBubble__uget_nameLayers ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L42
    push qword [rbp+32]
    call f_GDChatBubble__uget_nameStyle ; jsig I>I
    add rsp, 8
    push rax
    push 15
    call f_jsetf_size__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig II>I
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
    push qword [rbp+32]
    call f_GDChatBubble__uget_nameStyle ; jsig I>I
    add rsp, 8
    push rax
    push 16777215
    call f_jsetf_color__of_org_dallbinary_dgame_dlayer_dGDRichText ; jsig II>I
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
    push qword [rbp+32]
    call f_GDChatBubble__uget_nameStyle ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp+32]
    call f_GDChatBubble__uget_nameLayers ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-48]
    add rax, 4
    movsxd rax, eax
    push rax
    mov rax, [rbp-56]
    sub rax, 12
    movsxd rax, eax
    push rax
    call f_jm_paint_4__hOOII ; jsig IIIII>I
    add rsp, 40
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
    jmp .L46
.L42:
    cmp qword [g_jexc], 0
    je .L47
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L47:
.L46:
    jmp .L48
.L29:
    cmp qword [g_jexc], 0
    je .L49
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L49:
.L48:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDChatBubble__uget_style ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    mov rax, [rbp-48]
    add rax, 24
    movsxd rax, eax
    push rax
    mov rax, [rbp-56]
    add rax, 18
    movsxd rax, eax
    push rax
    call f_jm_paint_4__hOOII__xGraphics_GDGameLayer_int_int ; jsig IIIII>I
    add rsp, 40
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L50
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_fallback_1__hO__xGraphics__of_org_dallbinary_dgame_dlayer_dGDChatBubble ; jsig II>I
    add rsp, 16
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
    jmp .L52
.L50:
    cmp qword [g_jexc], 0
    je .L53
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L53:
.L52:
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
f_GDChatBubble__m_fallback_1__pO__xGraphics: ; jsig II>I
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
    push qword [rbp-16]
    call f_jm_getFont_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp-24]
    call f_jm_getHeight_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp-24]
    push qword [rbp+24]
    call f_GDChatBubble__uget_title ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_stringWidth_1__hS__xString ; jsig II>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    push qword [rbp+24]
    call f_GDChatBubble__uget_lines ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    xor eax, eax
    mov [rbp-64], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
.L5:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    mov rax, [rbp-64]
    push rax
    push qword [rbp-56]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L7
    jmp .L6
.L7:
    push qword [rbp-56]
    push qword [rbp-64]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
    push qword [rbp-80]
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
    inc qword [rbp-64]
    lea rax, [rbp-40]
    push rax
    push qword [rbp-40]
    push qword [rbp-24]
    push qword [rbp-80]
    call f_jm_stringWidth_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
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
    jmp .L5
.L6:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+24]
    call f_GDChatBubble__uget_x ; jsig I>I
    add rsp, 8
    sub rax, 32
    movsxd rax, eax
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+24]
    call f_GDChatBubble__uget_y ; jsig I>I
    add rsp, 8
    sub rax, 24
    movsxd rax, eax
    push rax
    push qword [rbp+24]
    call f_GDChatBubble__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-16]
    call f_jm_getColor_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDChatBubble__uget_background ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setColor_1__hI__xint ; jsig II>I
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
    push qword [rbp-16]
    push qword [rbp-48]
    push qword [rbp-56]
    mov rax, [rbp-40]
    add rax, 48
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+24]
    call f_GDChatBubble__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    add rax, 36
    movsxd rax, eax
    push rax
    push 20
    push 20
    call f_jm_fillRoundRect_6__hIIIIII__xint_int_int_int_int_int ; jsig IIIIIII>I
    add rsp, 56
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
    xor eax, eax
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L14:
    cmp qword [rbp-80], 0
    jnz .L16
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
.L16:
    mov qword [rbp-80], 0
    cmp qword [rbp-72], 25
    jl .L17
    jmp .L15
.L17:
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDChatBubble__uget_x ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDChatBubble__uget_y ; jsig I>I
    add rsp, 8
    sub rax, [rbp-72]
    movsxd rax, eax
    push rax
    push qword [rbp+24]
    call f_GDChatBubble__uget_x ; jsig I>I
    add rsp, 8
    add rax, [rbp-72]
    movsxd rax, eax
    push rax
    push qword [rbp+24]
    call f_GDChatBubble__uget_y ; jsig I>I
    add rsp, 8
    sub rax, [rbp-72]
    movsxd rax, eax
    push rax
    call f_jm_drawLine_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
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
    jmp .L14
.L15:
    push qword [rbp-16]
    push 0
    call f_jm_setColor_1__hI__xint ; jsig II>I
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
    xor eax, eax
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L20:
    cmp qword [rbp-80], 0
    jnz .L22
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
.L22:
    mov qword [rbp-80], 0
    push qword [rbp-8]
    mov rax, [rbp-72]
    push rax
    push qword [rbp+24]
    call f_GDChatBubble__uget_lines ; jsig I>I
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
    jnz .L23
    jmp .L21
.L23:
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDChatBubble__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-48]
    add rax, 24
    movsxd rax, eax
    push rax
    mov rax, [rbp-56]
    add rax, 18
    movsxd rax, eax
    push rax
    mov rax, [rbp-72]
    imul rax, [rbp-32]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_Graphics__sget_LEFT ; jsig >I
    push rax
    call f_Graphics__sget_TOP ; jsig >I
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jm_drawString_4__hSIII__xString_int_int_int ; jsig IIIII>I
    add rsp, 40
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
    jmp .L20
.L21:
    cmp qword [g_jexc], 0
    je .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDChatBubble__uget_title ; jsig I>I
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
    jz .L26
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDChatBubble__uget_tag ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setColor_1__hI__xint ; jsig II>I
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
    push qword [rbp-16]
    mov rax, [rbp-48]
    sub rax, 3
    movsxd rax, eax
    push rax
    mov rax, [rbp-56]
    push rax
    push qword [rbp-32]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    push qword [rbp+24]
    call f_GDChatBubble__uget_title ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_stringWidth_1__hS__xString ; jsig II>I
    add rsp, 16
    add rax, 16
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    add rax, 6
    movsxd rax, eax
    push rax
    push 10
    push 10
    call f_jm_fillRoundRect_6__hIIIIII__xint_int_int_int_int_int ; jsig IIIIIII>I
    add rsp, 56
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
    push qword [rbp-16]
    push 16777215
    call f_jm_setColor_1__hI__xint ; jsig II>I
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
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDChatBubble__uget_title ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-48]
    add rax, 4
    movsxd rax, eax
    push rax
    mov rax, [rbp-56]
    push rax
    push qword [rbp-32]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    add rax, 3
    movsxd rax, eax
    push rax
    call f_Graphics__sget_LEFT ; jsig >I
    push rax
    call f_Graphics__sget_TOP ; jsig >I
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jm_drawString_4__hSIII__xString_int_int_int ; jsig IIIII>I
    add rsp, 40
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
    jmp .L31
.L26:
    cmp qword [g_jexc], 0
    je .L32
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L32:
.L31:
    push qword [rbp-16]
    push qword [rbp-64]
    call f_jm_setColor_1__hI__xint ; jsig II>I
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

