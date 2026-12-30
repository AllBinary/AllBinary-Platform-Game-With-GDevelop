; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDExtensionObjectList extends Object
; jfield GDExtensionObjectList layout name objects layers width height scale instances sequence
; jreflect GDExtensionObjectList layout:18:int name:18:String objects:18:GDObjectFactory layers:18:GDGameLayerFactory width:18:int height:18:int scale:18:float instances:16:BasicArrayList sequence:2:int
; jprim GDExtensionObjectList layout width height scale sequence
; jfref GDExtensionObjectList name:String objects:GDObjectFactory layers:GDGameLayerFactory instances:BasicArrayList
section .data
g_GDExtensionObjectList__sinit: dq 0
section .text
f_GDExtensionObjectList__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDExtensionObjectList__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDExtensionObjectList__sinit], 1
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
f_GDExtensionObjectList__initFields: ; jsig I>I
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
f_GDExtensionObjectList__init_8: ; jsig IIIIIIIII>I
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
    call f_GDExtensionObjectList__initFields ; jsig I>I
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
    call f_GDExtensionObjectList__uset_layout ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-24]
    call f_GDExtensionObjectList__uset_name ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-32]
    call f_GDExtensionObjectList__uset_objects ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-40]
    call f_GDExtensionObjectList__uset_layers ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-48]
    call f_GDExtensionObjectList__uset_instances ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-56]
    call f_GDExtensionObjectList__uset_width ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-64]
    call f_GDExtensionObjectList__uset_height ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-72]
    call f_GDExtensionObjectList__uset_scale ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push qword [rbp-48]
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDExtensionObjectList__uset_sequence ; jsig II>I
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
f_GDExtensionObjectList__new_8: ; jsig IIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDExtensionObjectList__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDExtensionObjectList
    push jsize_GDExtensionObjectList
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
    call f_GDExtensionObjectList__init_8 ; jsig IIIIIIIII>I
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
; jstr 2f07f00fd54898553c71 5 82 111 119 73 68
; jstr 2188ea7788ab8bcc04f9 8 67 111 108 117 109 110 73 68
; jstr 050c6e09ae17cfa59ef6 10 67 114 101 97 116 105 111 110 73 68
; jstr 0cdb63d578b6d16afa0a 7 66 97 116 99 104 73 68
f_GDExtensionObjectList__m_createGrid_10__pOIIDDDDSSI__xGDInstructionState_int_int_double_double_double_double_String_String_int: ; jsig IIIIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 192
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+88]
    mov [rbp-16], rax
    mov rax, [rbp+80]
    mov [rbp-24], rax
    mov rax, [rbp+72]
    mov [rbp-32], rax
    mov rax, [rbp+64]
    mov [rbp-40], rax
    mov rax, [rbp+56]
    mov [rbp-48], rax
    mov rax, [rbp+48]
    mov [rbp-56], rax
    mov rax, [rbp+40]
    mov [rbp-64], rax
    mov rax, [rbp+32]
    mov [rbp-72], rax
    mov rax, [rbp+24]
    mov [rbp-80], rax
    mov rax, [rbp+16]
    mov [rbp-88], rax
    push qword [rbp+96]
    call f_GDExtensionObjectList__uget_width ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+96]
    call f_GDExtensionObjectList__uget_height ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    xor eax, eax
    mov [rbp-112], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-120], rax
    xor eax, eax
    mov [rbp-128], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-136], rax
    mov rax, 1
    mov [rbp-144], rax
.L1:
    push qword [rbp-136]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-144], 0
    jnz .L3
    mov rax, [rbp-128]
    add rax, 1
    movsxd rax, eax
    mov [rbp-128], rax
.L3:
    mov qword [rbp-144], 0
    mov rax, [rbp-128]
    cmp rax, [rbp-24]
    jl .L4
    jmp .L2
.L4:
    call f_jr_lmark ; jsig >I
    mov [rbp-152], rax
    xor eax, eax
    mov [rbp-160], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-168], rax
    mov rax, 1
    mov [rbp-176], rax
.L5:
    push qword [rbp-168]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-176], 0
    jnz .L7
    mov rax, [rbp-160]
    add rax, 1
    movsxd rax, eax
    mov [rbp-160], rax
.L7:
    mov qword [rbp-176], 0
    mov rax, [rbp-160]
    cmp rax, [rbp-32]
    jl .L8
    jmp .L6
.L8:
    call f_jr_lmark ; jsig >I
    mov [rbp-184], rax
    push qword [rbp+96]
    push qword [rbp-16]
    mov rax, [rbp-160]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-96]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-128]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-104]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_create_4__hOIIS__xGDInstructionState_int_int_String ; jsig IIIII>I
    add rsp, 40
    mov [rbp-192], rax
    push qword [rbp-192]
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
    push qword [rbp-16]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-192]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_2f07f00fd54898553c71]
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
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp-16]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-192]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_2188ea7788ab8bcc04f9]
    shr rax, 3
    push rax
    mov rax, [rbp-160]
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
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp-16]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-192]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_050c6e09ae17cfa59ef6]
    shr rax, 3
    push rax
    lea rax, [rbp-112]
    push rax
    call f_jr_preinc ; jsig I>I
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
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp-16]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-192]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_0cdb63d578b6d16afa0a]
    shr rax, 3
    push rax
    push qword [rbp-72]
    call f_jm_set_3__hOSS ; jsig IIII>I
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
    cmp qword [rbp-88], 0
    je .L14
    push qword [rbp-192]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-192]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_placementDepthBase__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    add rax, [rbp-88]
    movsxd rax, eax
    push rax
    call f_jsetf_zOrder__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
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
    push qword [rbp-192]
    push 0
    push 0
    push qword [rbp-192]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_zOrder__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-192]
    call f_jm_getZP_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_moveDXYZ_3__hIIU ; jsig IIII>I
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
    push qword [rbp-16]
    push qword [rbp-192]
    call f_jm_updateDepth_1__hO__xGDGameLayer ; jsig II>I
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
.L14:
    push qword [rbp-184]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L5
.L6:
    push qword [rbp-152]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L1
.L2:
    push qword [rbp-120]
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
f_GDExtensionObjectList__m_fill_6__pOODDSI__xGDInstructionState_GDObject_double_double_String_int: ; jsig IIIIIII>I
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
    call f_GDExtensionObjectList__uget_width ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+64]
    call f_GDExtensionObjectList__uget_height ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-64]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jae .L2
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-72]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L1
.L2:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-24]
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_floor_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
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
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_floor_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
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
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    xor eax, eax
    mov [rbp-104], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-112], rax
    mov rax, 1
    mov [rbp-120], rax
.L5:
    push qword [rbp-112]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-120], 0
    jnz .L7
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    mov [rbp-104], rax
.L7:
    mov qword [rbp-120], 0
    mov rax, [rbp-104]
    cmp rax, [rbp-88]
    jl .L8
    jmp .L6
.L8:
    call f_jr_lmark ; jsig >I
    mov [rbp-128], rax
    xor eax, eax
    mov [rbp-136], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-144], rax
    mov rax, 1
    mov [rbp-152], rax
.L9:
    push qword [rbp-144]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-152], 0
    jnz .L11
    mov rax, [rbp-136]
    add rax, 1
    movsxd rax, eax
    mov [rbp-136], rax
.L11:
    mov qword [rbp-152], 0
    mov rax, [rbp-136]
    cmp rax, [rbp-80]
    jl .L12
    jmp .L10
.L12:
    call f_jr_lmark ; jsig >I
    mov [rbp-160], rax
    push qword [rbp+64]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-136]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-104]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-48]
    call f_jm_create_4__hOIIS__xGDInstructionState_int_int_String ; jsig IIIII>I
    add rsp, 40
    mov [rbp-168], rax
    push qword [rbp-168]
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
    push qword [rbp-168]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-168]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_placementDepthBase__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    add rax, [rbp-56]
    movsxd rax, eax
    push rax
    call f_jsetf_zOrder__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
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
    push qword [rbp-168]
    push 0
    push 0
    push qword [rbp-168]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_zOrder__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-168]
    call f_jm_getZP_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_moveDXYZ_3__hIIU ; jsig IIII>I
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
    push qword [rbp-16]
    push qword [rbp-168]
    call f_jm_updateDepth_1__hO__xGDGameLayer ; jsig II>I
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
    push qword [rbp-160]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L9
.L10:
    push qword [rbp-128]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L5
.L6:
    push qword [rbp-96]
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
f_GDExtensionObjectList__m_create_4__pOIIS__xGDInstructionState_int_int_String: ; jsig IIIII>I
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
    push qword [rbp+48]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp+48]
    call f_GDExtensionObjectList__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDExtensionObjectList__uget_height ; jsig I>I
    add rsp, 8
    push rax
    call f_GDObject__sget_NO_SHARED_FRAME ; jsig >I
    push rax
    call f_jm_createSized_7__hOIISIIA ; jsig IIIIIIII>I
    add rsp, 64
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr d41d8cd98f00b204e980 0
; jstr 16e199320fcb07e969be 11 95 101 120 116 101 110 115 105 111 110 95
f_GDExtensionObjectList__m_createSized_7__pOIISIIA__xGDInstructionState_int_int_String_int_int_GDWorldImageA: ; jsig IIIIIIII>I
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
    call f_GDExtensionObjectList__uget_objects ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp+72]
    call f_GDExtensionObjectList__uget_name ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_3__hIIS__xint_int_String ; jsig IIII>I
    add rsp, 32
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
    push qword [rbp-64]
    call f_jsetf_sharedFrame__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_creationDepth_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_set_4__hSIII__xString_int_int_int ; jsig IIIII>I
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
    push qword [rbp-72]
    push qword [rbp-40]
    call f_jsetf_gdLayerName__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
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
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_layerDepthOffset_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_placementDepthBase__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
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
    push qword [rbp+72]
    call f_GDExtensionObjectList__uget_layers ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+72]
    call f_GDExtensionObjectList__uget_layout ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+72]
    call f_GDExtensionObjectList__uget_name ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_16e199320fcb07e969be]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+72]
    push qword [rbp+72]
    call f_GDExtensionObjectList__uget_sequence ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    call f_GDExtensionObjectList__uset_sequence ; jsig II>I
    add rsp, 16
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-72]
    push qword [rbp+72]
    call f_GDExtensionObjectList__uget_scale ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+72]
    call f_GDExtensionObjectList__uget_scale ; jsig I>I
    add rsp, 8
    push rax
    call f_GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS ; jsig >I
    push rax
    call f_jm_create_6__hISODDO ; jsig IIIIIII>I
    add rsp, 56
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
    push qword [rbp-80]
    push qword [rbp-16]
    call f_jgetf_layerManager__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setAllBinaryGameLayerManager_1__hO ; jsig II>I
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
    push qword [rbp-80]
    push 0
    call f_jm_updateGDObject_1__hL__xlong ; jsig II>I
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
    call f_GDExtensionObjectList__uget_instances ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II>I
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
    push qword [rbp-16]
    call f_jgetf_layerManager__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II>I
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

