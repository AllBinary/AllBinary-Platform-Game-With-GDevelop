; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDSettingsDialog extends Object
; jfield GDSettingsDialog pause freeze save closeOnEscape title storage resetLabel bounds buttons rows categories page selection first previousScale lastInput changed moved closed clicked
; jreflect GDSettingsDialog pause:18:boolean freeze:18:boolean save:18:boolean closeOnEscape:18:boolean title:18:String storage:18:String resetLabel:18:String bounds:18:int[] buttons:18:String[] rows:18:ArrayList categories:18:ArrayList page:2:int selection:2:int first:2:int previousScale:2:double lastInput:2:long changed:2:long moved:2:long closed:2:long clicked:2:String
; jprim GDSettingsDialog pause freeze save closeOnEscape page selection first previousScale lastInput changed moved closed
; jfref GDSettingsDialog title:String storage:String resetLabel:String bounds:int[] buttons:String[] rows:ArrayList categories:ArrayList clicked:String
section .data
g_GDSettingsDialog__sinit: dq 0
g_GDSettingsDialog__sv_EMPTY: dq 0
section .text
f_GDSettingsDialog__sget_EMPTY: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDSettingsDialog__clinit ; jsig >I
    push qword [g_GDSettingsDialog__sv_EMPTY]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDSettingsDialog__sset_EMPTY: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDSettingsDialog__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDSettingsDialog__sv_EMPTY]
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
g_GDSettingsDialog__sv_SLIDER: dq 0
section .text
f_GDSettingsDialog__sget_SLIDER: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDSettingsDialog__clinit ; jsig >I
    mov rax, [g_GDSettingsDialog__sv_SLIDER]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDSettingsDialog__sset_SLIDER: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDSettingsDialog__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDSettingsDialog__sv_SLIDER], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDSettingsDialog__sv_TOGGLE: dq 0
section .text
f_GDSettingsDialog__sget_TOGGLE: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDSettingsDialog__clinit ; jsig >I
    mov rax, [g_GDSettingsDialog__sv_TOGGLE]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDSettingsDialog__sset_TOGGLE: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDSettingsDialog__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDSettingsDialog__sv_TOGGLE], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDSettingsDialog__sv_CHOICE: dq 0
section .text
f_GDSettingsDialog__sget_CHOICE: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDSettingsDialog__clinit ; jsig >I
    mov rax, [g_GDSettingsDialog__sv_CHOICE]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDSettingsDialog__sset_CHOICE: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDSettingsDialog__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDSettingsDialog__sv_CHOICE], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr d41d8cd98f00b204e980 0
f_GDSettingsDialog__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDSettingsDialog__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDSettingsDialog__sinit], 1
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
    lea rax, [g_GDSettingsDialog__sv_EMPTY]
    push rax
    push 0
    push 0
    push 0
    push 0
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    push 0
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSettingsDialog__new_9 ; jsig IIIIIIIII>I
    add rsp, 72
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
    mov qword [g_GDSettingsDialog__sv_SLIDER], 0
    mov qword [g_GDSettingsDialog__sv_TOGGLE], 1
    mov qword [g_GDSettingsDialog__sv_CHOICE], 2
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
f_GDSettingsDialog__initFields: ; jsig I>I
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
    call f_GDSettingsDialog__uset_rows ; jsig II>I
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
    call f_GDSettingsDialog__uset_categories ; jsig II>I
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
    call f_GDSettingsDialog__uset_previousScale ; jsig II>I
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
    call f_GDSettingsDialog__uset_lastInput ; jsig II>I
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
    push -1
    call f_GDSettingsDialog__uset_changed ; jsig II>I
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
    push -1
    call f_GDSettingsDialog__uset_moved ; jsig II>I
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
    push -1
    call f_GDSettingsDialog__uset_closed ; jsig II>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDSettingsDialog__uset_clicked ; jsig II>I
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
f_GDSettingsDialog__init_9: ; jsig IIIIIIIIII>I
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
    push qword [rbp+88]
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
    push qword [rbp+88]
    call f_GDSettingsDialog__initFields ; jsig I>I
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
    push qword [rbp+88]
    push qword [rbp-16]
    call f_GDSettingsDialog__uset_pause ; jsig II>I
    add rsp, 16
    push qword [rbp+88]
    push qword [rbp-24]
    call f_GDSettingsDialog__uset_freeze ; jsig II>I
    add rsp, 16
    push qword [rbp+88]
    push qword [rbp-32]
    call f_GDSettingsDialog__uset_save ; jsig II>I
    add rsp, 16
    push qword [rbp+88]
    push qword [rbp-40]
    call f_GDSettingsDialog__uset_closeOnEscape ; jsig II>I
    add rsp, 16
    push qword [rbp+88]
    push qword [rbp-48]
    call f_GDSettingsDialog__uset_title ; jsig II>I
    add rsp, 16
    push qword [rbp+88]
    push qword [rbp-56]
    call f_GDSettingsDialog__uset_storage ; jsig II>I
    add rsp, 16
    push qword [rbp+88]
    push qword [rbp-64]
    call f_GDSettingsDialog__uset_resetLabel ; jsig II>I
    add rsp, 16
    push qword [rbp+88]
    push qword [rbp-72]
    call f_GDSettingsDialog__uset_bounds ; jsig II>I
    add rsp, 16
    push qword [rbp+88]
    push qword [rbp-80]
    call f_GDSettingsDialog__uset_buttons ; jsig II>I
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
f_GDSettingsDialog__new_9: ; jsig IIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDSettingsDialog__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDSettingsDialog
    push jsize_GDSettingsDialog
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+80]
    push qword [rbp+72]
    push qword [rbp+64]
    push qword [rbp+56]
    push qword [rbp+48]
    push qword [rbp+40]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDSettingsDialog__init_9 ; jsig IIIIIIIIII>I
    add rsp, 80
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
f_GDSettingsDialog__m_add_4__pOOSS__xGDInstructionState_GDSettingsDialog_Item_String_String: ; jsig IIIII>I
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
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    push qword [rbp+48]
    call f_GDSettingsDialog__uget_rows ; jsig I>I
    add rsp, 8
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
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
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
    mov [rbp-72], rax
.L3:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L5
    jmp .L4
.L5:
    push qword [rbp-64]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp-80]
    call f_jgetf_item__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iRow ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_id__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jgetf_id__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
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
    jmp .L3
.L4:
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
    push qword [rbp-16]
    call f_jgetf_dialogs__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp+48]
    push qword [rbp-24]
    call f_jm_register_3__hOOO__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iValues ; jsig IIII>I
    add rsp, 32
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I>I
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
    push qword [rbp+48]
    call f_GDSettingsDialog__uget_rows ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    push qword [rbp-32]
    push qword [rbp-40]
    call f_GDSettingsDialog_Row__new_3 ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_add_1__hO__xGDSettingsDialog_Row ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp+48]
    call f_GDSettingsDialog__uget_categories ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    push qword [rbp+48]
    call f_GDSettingsDialog__uget_categories ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_add_1__hS ; jsig II>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDSettingsDialog__m_slider_9__pOSSDDDDSS__xGDInstructionState_String_String_double_double_double_double_String_String: ; jsig IIIIIIIIII>I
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
    push qword [rbp+88]
    push qword [rbp-16]
    call f_GDSettingsDialog__sget_SLIDER ; jsig >I
    push rax
    push qword [rbp-24]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-64]
    push qword [rbp-56]
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_GDSettingsDialog_Item__new_8 ; jsig IIIIIIII>I
    add rsp, 64
    push rax
    push qword [rbp-32]
    push qword [rbp-80]
    call f_jm_add_4__hOOSS__xGDInstructionState_GDSettingsDialog_Item_String_String__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig IIIII>I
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
; jstr d41d8cd98f00b204e980 0
f_GDSettingsDialog__m_toggle_5__pOSSZS__xGDInstructionState_String_String_boolean_String: ; jsig IIIIII>I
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
    call f_GDSettingsDialog__sget_TOGGLE ; jsig >I
    push rax
    push qword [rbp-24]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    cmp qword [rbp-40], 0
    jz .L1
    mov rax, 1
    jmp .L2
.L1:
    xor eax, eax
.L2:
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push 0
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDSettingsDialog_Item__new_8 ; jsig IIIIIIII>I
    add rsp, 64
    push rax
    push qword [rbp-32]
    push qword [rbp-48]
    call f_jm_add_4__hOOSS__xGDInstructionState_GDSettingsDialog_Item_String_String__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig IIIII>I
    add rsp, 40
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
; jstr 13edf26cbccaba686359 1 44
; jstr d41d8cd98f00b204e980 0
f_GDSettingsDialog__m_choice_6__pOSSSIS__xGDInstructionState_String_String_String_int_String: ; jsig IIIIIII>I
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
    push qword [rbp-40]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_jm_split_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
    push qword [rbp-64]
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
    push qword [rbp+64]
    push qword [rbp-16]
    call f_GDSettingsDialog__sget_CHOICE ; jsig >I
    push rax
    push qword [rbp-24]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-64]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-48]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-64]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDSettingsDialog_Item__new_8 ; jsig IIIIIIII>I
    add rsp, 64
    push rax
    push qword [rbp-32]
    push qword [rbp-56]
    call f_jm_add_4__hOOSS__xGDInstructionState_GDSettingsDialog_Item_String_String__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig IIIII>I
    add rsp, 40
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
f_GDSettingsDialog__m_describe_2__pSS: ; jsig III>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_rows ; jsig I>I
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
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
.L3:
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
    jnz .L5
    jmp .L4
.L5:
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
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jgetf_item__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iRow ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_id__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    push qword [rbp-64]
    push qword [rbp-24]
    call f_jsetf_description__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iRow ; jsig II>I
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
    jmp .L3
.L4:
    push qword [rbp-32]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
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
; jstr d41d8cd98f00b204e980 0
f_GDSettingsDialog__m_reset_1__pO__xGDGameLayer: ; jsig II>I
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
    call f_GDSettingsDialog__uget_rows ; jsig I>I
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
    push qword [rbp+24]
    call f_GDSettingsDialog__uget_categories ; jsig I>I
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
    push qword [rbp+24]
    push -1
    call f_GDSettingsDialog__uset_lastInput ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push -1
    call f_GDSettingsDialog__uset_closed ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push -1
    call f_GDSettingsDialog__uset_moved ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push -1
    call f_GDSettingsDialog__uset_changed ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDSettingsDialog__uset_clicked ; jsig II>I
    add rsp, 16
    push qword [rbp-16]
    push 0
    call f_jm_setVisible_1__hZ ; jsig II>I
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
; jstr d41d8cd98f00b204e980 0
f_GDSettingsDialog__m_open_2__pOO__xGDInstructionState_GDGameLayer: ; jsig III>I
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
    push qword [rbp-24]
    call f_jm_isVisible_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L2
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_freeze ; jsig I>I
    add rsp, 8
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
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jgetf_timeScale__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSettingsDialog__uset_previousScale ; jsig II>I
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
    push qword [rbp-16]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jsetf_timeScale__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig II>I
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
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_pause ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp-16]
    call f_jgetf_dialogs__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_storage ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_active__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iValues ; jsig II>I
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
.L8:
    push qword [rbp+32]
    push 0
    call f_GDSettingsDialog__uset_page ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push 0
    call f_GDSettingsDialog__uset_selection ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push 0
    call f_GDSettingsDialog__uset_first ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_frameIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSettingsDialog__uset_lastInput ; jsig II>I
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
    push qword [rbp+32]
    push -1
    call f_GDSettingsDialog__uset_closed ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDSettingsDialog__uset_clicked ; jsig II>I
    add rsp, 16
    push qword [rbp-24]
    push 1
    call f_jm_setVisible_1__hZ ; jsig II>I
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
f_GDSettingsDialog__m_close_2__pOO__xGDInstructionState_GDGameLayer: ; jsig III>I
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
    call f_GDSettingsDialog__uget_freeze ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-16]
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_previousScale ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_timeScale__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig II>I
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
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_frameIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSettingsDialog__uset_closed ; jsig II>I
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
    push qword [rbp-24]
    push 0
    call f_jm_setVisible_1__hZ ; jsig II>I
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
f_GDSettingsDialog__m_page_0: ; jsig I>I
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
    call f_GDSettingsDialog__uget_page ; jsig I>I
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
f_GDSettingsDialog__m_rowCount_0: ; jsig I>I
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
    call f_GDSettingsDialog__uget_rows ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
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
f_GDSettingsDialog__m_wasClosed_1__pL: ; jsig II>I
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
    call f_GDSettingsDialog__uget_closed ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-16]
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
f_GDSettingsDialog__m_moved_1__pL: ; jsig II>I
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
    call f_GDSettingsDialog__uget_moved ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-16]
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
f_GDSettingsDialog__m_changed_1__pL: ; jsig II>I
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
    call f_GDSettingsDialog__uget_changed ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-16]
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
f_GDSettingsDialog__m_clicked_1__pS: ; jsig II>I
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
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L1
    push qword [rbp+24]
    call f_GDSettingsDialog__uget_clicked ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_equalsIgnoreCase_1__hS ; jsig II>I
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
f_GDSettingsDialog__m_count_0: ; jsig I>I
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
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDSettingsDialog__uget_pause ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDSettingsDialog__uget_buttons ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDSettingsDialog__uget_categories ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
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
    jmp .L3
.L2:
    cmp qword [g_jexc], 0
    je .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
.L3:
    xor eax, eax
    mov [rbp-16], rax
    push qword [rbp+16]
    call f_GDSettingsDialog__uget_categories ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDSettingsDialog__uget_page ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-24], rax
    push qword [rbp-24]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    push qword [rbp+16]
    call f_GDSettingsDialog__uget_rows ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
.L8:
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
    jnz .L10
    jmp .L9
.L10:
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
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jgetf_category__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iRow ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    mov rax, [rbp-16]
    add rax, 1
    movsxd rax, eax
    mov [rbp-16], rax
    jmp .L13
.L12:
    cmp qword [g_jexc], 0
    je .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L14:
.L13:
    jmp .L8
.L9:
    push qword [rbp-32]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 9030ead928ecbb16a7d4 13 83 101 116 116 105 110 103 115 32 114 111 119 32
f_GDSettingsDialog__m_row_1__pI: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_GDSettingsDialog__uget_categories ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDSettingsDialog__uget_page ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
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
    xor eax, eax
    mov [rbp-32], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
    push qword [rbp+24]
    call f_GDSettingsDialog__uget_rows ; jsig I>I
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
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
.L4:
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
    jnz .L6
    jmp .L5
.L6:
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
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
    push qword [rbp-8]
    push qword [rbp-72]
    call f_jgetf_category__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iRow ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    lea rax, [rbp-32]
    push rax
    call f_jr_postinc ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-16]
    jne .L9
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
    push qword [rbp-8]
    push qword [rbp-72]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L11
.L8:
    cmp qword [g_jexc], 0
    je .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
.L11:
    jmp .L4
.L5:
    push qword [rbp-40]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
    lea rax, [jlso_9030ead928ecbb16a7d4]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_IndexOutOfBoundsException__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I>I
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
f_GDSettingsDialog__m_capacity_0: ; jsig I>I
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
    call f_GDSettingsDialog__uget_pause ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDSettingsDialog__uget_buttons ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 1
    push qword [rbp+16]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 22
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+16]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+16]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 6
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+16]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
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
f_GDSettingsDialog__m_top_1__pI: ; jsig II>I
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
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 4
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-16]
    push rax
    push qword [rbp+24]
    call f_GDSettingsDialog__uget_first ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+24]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 6
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDSettingsDialog__s_contains_4__pAIII: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 40
    call f_GDSettingsDialog__clinit ; jsig >I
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
    mov rax, [rbp-32]
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L1
    mov rax, [rbp-40]
    push rax
    push qword [rbp-16]
    mov rax, [rbp-24]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L1
    mov rax, [rbp-32]
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    mov rax, [rbp-24]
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
    jge .L1
    mov rax, [rbp-40]
    push rax
    push qword [rbp-16]
    mov rax, [rbp-24]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    mov rax, [rbp-24]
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
    jge .L1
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
f_GDSettingsDialog__m_adjust_3__pOOD__xGDInstructionState_GDSettingsDialog_Item_double: ; jsig IIII>I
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
    push qword [rbp-24]
    call f_jgetf_value__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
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
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_assign_1__hD__xdouble ; jsig II>I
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
    mov rax, [rbp-40]
    push rax
    push qword [rbp-24]
    call f_jgetf_value__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L6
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
    push qword [rbp+40]
    push qword [rbp-16]
    call f_jm_frameIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSettingsDialog__uset_changed ; jsig II>I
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
    push qword [rbp-16]
    call f_jgetf_dialogs__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp+40]
    push qword [rbp-24]
    call f_jm_write_3__hOOO__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iValues ; jsig IIII>I
    add rsp, 32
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
.L3:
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDSettingsDialog__m_select_2__pOI__xGDInstructionState_int: ; jsig III>I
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
    call f_GDSettingsDialog__uget_selection ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-24]
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_frameIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSettingsDialog__uset_moved ; jsig II>I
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
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDSettingsDialog__uset_selection ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push 0
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_first ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDSettingsDialog__uset_first ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_first ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_jm_capacity_0__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setge al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp+32]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_jm_capacity_0__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    add rax, 1
    movsxd rax, eax
    push rax
    call f_GDSettingsDialog__uset_first ; jsig II>I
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
; jstr 0dfbd70cabbc29508306 6 69 115 99 97 112 101
; jstr eefc319184bd4fce570e 2 85 112
; jstr b5d7817e114182faa7b2 1 119
; jstr c675e6b15e5c5d21a871 4 68 111 119 110
; jstr 3ec2a809ce5ffc324b96 1 115
; jstr 83e8d9416fbf007aa22e 6 82 101 116 117 114 110
; jstr 86e6ced8edcc390af9a2 5 83 112 97 99 101
; jstr 6861eefc7e645ef24ca7 4 76 101 102 116
; jstr 760f753576f2955b0074 1 97
; jstr f8241dd6e8e5f7836553 5 82 105 103 104 116
; jstr b5b7d0a2b302c16672d3 1 100
f_GDSettingsDialog__m_input_2__pOO__xGDInstructionState_GDGameLayer: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 128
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
    call f_GDSettingsDialog__uget_lastInput ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-32]
    sete al
    movzx eax, al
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
.L2:
    push qword [rbp+32]
    push qword [rbp-32]
    call f_GDSettingsDialog__uset_lastInput ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDSettingsDialog__uset_clicked ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jm_isVisible_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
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
    push qword [rbp-16]
    push qword [rbp-24]
    push 1
    call f_jm_dialogCoordinate_2__hOZ__xGDGameLayer_boolean ; jsig III>I
    add rsp, 24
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
    push qword [rbp-16]
    push qword [rbp-24]
    push 0
    call f_jm_dialogCoordinate_2__hOZ__xGDGameLayer_boolean ; jsig III>I
    add rsp, 24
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
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_closeOnEscape ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-16]
    lea rax, [jlso_0dfbd70cabbc29508306]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L11
.L12:
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_pause ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L9
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 11
    push qword [rbp-40]
    push qword [rbp-48]
    call f_GDSettingsDialog__s_contains_4__hAIII__xintA_int_int_int ; jsig IIII>I
    add rsp, 32
    test rax, rax
    jz .L9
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
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_close_2__hOO__xGDInstructionState_GDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig III>I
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L14
.L8:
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
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_pause ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 15
    push qword [rbp-40]
    push qword [rbp-48]
    call f_GDSettingsDialog__s_contains_4__hAIII__xintA_int_int_int ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L17
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_rows ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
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
    jz .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
.L20:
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
    jnz .L22
    jmp .L21
.L22:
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
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L23:
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-88]
    call f_jgetf_item__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iRow ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    call f_jgetf_item__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iRow ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_initial__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_adjust_3__hOOD__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig IIII>I
    add rsp, 32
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
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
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
    jmp .L26
.L17:
    cmp qword [g_jexc], 0
    je .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L27:
.L26:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_categories ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    cmp rax, 1
    jle .L29
    mov rax, [rbp-48]
    push rax
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 8
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L29
    mov rax, [rbp-48]
    push rax
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 8
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 10
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L29
    mov rax, [rbp-40]
    push rax
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 7
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L29
    mov eax, 1
    jmp .L30
.L29:
    xor eax, eax
.L30:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L28
    mov rax, [rbp-40]
    push rax
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 7
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 9
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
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
    push qword [rbp-8]
    mov rax, [rbp-56]
    push rax
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_categories ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L33
    mov rax, [rbp-56]
    push rax
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_page ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L33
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
    push qword [rbp+32]
    push qword [rbp-56]
    call f_GDSettingsDialog__uset_page ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push 0
    call f_GDSettingsDialog__uset_first ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push 0
    call f_GDSettingsDialog__uset_selection ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-32]
    call f_GDSettingsDialog__uset_moved ; jsig II>I
    add rsp, 16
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L37
.L28:
    cmp qword [g_jexc], 0
    je .L38
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L38:
.L37:
.L16:
    push qword [rbp+32]
    call f_jm_count_0__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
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
    cmp qword [rbp-56], 0
    jne .L40
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L40:
    push qword [rbp-8]
    push qword [rbp-16]
    lea rax, [jlso_eefc319184bd4fce570e]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L44
    push qword [rbp-16]
    lea rax, [jlso_b5d7817e114182faa7b2]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L42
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
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_selection ; jsig I>I
    add rsp, 8
    add rax, [rbp-56]
    movsxd rax, eax
    sub rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-56]
    call f_jirem ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_select_2__hOI__xGDInstructionState_int__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig III>I
    add rsp, 24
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
.L41:
    cmp qword [g_jexc], 0
    je .L47
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L47:
.L46:
    push qword [rbp-8]
    push qword [rbp-16]
    lea rax, [jlso_c675e6b15e5c5d21a871]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L51
    push qword [rbp-16]
    lea rax, [jlso_3ec2a809ce5ffc324b96]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L49
.L51:
    mov eax, 1
    jmp .L50
.L49:
    xor eax, eax
.L50:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L48
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_selection ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-56]
    call f_jirem ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_select_2__hOI__xGDInstructionState_int__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig III>I
    add rsp, 24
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
    jmp .L53
.L48:
    cmp qword [g_jexc], 0
    je .L54
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L54:
.L53:
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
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
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 5
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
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
    xor eax, eax
    mov [rbp-80], rax
    mov rax, [rbp-40]
    cmp rax, [rbp-64]
    jl .L57
    mov rax, [rbp-64]
    add rax, [rbp-72]
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-40]
    cmp rax, rcx
    jge .L57
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_first ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, 1
    mov [rbp-96], rax
.L58:
    cmp qword [rbp-96], 0
    jnz .L60
    mov rax, [rbp-88]
    add rax, 1
    movsxd rax, eax
    mov [rbp-88], rax
.L60:
    mov qword [rbp-96], 0
    push qword [rbp-8]
    mov rax, [rbp-88]
    push rax
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_first ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_jm_capacity_0__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig I>I
    add rsp, 8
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
    jnz .L61
    jmp .L59
.L61:
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp+32]
    push qword [rbp-88]
    call f_jm_top_1__hI__xint__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L63
    mov rax, [rbp-48]
    push rax
    push qword [rbp+32]
    push qword [rbp-88]
    call f_jm_top_1__hI__xint__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 6
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L63
    mov eax, 1
    jmp .L64
.L63:
    xor eax, eax
.L64:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L62
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-88]
    call f_jm_select_2__hOI__xGDInstructionState_int__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig III>I
    add rsp, 24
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
    mov qword [rbp-80], 1
    jmp .L59
    jmp .L66
.L62:
    cmp qword [g_jexc], 0
    je .L67
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L67:
.L66:
    jmp .L58
.L59:
    cmp qword [g_jexc], 0
    je .L68
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L68:
.L57:
    push qword [rbp-16]
    lea rax, [jlso_83e8d9416fbf007aa22e]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L71
    push qword [rbp-16]
    lea rax, [jlso_86e6ced8edcc390af9a2]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L69
.L71:
    mov eax, 1
    jmp .L70
.L69:
    xor eax, eax
.L70:
    mov [rbp-88], rax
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_pause ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L73
    cmp qword [rbp-80], 0
    jnz .L75
    cmp qword [rbp-88], 0
    jz .L74
.L75:
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_buttons ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_selection ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_GDSettingsDialog__uset_clicked ; jsig II>I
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
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_close_2__hOO__xGDInstructionState_GDGameLayer__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig III>I
    add rsp, 24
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
.L74:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L73:
    push qword [rbp-16]
    lea rax, [jlso_6861eefc7e645ef24ca7]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L80
    push qword [rbp-16]
    lea rax, [jlso_760f753576f2955b0074]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L78
.L80:
    mov eax, 1
    jmp .L79
.L78:
    xor eax, eax
.L79:
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L81
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L81:
    push qword [rbp-16]
    lea rax, [jlso_f8241dd6e8e5f7836553]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L84
    push qword [rbp-16]
    lea rax, [jlso_b5b7d0a2b302c16672d3]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L82
.L84:
    mov eax, 1
    jmp .L83
.L82:
    xor eax, eax
.L83:
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L85
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L85:
    cmp qword [rbp-80], 0
    jnz .L86
    cmp qword [rbp-96], 0
    jnz .L86
    cmp qword [rbp-104], 0
    jnz .L86
    cmp qword [rbp-88], 0
    jnz .L86
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L86:
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDSettingsDialog__uget_selection ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_row_1__hI__xint__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_item__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iRow ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L87
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L87:
    push qword [rbp-8]
    push qword [rbp-112]
    call f_jgetf_kind__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSettingsDialog__sget_TOGGLE ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L88
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-112]
    push qword [rbp-112]
    call f_jgetf_value__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L89
    xor eax, eax
    jmp .L90
.L89:
    mov rax, 1
.L90:
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jm_adjust_3__hOOD__xGDInstructionState_GDSettingsDialog_Item_double__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig IIII>I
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
    jmp .L94
.L93:
    push qword [rbp-8]
    push qword [rbp-112]
    call f_jgetf_kind__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSettingsDialog__sget_CHOICE ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L95
    cmp qword [rbp-96], 0
    jnz .L98
    cmp qword [rbp-80], 0
    jz .L96
    mov rax, [rbp-40]
    push rax
    mov rax, [rbp-64]
    push rax
    mov rax, [rbp-72]
    imul rax, rax, 3
    movsxd rax, eax
    push rax
    push 5
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L96
.L98:
    mov rax, -1
    jmp .L97
.L96:
    mov rax, 1
.L97:
    mov [rbp-120], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L99
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L99:
    push qword [rbp-112]
    call f_jgetf_choices__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov [rbp-128], rax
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
    cmp qword [rbp-128], 0
    jle .L101
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-112]
    push qword [rbp-112]
    call f_jgetf_value__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    add rax, [rbp-128]
    movsxd rax, eax
    add rax, [rbp-120]
    movsxd rax, eax
    push rax
    push qword [rbp-128]
    call f_jirem ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jm_adjust_3__hOOD__xGDInstructionState_GDSettingsDialog_Item_double__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L102
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L102:
.L101:
    jmp .L103
.L95:
    cmp qword [g_jexc], 0
    je .L104
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L105
.L104:
    cmp qword [rbp-80], 0
    jz .L106
    mov rax, [rbp-64]
    push rax
    push qword [rbp-72]
    push 2
    call f_jidiv ; jsig II>I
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
    jz .L107
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L107:
    mov rax, [rbp-40]
    sub rax, [rbp-120]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push 1
    push qword [rbp-72]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    sub rax, 100
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-128], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L108
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L108:
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-112]
    push qword [rbp-112]
    call f_jgetf_low__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-112]
    call f_jgetf_high__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-112]
    call f_jgetf_low__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-128]
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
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
    call f_jm_adjust_3__hOOD__xGDInstructionState_GDSettingsDialog_Item_double__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig IIII>I
    add rsp, 32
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
    jmp .L110
.L106:
    cmp qword [rbp-88], 0
    jnz .L111
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-112]
    push qword [rbp-112]
    call f_jgetf_value__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    cmp qword [rbp-96], 0
    jz .L112
    push qword [rbp-112]
    call f_jgetf_step__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    btc rax, 63
    jmp .L113
.L112:
    push qword [rbp-112]
    call f_jgetf_step__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
.L113:
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jm_adjust_3__hOOD__xGDInstructionState_GDSettingsDialog_Item_double__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L114
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L114:
.L111:
.L110:
.L105:
.L103:
.L94:
.L92:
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
f_GDSettingsDialog__s_box_6__pOIIIII: ; jsig IIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 56
    call f_GDSettingsDialog__clinit ; jsig >I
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
    cmp qword [rbp-40], 0
    jle .L2
    cmp qword [rbp-48], 0
    jg .L1
.L2:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-16]
    mov rax, 4278190080
    movsxd rax, eax
    or rax, [rbp-56]
    push rax
    call f_jm_setColor_1__hI__xint ; jsig II>I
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
    cmp qword [rbp-40], 12
    jl .L5
    cmp qword [rbp-48], 12
    jge .L4
.L5:
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    call f_jm_fillRect_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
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
.L4:
    push qword [rbp-16]
    push qword [rbp-24]
    mov rax, [rbp-32]
    add rax, 4
    movsxd rax, eax
    push rax
    push qword [rbp-40]
    mov rax, [rbp-48]
    sub rax, 8
    movsxd rax, eax
    push rax
    call f_jm_fillRect_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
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
    push qword [rbp-16]
    mov rax, [rbp-24]
    add rax, 1
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    add rax, 2
    movsxd rax, eax
    push rax
    mov rax, [rbp-40]
    sub rax, 2
    movsxd rax, eax
    push rax
    push 2
    call f_jm_fillRect_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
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
    mov rax, [rbp-24]
    add rax, 1
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    add rax, [rbp-48]
    movsxd rax, eax
    sub rax, 4
    movsxd rax, eax
    push rax
    mov rax, [rbp-40]
    sub rax, 2
    movsxd rax, eax
    push rax
    push 2
    call f_jm_fillRect_4__hIIII__xint_int_int_int ; jsig IIIII>I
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
    push qword [rbp-16]
    mov rax, [rbp-24]
    add rax, 2
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    push rax
    mov rax, [rbp-40]
    sub rax, 4
    movsxd rax, eax
    push rax
    push 1
    call f_jm_fillRect_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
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
    mov rax, [rbp-24]
    add rax, 2
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    add rax, [rbp-48]
    movsxd rax, eax
    sub rax, 2
    movsxd rax, eax
    push rax
    mov rax, [rbp-40]
    sub rax, 4
    movsxd rax, eax
    push rax
    push 1
    call f_jm_fillRect_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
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
    mov rax, [rbp-24]
    add rax, 4
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    mov rax, [rbp-40]
    sub rax, 8
    movsxd rax, eax
    push rax
    push 1
    call f_jm_fillRect_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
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
    mov rax, [rbp-24]
    add rax, 4
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    add rax, [rbp-48]
    movsxd rax, eax
    sub rax, 1
    movsxd rax, eax
    push rax
    mov rax, [rbp-40]
    sub rax, 8
    movsxd rax, eax
    push rax
    push 1
    call f_jm_fillRect_4__hIIII__xint_int_int_int ; jsig IIIII>I
    add rsp, 40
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
f_GDSettingsDialog__s_text_5__pOSIII: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 48
    call f_GDSettingsDialog__clinit ; jsig >I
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
    push qword [rbp-16]
    mov rax, 4278190080
    movsxd rax, eax
    or rax, [rbp-48]
    push rax
    call f_jm_setColor_1__hI__xint ; jsig II>I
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
    push qword [rbp-24]
    push qword [rbp-32]
    mov rax, [rbp-40]
    push rax
    push qword [rbp-16]
    call f_jm_getFont_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getHeight_0 ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_Graphics__sget_TOP ; jsig >I
    push rax
    call f_Graphics__sget_LEFT ; jsig >I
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
f_GDSettingsDialog__s_center_4__pOSII: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 40
    call f_GDSettingsDialog__clinit ; jsig >I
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
    push qword [rbp-24]
    mov rax, [rbp-32]
    push rax
    push qword [rbp-16]
    call f_jm_getFont_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_stringWidth_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-40]
    push 16777215
    call f_GDSettingsDialog__s_text_5__hOSIII__xGraphics_String_int_int_int ; jsig IIIII>I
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
; jstr 1e160201945908b45576 1 88
; jstr e82a47d0072192a017b8 3 60 32 32
; jstr ad2603a560beebe33338 3 32 32 62
f_GDSettingsDialog__m_paint_3__pOII__xGraphics_int_int: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 200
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
    call f_jm_getFont_0 ; jsig I>I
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
    push qword [rbp-16]
    call f_jm_getColor_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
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
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jr_aget ; jsig II>I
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
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_pause ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    mov rax, 10049978
    jmp .L6
.L5:
    mov rax, 3239599
.L6:
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
.L7:
.L9:
    push qword [rbp-16]
    mov rax, [rbp-24]
    add rax, 16
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    add rax, 16
    movsxd rax, eax
    push rax
    mov rax, [rbp-56]
    sub rax, 32
    movsxd rax, eax
    push rax
    mov rax, [rbp-64]
    sub rax, 32
    movsxd rax, eax
    push rax
    push 1517120
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L10
.L11:
    push qword [rbp-16]
    call f_Font__sget_FACE_SYSTEM ; jsig >I
    push rax
    call f_Font__sget_STYLE_BOLD ; jsig >I
    push rax
    push 30
    call f_Font__s_getFont_3__hIII__xint_int_int ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_setFont_1__hO__xFont ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L10
.L12:
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_title ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-24]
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
    mov rax, [rbp-32]
    add rax, 58
    movsxd rax, eax
    push rax
    call f_GDSettingsDialog__s_center_4__hOSII__xGraphics_String_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L10
.L13:
    push qword [rbp-16]
    call f_Font__sget_FACE_SYSTEM ; jsig >I
    push rax
    call f_Font__sget_STYLE_BOLD ; jsig >I
    push rax
    push 22
    call f_Font__s_getFont_3__hIII__xint_int_int ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_setFont_1__hO__xFont ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L10
.L14:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_pause ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L15
    push qword [rbp-16]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 11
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
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 12
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 13
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 14
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push 9779812
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L10
.L16:
    push qword [rbp-16]
    lea rax, [jlso_1e160201945908b45576]
    shr rax, 3
    push rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 11
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 13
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
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 12
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 14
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
    push rax
    call f_GDSettingsDialog__s_center_4__hOSII__xGraphics_String_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L10
.L17:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_categories ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    cmp rax, 1
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L18
    xor eax, eax
    mov [rbp-88], rax
    mov rax, 1
    mov [rbp-96], rax
.L19:
    cmp qword [rbp-96], 0
    jnz .L21
    mov rax, [rbp-88]
    add rax, 1
    movsxd rax, eax
    mov [rbp-88], rax
.L21:
    mov qword [rbp-96], 0
    push qword [rbp-8]
    mov rax, [rbp-88]
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_categories ; jsig I>I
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
    jnz .L22
    jmp .L20
.L22:
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 7
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-88]
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 9
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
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
    jmp .L10
.L23:
    push qword [rbp-16]
    push qword [rbp-104]
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 8
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 9
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 10
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-88]
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_page ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L24
    mov rax, [rbp-72]
    jmp .L25
.L24:
    mov rax, 3295075
.L25:
    push rax
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L26
    jmp .L10
.L26:
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_categories ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-104]
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 9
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
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 8
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 10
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
    push rax
    call f_GDSettingsDialog__s_center_4__hOSII__xGraphics_String_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L27
    jmp .L10
.L27:
    jmp .L19
.L20:
    cmp qword [g_jexc], 0
    je .L28
    jmp .L10
.L28:
    jmp .L29
.L18:
    cmp qword [g_jexc], 0
    je .L30
    jmp .L10
.L30:
.L29:
    push qword [rbp-16]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 15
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
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 16
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 17
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 18
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push 8406630
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L31
    jmp .L10
.L31:
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_resetLabel ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 15
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 17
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
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 16
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 18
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
    push rax
    call f_GDSettingsDialog__s_center_4__hOSII__xGraphics_String_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L32
    jmp .L10
.L32:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_jm_count_0__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L34
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_selection ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_row_1__hI__xint__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_description__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iRow ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L34
    cmp qword [rbp-56], 700
    jle .L34
    mov eax, 1
    jmp .L35
.L34:
    xor eax, eax
.L35:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L33
    push qword [rbp-16]
    call f_Font__sget_FACE_SYSTEM ; jsig >I
    push rax
    call f_Font__sget_STYLE_PLAIN ; jsig >I
    push rax
    push 18
    call f_Font__s_getFont_3__hIII__xint_int_int ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_setFont_1__hO__xFont ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L36
    jmp .L10
.L36:
    push qword [rbp-16]
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_selection ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_row_1__hI__xint__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_description__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iRow ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 15
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 17
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    add rax, 14
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 16
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 18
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
    push rax
    push 12307940
    call f_GDSettingsDialog__s_text_5__hOSIII__xGraphics_String_int_int_int ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L37
    jmp .L10
.L37:
    push qword [rbp-16]
    call f_Font__sget_FACE_SYSTEM ; jsig >I
    push rax
    call f_Font__sget_STYLE_BOLD ; jsig >I
    push rax
    push 22
    call f_Font__s_getFont_3__hIII__xint_int_int ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_setFont_1__hO__xFont ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L38
    jmp .L10
.L38:
    jmp .L39
.L33:
    cmp qword [g_jexc], 0
    je .L40
    jmp .L10
.L40:
.L39:
.L15:
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L41
    jmp .L10
.L41:
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 5
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L42
    jmp .L10
.L42:
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push 6
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L43
    jmp .L10
.L43:
    call f_jr_lmark ; jsig >I
    mov [rbp-112], rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_first ; jsig I>I
    add rsp, 8
    mov [rbp-120], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    call f_jr_lmark ; jsig >I
    mov [rbp-128], rax
    mov rax, 1
    mov [rbp-136], rax
.L44:
    push qword [rbp-128]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-136], 0
    jnz .L46
    mov rax, [rbp-120]
    add rax, 1
    movsxd rax, eax
    mov [rbp-120], rax
.L46:
    mov qword [rbp-136], 0
    push qword [rbp-8]
    mov rax, [rbp-120]
    push rax
    push qword [rbp+40]
    call f_jm_count_0__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_first ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_jm_capacity_0__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig I>I
    add rsp, 8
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
    jnz .L47
    jmp .L45
.L47:
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    push qword [rbp-120]
    call f_jm_top_1__hI__xint__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-144], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L48
    jmp .L10
.L48:
    mov rax, [rbp-144]
    push rax
    push qword [rbp-104]
    push 2
    call f_jidiv ; jsig II>I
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
    jz .L49
    jmp .L10
.L49:
    push qword [rbp-16]
    push qword [rbp-88]
    push qword [rbp-144]
    push qword [rbp-96]
    push qword [rbp-104]
    mov rax, [rbp-120]
    push rax
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_selection ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L50
    mov rax, [rbp-72]
    jmp .L51
.L50:
    mov rax, 2769246
.L51:
    push rax
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L52
    jmp .L10
.L52:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_pause ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L53
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDSettingsDialog__uget_buttons ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-120]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-88]
    push rax
    push qword [rbp-96]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-152]
    call f_GDSettingsDialog__s_center_4__hOSII__xGraphics_String_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L54
    jmp .L10
.L54:
    jmp .L55
.L53:
    call f_jr_lmark ; jsig >I
    mov [rbp-160], rax
    push qword [rbp+40]
    push qword [rbp-120]
    call f_jm_row_1__hI__xint__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig II>I
    add rsp, 16
    mov [rbp-168], rax
    push qword [rbp-168]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L56
    jmp .L10
.L56:
    push qword [rbp-168]
    call f_jgetf_item__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iRow ; jsig I>I
    add rsp, 8
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L57
    jmp .L10
.L57:
    push qword [rbp-16]
    push qword [rbp-168]
    call f_jgetf_caption__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iRow ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-88]
    add rax, 16
    movsxd rax, eax
    push rax
    push qword [rbp-152]
    push 16777215
    call f_GDSettingsDialog__s_text_5__hOSIII__xGraphics_String_int_int_int ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L58
    jmp .L10
.L58:
    push qword [rbp-8]
    push qword [rbp-176]
    call f_jgetf_kind__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSettingsDialog__sget_SLIDER ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L59
    mov rax, [rbp-88]
    push rax
    push qword [rbp-96]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-184], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L60
    jmp .L10
.L60:
    push qword [rbp-96]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    sub rax, 100
    movsxd rax, eax
    mov [rbp-192], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L61
    jmp .L10
.L61:
    mov rax, [rbp-192]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-176]
    call f_jgetf_value__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-176]
    call f_jgetf_low__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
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
    push rax
    mov rax, 4517329193108106637 ; 0.000001
    push rax
    push qword [rbp-176]
    call f_jgetf_high__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-176]
    call f_jgetf_low__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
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
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    mov [rbp-200], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L62
    jmp .L10
.L62:
    push qword [rbp-16]
    push qword [rbp-184]
    mov rax, [rbp-152]
    sub rax, 4
    movsxd rax, eax
    push rax
    push qword [rbp-192]
    push 8
    push 1055787
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L63
    jmp .L10
.L63:
    cmp qword [rbp-200], 0
    jle .L64
    push qword [rbp-16]
    push qword [rbp-184]
    mov rax, [rbp-152]
    sub rax, 4
    movsxd rax, eax
    push rax
    push qword [rbp-200]
    push 8
    push 8968685
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L65
    jmp .L10
.L65:
.L64:
    push qword [rbp-16]
    mov rax, 4294967295
    movsxd rax, eax
    push rax
    call f_jm_setColor_1__hI__xint ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L66
    jmp .L10
.L66:
    push qword [rbp-16]
    mov rax, [rbp-184]
    add rax, [rbp-200]
    movsxd rax, eax
    sub rax, 8
    movsxd rax, eax
    push rax
    mov rax, [rbp-152]
    sub rax, 8
    movsxd rax, eax
    push rax
    push 16
    push 16
    push 0
    push 360
    call f_jm_fillArc_6__hIIIIII__xint_int_int_int_int_int ; jsig IIIIIII>I
    add rsp, 56
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L67
    jmp .L10
.L67:
    push qword [rbp-16]
    push qword [rbp-176]
    call f_jm_label_0 ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-88]
    add rax, [rbp-96]
    movsxd rax, eax
    sub rax, 51
    movsxd rax, eax
    push rax
    push qword [rbp-152]
    call f_GDSettingsDialog__s_center_4__hOSII__xGraphics_String_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L68
    jmp .L10
.L68:
    jmp .L69
.L59:
    cmp qword [g_jexc], 0
    je .L70
    jmp .L10
    jmp .L71
.L70:
    push qword [rbp-8]
    push qword [rbp-176]
    call f_jgetf_kind__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSettingsDialog__sget_TOGGLE ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L72
    push qword [rbp-16]
    mov rax, [rbp-88]
    add rax, [rbp-96]
    movsxd rax, eax
    sub rax, 108
    movsxd rax, eax
    push rax
    mov rax, [rbp-144]
    add rax, 14
    movsxd rax, eax
    push rax
    push 90
    mov rax, [rbp-104]
    sub rax, 28
    movsxd rax, eax
    push rax
    push qword [rbp-176]
    call f_jgetf_value__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L73
    mov rax, 2521432
    jmp .L74
.L73:
    mov rax, 5464185
.L74:
    push rax
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L75
    jmp .L10
.L75:
    push qword [rbp-16]
    push qword [rbp-176]
    call f_jm_label_0 ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-88]
    add rax, [rbp-96]
    movsxd rax, eax
    sub rax, 63
    movsxd rax, eax
    push rax
    push qword [rbp-152]
    call f_GDSettingsDialog__s_center_4__hOSII__xGraphics_String_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L76
    jmp .L10
.L76:
    jmp .L77
.L72:
    cmp qword [g_jexc], 0
    je .L78
    jmp .L10
    jmp .L79
.L78:
    push qword [rbp-16]
    lea rax, [jlso_e82a47d0072192a017b8]
    shr rax, 3
    push rax
    push qword [rbp-176]
    call f_jm_label_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_ad2603a560beebe33338]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-88]
    push rax
    mov rax, 3
    imul rax, [rbp-96]
    movsxd rax, eax
    push rax
    push 4
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-152]
    call f_GDSettingsDialog__s_center_4__hOSII__xGraphics_String_int_int ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L80
    jmp .L10
.L80:
.L79:
.L77:
.L71:
.L69:
    push qword [rbp-160]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L55:
    jmp .L44
.L45:
    push qword [rbp-112]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L81
    jmp .L10
.L81:
    jmp .L10
    jmp .L9
.L10:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L8
    jmp .L7
.L8:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    call f_jr_excTake ; jsig >I
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_setFont_1__hO__xFont ; jsig II>I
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
    push qword [rbp-16]
    push qword [rbp-48]
    call f_jm_setColor_1__hI__xint ; jsig II>I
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
    push qword [rbp-88]
    call f_jr_excSet ; jsig I>I
    add rsp, 8
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L84
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L84:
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

; jclass Values extends Object
; jfield Values settings active client
; jreflect Values settings:18:HashMap active:2:String client:2:AbeClientInformationInterface
; jfref Values settings:HashMap active:String client:AbeClientInformationInterface
; jouter Values GDSettingsDialog
section .data
g_Values__sinit: dq 0
section .text
f_Values__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_Values__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_Values__sinit], 1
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
f_Values__initFields: ; jsig I>I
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
    call f_HashMap__new_0 ; jsig >I
    push rax
    call f_Values__uset_settings ; jsig II>I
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
    call f_Values__uset_active ; jsig II>I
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
f_Values__init_0: ; jsig I>I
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
    call f_Values__initFields ; jsig I>I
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
f_Values__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_Values__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_Values
    push jsize_Values
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_Values__init_0 ; jsig I>I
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
f_Values__m_bind_1__pO__xAbeClientInformationInterface: ; jsig II>I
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
    call f_Values__uset_client ; jsig II>I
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
; jstr d41d8cd98f00b204e980 0
f_Values__m_clear_0: ; jsig I>I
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
    call f_Values__uget_settings ; jsig I>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_Values__uset_active ; jsig II>I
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
; jstr 885bf69dc0168f362443 1 47
; jstr 248f804c1dca767be044 5 118 97 108 117 101
f_Values__m_register_3__pOOO__xGDInstructionState_GDSettingsDialog_GDSettingsDialog_Item: ; jsig IIII>I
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
    push qword [rbp+40]
    push qword [rbp-24]
    call f_jgetf_storage__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig I>I
    add rsp, 8
    push rax
    call f_Values__uset_active ; jsig II>I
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
    push qword [rbp+40]
    call f_Values__uget_active ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_885bf69dc0168f362443]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    call f_jgetf_id__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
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
    push qword [rbp-8]
    push qword [rbp+40]
    call f_Values__uget_settings ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push qword [rbp+40]
    call f_Values__uget_settings ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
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
    call f_jgetf_save__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L7
    push qword [rbp+40]
    call f_Values__uget_active ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L7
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
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    push qword [rbp-16]
    push qword [rbp+40]
    call f_Values__uget_active ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_Values__uget_client ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jm_load_3__hSOZ ; jsig IIII>I
    add rsp, 32
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-56]
    push qword [rbp-32]
    call f_jgetf_id__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_has_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    push qword [rbp-56]
    push qword [rbp-32]
    call f_jgetf_id__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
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
    push qword [rbp-72]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_JSONObject
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp-72]
    call f_jcast_JSONObject ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_248f804c1dca767be044]
    shr rax, 3
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    jmp .L13
.L12:
    mov rax, [rbp-72]
.L13:
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp-32]
    push qword [rbp-80]
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Double__s_parseDouble_1__hS ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_assign_1__hD__xdouble ; jsig II>I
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
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L16
.L10:
    cmp qword [g_jexc], 0
    je .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
.L16:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L18
.L6:
    cmp qword [g_jexc], 0
    je .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
.L18:
    push qword [rbp+40]
    call f_Values__uget_settings ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    push qword [rbp-32]
    call f_jm_put_2__hSO__xString_GDSettingsDialog_Item ; jsig III>I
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
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_Values__m_write_3__pOOO__xGDInstructionState_GDSettingsDialog_GDSettingsDialog_Item: ; jsig IIII>I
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
    push qword [rbp-24]
    call f_jgetf_storage__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig I>I
    add rsp, 8
    push rax
    call f_Values__uset_active ; jsig II>I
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
    push qword [rbp-24]
    call f_jgetf_save__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp+40]
    call f_Values__uget_active ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L3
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
    push qword [rbp-16]
    push qword [rbp+40]
    call f_Values__uget_active ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp+40]
    call f_Values__uget_active ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_Values__uget_client ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jm_load_3__hSOZ ; jsig IIII>I
    add rsp, 32
    push rax
    push qword [rbp-32]
    call f_jgetf_id__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jgetf_value__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_Values__uget_client ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_storeValue_5__hSOSOO ; jsig IIIIII>I
    add rsp, 48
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
; jstr 885bf69dc0168f362443 1 47
f_Values__m_number_1__pS: ; jsig II>I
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
    call f_Values__uget_active ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_885bf69dc0168f362443]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp+24]
    call f_Values__uget_settings ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+24]
    call f_Values__uget_settings ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_value__of_org_dallbinary_dgame_dcanvas_dGDSettingsDialog_iItem ; jsig I>I
    add rsp, 8
    jmp .L2
.L1:
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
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
; jstr 885bf69dc0168f362443 1 47
; jstr d41d8cd98f00b204e980 0
f_Values__m_label_1__pS: ; jsig II>I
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
    call f_Values__uget_active ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_885bf69dc0168f362443]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp+24]
    call f_Values__uget_settings ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+24]
    call f_Values__uget_settings ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_label_0 ; jsig I>I
    add rsp, 8
    jmp .L2
.L1:
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
.L2:
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

; jclass GDSettingsDialog_Item extends Object
; jfield GDSettingsDialog_Item kind id low high step initial choices suffix value
; jreflect GDSettingsDialog_Item kind:16:int id:16:String low:16:double high:16:double step:16:double initial:16:double choices:16:String[] suffix:16:String value:0:double
; jprim GDSettingsDialog_Item kind low high step initial value
; jfref GDSettingsDialog_Item id:String choices:String[] suffix:String
; jouter GDSettingsDialog_Item GDSettingsDialog
section .data
g_GDSettingsDialog_Item__sinit: dq 0
section .text
f_GDSettingsDialog_Item__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDSettingsDialog_Item__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDSettingsDialog_Item__sinit], 1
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
f_GDSettingsDialog_Item__initFields: ; jsig I>I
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
f_GDSettingsDialog_Item__init_8: ; jsig IIIIIIIII>I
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
    push qword [rbp+80]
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
    push qword [rbp+80]
    call f_GDSettingsDialog_Item__initFields ; jsig I>I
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
    push qword [rbp+80]
    push qword [rbp-16]
    call f_GDSettingsDialog_Item__uset_kind ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-24]
    call f_GDSettingsDialog_Item__uset_id ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-32]
    call f_GDSettingsDialog_Item__uset_low ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-32]
    push qword [rbp-40]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDSettingsDialog_Item__uset_high ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L3
    mov rax, [rbp-48]
    jmp .L4
.L3:
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
.L4:
    push rax
    call f_GDSettingsDialog_Item__uset_step ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-56]
    call f_GDSettingsDialog_Item__uset_initial ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-64]
    call f_GDSettingsDialog_Item__uset_choices ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-72]
    call f_GDSettingsDialog_Item__uset_suffix ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-56]
    call f_jm_assign_1__hD__xdouble ; jsig II>I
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
f_GDSettingsDialog_Item__new_8: ; jsig IIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDSettingsDialog_Item__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDSettingsDialog_Item
    push jsize_GDSettingsDialog_Item
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+72]
    push qword [rbp+64]
    push qword [rbp+56]
    push qword [rbp+48]
    push qword [rbp+40]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDSettingsDialog_Item__init_8 ; jsig IIIIIIIII>I
    add rsp, 72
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
f_GDSettingsDialog_Item__m_assign_1__pD: ; jsig II>I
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
    call f_GDSettingsDialog_Item__uget_low ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-16]
    push rax
    push qword [rbp+24]
    call f_GDSettingsDialog_Item__uget_low ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDSettingsDialog_Item__uget_step ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDSettingsDialog_Item__uget_step ; jsig I>I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDSettingsDialog_Item__uget_low ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDSettingsDialog_Item__uget_high ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 4696837146684686336 ; 1000000.0
    mov rcx, rax
    mov rax, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4696837146684686336 ; 1000000.0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDSettingsDialog_Item__uset_value ; jsig II>I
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
; jstr baa3ff53930d6874392a 2 79 110
; jstr ed1bb2d3934a9654c674 3 79 102 102
f_GDSettingsDialog_Item__m_label_0: ; jsig I>I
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
    call f_GDSettingsDialog_Item__uget_kind ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSettingsDialog__sget_TOGGLE ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDSettingsDialog_Item__uget_value ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L2
    lea rax, [jlso_baa3ff53930d6874392a]
    shr rax, 3
    jmp .L3
.L2:
    lea rax, [jlso_ed1bb2d3934a9654c674]
    shr rax, 3
.L3:
    push rax
    call f_jr_fret ; jsig II>I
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
    push qword [rbp+16]
    call f_GDSettingsDialog_Item__uget_kind ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSettingsDialog__sget_CHOICE ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L7
    push qword [rbp+16]
    call f_GDSettingsDialog_Item__uget_choices ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L7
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
    push qword [rbp+16]
    call f_GDSettingsDialog_Item__uget_choices ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDSettingsDialog_Item__uget_value ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L9
.L6:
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
    push qword [rbp+16]
    call f_GDSettingsDialog_Item__uget_value ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDSettingsDialog_Item__uget_value ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2l ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L11
    jne .L11
    push qword [rbp+16]
    call f_GDSettingsDialog_Item__uget_value ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2l ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    jmp .L12
.L11:
    push qword [rbp+16]
    call f_GDSettingsDialog_Item__uget_value ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfDouble ; jsig I>I
    add rsp, 8
.L12:
    push rax
    push qword [rbp+16]
    call f_GDSettingsDialog_Item__uget_suffix ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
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

; jclass GDSettingsDialog_Row extends Object
; jfield GDSettingsDialog_Row item caption category description
; jreflect GDSettingsDialog_Row item:16:GDSettingsDialog_Item caption:16:String category:16:String description:0:String
; jfref GDSettingsDialog_Row item:GDSettingsDialog_Item caption:String category:String description:String
; jouter GDSettingsDialog_Row GDSettingsDialog
section .data
g_GDSettingsDialog_Row__sinit: dq 0
section .text
f_GDSettingsDialog_Row__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDSettingsDialog_Row__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDSettingsDialog_Row__sinit], 1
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
f_GDSettingsDialog_Row__initFields: ; jsig I>I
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
    call f_GDSettingsDialog_Row__uset_description ; jsig II>I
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
f_GDSettingsDialog_Row__init_3: ; jsig IIII>I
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
    call f_GDSettingsDialog_Row__initFields ; jsig I>I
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
    call f_GDSettingsDialog_Row__uset_item ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-24]
    call f_GDSettingsDialog_Row__uset_caption ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-32]
    call f_GDSettingsDialog_Row__uset_category ; jsig II>I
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
f_GDSettingsDialog_Row__new_3: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDSettingsDialog_Row__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDSettingsDialog_Row
    push jsize_GDSettingsDialog_Row
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDSettingsDialog_Row__init_3 ; jsig IIII>I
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

