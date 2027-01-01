; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDInstructionOperands extends Object
; jfield GDInstructionOperands scene game state variables util arguments selection other context selected nearestNode instanceFilters pointerSource pointerSelection countLayers positionFilters pointOffsetX pointOffsetY
; jreflect GDInstructionOperands scene:16:GDSceneGlobals game:16:GDGlobals state:16:GDInstructionState variables:16:GDInstructionVariables util:16:GDUtil arguments:16:HashMap selection:16:ArrayList other:18:ArrayList context:0:GDGameLayer[] selected:0:int nearestNode:0:int instanceFilters:0:int[] pointerSource:0:boolean pointerSelection:0:String countLayers:18:ArrayList positionFilters:18:ArrayList pointOffsetX:0:int pointOffsetY:0:int
; jprim GDInstructionOperands selected nearestNode pointerSource pointOffsetX pointOffsetY
; jfref GDInstructionOperands scene:GDSceneGlobals game:GDGlobals state:GDInstructionState variables:GDInstructionVariables util:GDUtil arguments:HashMap selection:ArrayList other:ArrayList context:GDGameLayer[] instanceFilters:int[] pointerSelection:String countLayers:ArrayList positionFilters:ArrayList
section .data
g_GDInstructionOperands__sinit: dq 0
g_GDInstructionOperands__sv_RANKS_PER_SUIT: dq 0
section .text
f_GDInstructionOperands__sget_RANKS_PER_SUIT: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDInstructionOperands__clinit ; jsig >I
    mov rax, [g_GDInstructionOperands__sv_RANKS_PER_SUIT]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDInstructionOperands__sset_RANKS_PER_SUIT: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDInstructionOperands__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDInstructionOperands__sv_RANKS_PER_SUIT], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDInstructionOperands__sv_SUITS: dq 0
section .text
f_GDInstructionOperands__sget_SUITS: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDInstructionOperands__clinit ; jsig >I
    mov rax, [g_GDInstructionOperands__sv_SUITS]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDInstructionOperands__sset_SUITS: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDInstructionOperands__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDInstructionOperands__sv_SUITS], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDInstructionOperands__sv_GRID_NEIGHBORS: dq 0
section .text
f_GDInstructionOperands__sget_GRID_NEIGHBORS: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDInstructionOperands__clinit ; jsig >I
    push qword [g_GDInstructionOperands__sv_GRID_NEIGHBORS]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDInstructionOperands__sset_GRID_NEIGHBORS: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDInstructionOperands__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDInstructionOperands__sv_GRID_NEIGHBORS]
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
g_GDInstructionOperands__sv_NO_FILTERS: dq 0
section .text
f_GDInstructionOperands__sget_NO_FILTERS: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDInstructionOperands__clinit ; jsig >I
    push qword [g_GDInstructionOperands__sv_NO_FILTERS]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDInstructionOperands__sset_NO_FILTERS: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDInstructionOperands__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDInstructionOperands__sv_NO_FILTERS]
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
; jstr f9efc94dbdfcd51d36d5 23 95 95 77 105 110 101 115 119 101 101 112 101 114 46 78 101 105 103 104 98 111 114 115
f_GDInstructionOperands__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDInstructionOperands__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDInstructionOperands__sinit], 1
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
    mov qword [g_GDInstructionOperands__sv_RANKS_PER_SUIT], 13
    mov qword [g_GDInstructionOperands__sv_SUITS], 4
    lea rax, [g_GDInstructionOperands__sv_GRID_NEIGHBORS]
    push rax
    lea rax, [jlso_f9efc94dbdfcd51d36d5]
    shr rax, 3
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
    lea rax, [g_GDInstructionOperands__sv_NO_FILTERS]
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
; jstr d41d8cd98f00b204e980 0
f_GDInstructionOperands__initFields: ; jsig I>I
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
    call f_GDUtil__s_getInstance_0 ; jsig >I
    push rax
    call f_GDInstructionOperands__uset_util ; jsig II>I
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
    call f_HashMap__new_0 ; jsig >I
    push rax
    call f_GDInstructionOperands__uset_arguments ; jsig II>I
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
    call f_GDInstructionOperands__uset_selection ; jsig II>I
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
    call f_GDInstructionOperands__uset_other ; jsig II>I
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
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_GDInstructionOperands__uset_context ; jsig II>I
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
    call f_GDInstructionOperands__uset_nearestNode ; jsig II>I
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
    call f_GDInstructionOperands__sget_NO_FILTERS ; jsig >I
    push rax
    call f_GDInstructionOperands__uset_instanceFilters ; jsig II>I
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
    call f_GDInstructionOperands__uset_pointerSelection ; jsig II>I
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
    call f_ArrayList__new_0 ; jsig >I
    push rax
    call f_GDInstructionOperands__uset_countLayers ; jsig II>I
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
    push qword [rbp+16]
    call f_ArrayList__new_0 ; jsig >I
    push rax
    call f_GDInstructionOperands__uset_positionFilters ; jsig II>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr eb50c9bf877588d05fce 3 82 101 100
; jstr b774d593e6076baf93af 5 66 108 97 99 107
f_GDInstructionOperands__s_cardColor_1__pD: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDInstructionOperands__clinit ; jsig >I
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
    mov rax, [rbp-16]
    push rax
    mov rax, 2
    push rax
    call f_GDInstructionOperands__sget_RANKS_PER_SUIT ; jsig >I
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    sub rax, 1
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L1
    lea rax, [jlso_eb50c9bf877588d05fce]
    shr rax, 3
    jmp .L2
.L1:
    lea rax, [jlso_b774d593e6076baf93af]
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
; jstr 01ae7d0ee83f7d0975e8 11 95 95 98 101 104 97 118 105 111 114 46
; jstr b39f29221520c12f230e 7 46 67 97 114 100 73 100
f_GDInstructionOperands__m_cardId_2__pOS__xGDGameLayer_String: ; jsig III>I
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
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    lea rax, [jlso_01ae7d0ee83f7d0975e8]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_b39f29221520c12f230e]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_has_2__hOS ; jsig III>I
    add rsp, 24
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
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
    push qword [rbp-8]
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_numericVariable_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 01ae7d0ee83f7d0975e8 11 95 95 98 101 104 97 118 105 111 114 46
; jstr b39f29221520c12f230e 7 46 67 97 114 100 73 100
f_GDInstructionOperands__m_setCardId_3__pOSD__xGDGameLayer_String_double: ; jsig IIII>I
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
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp+40]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_01ae7d0ee83f7d0975e8]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_b39f29221520c12f230e]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-40]
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_set_3__hOSO ; jsig IIII>I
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
; jstr 4983bcc9659f99112f61 5 86 97 108 117 101
; jstr ab802ded732569a8a332 7 83 117 105 116 101 73 100
; jstr d0f755131205d35b7b1a 2 73 100
; jstr dfce18b91806311f906f 22 85 110 107 110 111 119 110 32 99 97 114 100 32 112 114 111 112 101 114 116 121 32
f_GDInstructionOperands__s_cardNumber_2__pDS: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 24
    call f_GDInstructionOperands__clinit ; jsig >I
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
    lea rax, [jlso_4983bcc9659f99112f61]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push qword [rbp-16]
    call f_GDInstructionOperands__sget_RANKS_PER_SUIT ; jsig >I
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fmod ; jsig DD>D
    add rsp, 16
    push rax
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
    push qword [rbp-8]
    lea rax, [jlso_ab802ded732569a8a332]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-8]
    mov rax, [rbp-16]
    push rax
    call f_GDInstructionOperands__sget_RANKS_PER_SUIT ; jsig >I
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_floor_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L5
.L4:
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
    lea rax, [jlso_d0f755131205d35b7b1a]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    push qword [rbp-8]
    push qword [rbp-16]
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
    lea rax, [jlso_dfce18b91806311f906f]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jr_concat ; jsig II>I
    add rsp, 16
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
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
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
; jstr c2c04bd3fd15bd2bbda2 12 58 58 67 104 101 99 107 67 111 108 111 114
; jstr 59062d16f4ae6ff74ea8 7 58 58 67 104 101 99 107
f_GDInstructionOperands__m_checkCard_4__pOSSS__xGDGameLayer_String_String_String: ; jsig IIIII>I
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
    mov rax, [rbp+40]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    mov rax, [rbp+32]
    mov [rbp-32], rax
    mov rax, [rbp+24]
    mov [rbp-40], rax
    mov rax, [rbp+16]
    mov [rbp-48], rax
    push qword [rbp+48]
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_cardId_2__hOS__xGDGameLayer_String ; jsig III>I
    add rsp, 24
    mov [rbp-56], rax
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
    lea rax, [jlso_c2c04bd3fd15bd2bbda2]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push qword [rbp-56]
    call f_GDInstructionOperands__s_cardColor_1__hD__xdouble ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    push qword [rbp-48]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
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
    push qword [rbp-8]
    push qword [rbp-56]
    push qword [rbp-32]
    push qword [rbp-32]
    lea rax, [jlso_59062d16f4ae6ff74ea8]
    shr rax, 3
    push rax
    call f_jm_lastIndexOf_1__hS ; jsig II>I
    add rsp, 16
    add rax, 7
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_cardNumber_2__hDS__xdouble_String ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+48]
    push qword [rbp-48]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L5
    jne .L5
    mov eax, 1
    jmp .L6
.L5:
    xor eax, eax
.L6:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDInstructionOperands__m_sourceLayer_1__pO__xArrayList: ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_pointerSource ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
    mov rax, [rbp-16]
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
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    mov [rbp-48], rax
.L4:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-40]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L6
    jmp .L5
.L6:
    push qword [rbp-40]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_MouseX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_MouseY_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_overPointer_3__hOII__xGDGameLayer_int_int ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push qword [rbp-56]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L9
.L8:
    cmp qword [g_jexc], 0
    je .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
.L9:
    jmp .L4
.L5:
    push qword [rbp-24]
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
.L1:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_nearestNode ; jsig I>I
    add rsp, 8
    test rax, rax
    jl .L13
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_nearestByNode__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_nearestNode ; jsig I>I
    add rsp, 8
    push rax
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_containsKey_1__hO ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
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
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_nearestByNode__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_nearestNode ; jsig I>I
    add rsp, 8
    push rax
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hO ; jsig II>I
    add rsp, 16
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jm_contains_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L17
.L16:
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
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L19
.L12:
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
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selection ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L22
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selection ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_contains_1__hO ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L22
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
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selection ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L24
.L21:
    cmp qword [g_jexc], 0
    je .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
.L24:
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_context ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    xor eax, eax
    mov [rbp-40], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
.L27:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    mov rax, [rbp-40]
    push rax
    push qword [rbp-32]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L29
    jmp .L28
.L29:
    push qword [rbp-32]
    push qword [rbp-40]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    inc qword [rbp-40]
    push qword [rbp-8]
    cmp qword [rbp-56], 0
    je .L32
    push qword [rbp-16]
    push qword [rbp-56]
    call f_jm_contains_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L32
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
    push qword [rbp-8]
    push qword [rbp-56]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L34
.L31:
    cmp qword [g_jexc], 0
    je .L35
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L35:
.L34:
    jmp .L27
.L28:
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L36
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L36:
    push qword [rbp-8]
    push qword [rbp-16]
    push 0
    call f_jm_get_1__hI ; jsig II>I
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
f_GDInstructionOperands__m_addPositionFilter_5__pSZSSZ: ; jsig IIIIII>I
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
    call f_GDInstructionOperands__uget_positionFilters ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    call f_GDInstructionOperands_PositionFilter__new_5 ; jsig IIIII>I
    add rsp, 40
    push rax
    call f_jm_add_1__hO__xGDInstructionOperands_PositionFilter ; jsig II>I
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
f_GDInstructionOperands__m_pickedCount_2__pSO__xString_ArrayList: ; jsig III>I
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_positionFilters ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    push rax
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
    xor eax, eax
    mov [rbp-32], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
    mov rax, [rbp-24]
    mov [rbp-48], rax
    push qword [rbp-48]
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
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
.L6:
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
    jnz .L8
    jmp .L7
.L8:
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
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
    mov rax, 1
    mov [rbp-80], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-88], rax
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_positionFilters ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-96]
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
    push qword [rbp-96]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-112], rax
.L12:
    push qword [rbp-112]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-104]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L14
    jmp .L13
.L14:
    push qword [rbp-104]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp-120]
    call f_jgetf_target__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands_iPositionFilter ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp-120]
    call f_jgetf_horizontal__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands_iPositionFilter ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L17
    push qword [rbp-72]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    jmp .L18
.L17:
    push qword [rbp-72]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
.L18:
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-128], rax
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
    push qword [rbp-8]
    push qword [rbp-120]
    call f_jgetf_inverted__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands_iPositionFilter ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    push qword [rbp-120]
    call f_jgetf_op__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands_iPositionFilter ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp-120]
    call f_jgetf_threshold__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands_iPositionFilter ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_compare_3__hDSD__xdouble_String_double ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L20
    mov qword [rbp-80], 0
    jmp .L13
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
    jmp .L23
.L16:
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
.L23:
    jmp .L12
.L13:
    push qword [rbp-88]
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
    cmp qword [rbp-80], 0
    jz .L26
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    mov [rbp-32], rax
.L26:
    jmp .L6
.L7:
    push qword [rbp-40]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L27:
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDInstructionOperands__m_countInstances_2__pSZ: ; jsig III>I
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
    cmp qword [rbp-24], 0
    jz .L1
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_countLayers ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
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
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_countLayers ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collectScene_2__hSO ; jsig III>I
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
    cmp qword [rbp-24], 0
    jz .L5
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_countLayers ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_pickedCount_2__hSO ; jsig III>I
    add rsp, 24
    jmp .L6
.L5:
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_countLayers ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
.L6:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDInstructionOperands__init_2: ; jsig III>I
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
    call f_GDInstructionOperands__initFields ; jsig I>I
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
    call f_GDInstructionOperands__uset_scene ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDInstructionOperands__uset_game ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    call f_GDInstructionOperands__uset_state ; jsig II>I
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
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_GDInstructionOperands__uset_variables ; jsig II>I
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
f_GDInstructionOperands__new_2: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDInstructionOperands__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDInstructionOperands
    push jsize_GDInstructionOperands
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDInstructionOperands__init_2 ; jsig III>I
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
f_GDInstructionOperands__m_collect_2__pSO__xString_ArrayList: ; jsig III>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_collectScene_2__hSO__xString_ArrayList ; jsig III>I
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_pointerSelection ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L3
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_pointerSelection ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_equals_1__hS ; jsig II>I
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
    push qword [rbp-24]
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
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
    mov rax, 1
    mov [rbp-40], rax
.L6:
    cmp qword [rbp-40], 0
    jnz .L8
    mov rax, [rbp-32]
    sub rax, 1
    movsxd rax, eax
    mov [rbp-32], rax
.L8:
    mov qword [rbp-40], 0
    cmp qword [rbp-32], 0
    jge .L9
    jmp .L7
.L9:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_MouseX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_MouseY_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_overPointer_3__hOII ; jsig IIII>I
    add rsp, 32
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_removeAt_1 ; jsig II>I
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
    jmp .L12
.L10:
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
.L12:
    jmp .L6
.L7:
    jmp .L14
.L2:
    cmp qword [g_jexc], 0
    je .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
.L14:
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_instanceFilters ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    xor eax, eax
    mov [rbp-48], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
.L17:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    mov rax, [rbp-48]
    push rax
    push qword [rbp-40]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L19
    jmp .L18
.L19:
    push qword [rbp-40]
    push qword [rbp-48]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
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
    inc qword [rbp-48]
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jm_picks_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    call f_jm_restrict_1__hO__xArrayList ; jsig II>I
    add rsp, 16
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
    jmp .L17
.L18:
    push qword [rbp-32]
    call f_jr_lto ; jsig I>I
    add rsp, 8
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
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDInstructionOperands__m_copyGridFields_3__pOOA__xGDGameLayer_GDGameLayer_StringAA: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp-8]
    cmp qword [rbp-16], 0
    je .L4
    cmp qword [rbp-32], 0
    je .L4
    push qword [rbp-16]
    call f_jm_isDestroyed_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L4
    push qword [rbp-32]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    mov rax, [rbp-40]
    mov [rbp-56], rax
    push qword [rbp-56]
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
    xor eax, eax
    mov [rbp-64], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
.L8:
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
    jl .L10
    jmp .L9
.L10:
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
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    inc qword [rbp-64]
    call f_jr_lmark ; jsig >I
    mov [rbp-88], rax
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_name__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    jmp .L8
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
    push qword [rbp-80]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp+40]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    call f_jm_has_2__hOS ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L16
    push qword [rbp+40]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    call f_jm_get_2__hOS ; jsig III>I
    add rsp, 24
    jmp .L17
.L16:
    push qword [rbp-80]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
.L17:
    mov [rbp-104], rax
    push qword [rbp-104]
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
    push qword [rbp+40]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    push qword [rbp-104]
    call f_jm_set_3__hOSO ; jsig IIII>I
    add rsp, 32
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
    push qword [rbp-88]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L8
.L9:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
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
f_GDInstructionOperands__m_collectScene_2__pSO__xString_ArrayList: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-24]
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_releasedGroups__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_releasedGroups__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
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
    push qword [rbp-40]
    call f_jm_isDestroyed_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II>I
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
.L4:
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
    jmp .L8
.L2:
    cmp qword [g_jexc], 0
    je .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
.L8:
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_scene ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_collect_3__hOSO ; jsig IIII>I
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
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_collect_3__hOSO ; jsig IIII>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDInstructionOperands__m_owner_1__pS: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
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
    push qword [rbp-16]
    push 91
    call f_String__m_indexOfChar_1 ; jsig II>I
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
    cmp qword [rbp-32], 0
    jge .L3
    mov rax, [rbp-24]
    jmp .L4
.L3:
    cmp qword [rbp-24], 0
    jge .L5
    mov rax, [rbp-32]
    jmp .L6
.L5:
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
.L6:
.L4:
    mov [rbp-40], rax
    cmp qword [rbp-40], 0
    jge .L7
    mov rax, [rbp-16]
    jmp .L8
.L7:
    push qword [rbp-16]
    push 0
    push qword [rbp-40]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
.L8:
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_scene ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_has_2__hOS ; jsig III>I
    add rsp, 24
    test rax, rax
    jnz .L11
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_has_2__hOS ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L11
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_game ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L13
.L10:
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
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_scene ; jsig I>I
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
; jstr 98f8608787a58a162c88 1 34
f_GDInstructionOperands__s_unquote_1__pS: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 72
    call f_GDInstructionOperands__clinit ; jsig >I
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
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    cmp rax, 2
    jl .L2
    push qword [rbp-16]
    lea rax, [jlso_98f8608787a58a162c88]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-16]
    lea rax, [jlso_98f8608787a58a162c88]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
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
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
    push qword [rbp-16]
    push 1
    push qword [rbp-16]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    mov [rbp-32], rax
    push qword [rbp-32]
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
    push qword [rbp-8]
    push qword [rbp-32]
    push 92
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    test rax, rax
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L6
.L5:
    cmp qword [g_jexc], 0
    je .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
.L6:
    call f_StringBuilder__new_0 ; jsig >I
    mov [rbp-40], rax
    push qword [rbp-40]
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
    xor eax, eax
    mov [rbp-48], rax
    mov rax, 1
    mov [rbp-56], rax
.L9:
    cmp qword [rbp-56], 0
    jnz .L11
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    mov [rbp-48], rax
.L11:
    mov qword [rbp-56], 0
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp-32]
    call f_jm_length_0 ; jsig I>I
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
    push qword [rbp-32]
    push qword [rbp-48]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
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
    cmp qword [rbp-64], 92
    jne .L15
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L15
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
    push qword [rbp-32]
    lea rax, [rbp-48]
    push rax
    call f_jr_preinc ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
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
    cmp qword [rbp-72], 92
    je .L18
    cmp qword [rbp-72], 34
    je .L18
    push qword [rbp-40]
    push 92
    call f_jr_strOfChar ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1 ; jsig II>I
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
.L18:
    push qword [rbp-40]
    push qword [rbp-72]
    call f_jr_strOfChar ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1 ; jsig II>I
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
.L14:
    cmp qword [g_jexc], 0
    je .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L23
.L22:
    push qword [rbp-40]
    push qword [rbp-64]
    call f_jr_strOfChar ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1 ; jsig II>I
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
.L23:
.L21:
    jmp .L9
.L10:
    cmp qword [g_jexc], 0
    je .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
    push qword [rbp-8]
    push qword [rbp-40]
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L26
.L1:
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
    push qword [rbp-16]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr f83ba479f0a70ee12b70 1 61
; jstr f259a272b40b6126e2ff 2 61 61
; jstr e26b735b5bcf79771129 2 33 61
; jstr 50ba77e8d9e8a6114a96 2 60 62
; jstr a6ccbd9f07424f424c52 1 60
; jstr 652b9d9a570db8bfd750 2 60 61
; jstr 60f0933a262c16b7b738 1 62
; jstr bb60adc62a04daddc7f5 2 62 61
; jstr 530a6c8f2e419e19848d 11 67 111 109 112 97 114 105 115 111 110 32
f_GDInstructionOperands__s_compare_3__pDSD: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 48
    call f_GDInstructionOperands__clinit ; jsig >I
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
    lea rax, [jlso_f83ba479f0a70ee12b70]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L5
    push qword [rbp-48]
    lea rax, [jlso_f259a272b40b6126e2ff]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
.L5:
    push qword [rbp-8]
    mov rax, [rbp-16]
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L6
    jne .L6
    mov eax, 1
    jmp .L7
.L6:
    xor eax, eax
.L7:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L8
.L4:
    push qword [rbp-48]
    lea rax, [jlso_e26b735b5bcf79771129]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L10
    push qword [rbp-48]
    lea rax, [jlso_50ba77e8d9e8a6114a96]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
.L10:
    push qword [rbp-8]
    mov rax, [rbp-16]
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L13
    je .L11
.L13:
    mov eax, 1
    jmp .L12
.L11:
    xor eax, eax
.L12:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L14
.L9:
    push qword [rbp-48]
    lea rax, [jlso_a6ccbd9f07424f424c52]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L15
    push qword [rbp-8]
    mov rax, [rbp-16]
    mov rcx, [rbp-32]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L16
    mov eax, 1
    jmp .L17
.L16:
    xor eax, eax
.L17:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L18
.L15:
    push qword [rbp-48]
    lea rax, [jlso_652b9d9a570db8bfd750]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L19
    push qword [rbp-8]
    mov rax, [rbp-16]
    mov rcx, [rbp-32]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L20
    mov eax, 1
    jmp .L21
.L20:
    xor eax, eax
.L21:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L22
.L19:
    push qword [rbp-48]
    lea rax, [jlso_60f0933a262c16b7b738]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L23
    push qword [rbp-8]
    mov rax, [rbp-16]
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L24
    mov eax, 1
    jmp .L25
.L24:
    xor eax, eax
.L25:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L26
.L23:
    push qword [rbp-48]
    lea rax, [jlso_bb60adc62a04daddc7f5]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L27
    push qword [rbp-8]
    mov rax, [rbp-16]
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L28
    mov eax, 1
    jmp .L29
.L28:
    xor eax, eax
.L29:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L30
.L27:
    lea rax, [jlso_530a6c8f2e419e19848d]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jr_concat ; jsig II>I
    add rsp, 16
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
    jz .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L31:
.L30:
.L26:
.L22:
.L18:
.L14:
.L8:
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
f_GDInstructionOperands__m_expressionProperty_2__pOS__xGDObject_String: ; jsig III>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    call f_GDInstructionOperands__s_property_2__hOS__xGDObject_String ; jsig II>I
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
f_GDInstructionOperands__s_halfExtent_2__pOZ: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 56
    call f_GDInstructionOperands__clinit ; jsig >I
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
    cmp qword [rbp-24], 0
    jz .L1
    push qword [rbp-16]
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    jmp .L2
.L1:
    push qword [rbp-16]
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
.L2:
    cvtsi2sd xmm0, rax
    movq rax, xmm0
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
    cmp qword [rbp-24], 0
    jz .L4
    push qword [rbp-16]
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    jmp .L5
.L4:
    push qword [rbp-16]
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
.L5:
    cvtsi2sd xmm0, rax
    movq rax, xmm0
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
    call f_jm_Angle_0 ; jsig I>I
    add rsp, 8
    push rax
    push 180
    call f_jirem ; jsig II>I
    add rsp, 16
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
    cmp qword [rbp-48], 0
    jne .L8
    push qword [rbp-8]
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    mov rax, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp-48]
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    cmp rax, 90
    jne .L9
    push qword [rbp-8]
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    mov rax, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
    mov rax, [rbp-48]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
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
    push qword [rbp-56]
    call f_Math__s_cos_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp-56]
    call f_Math__s_sin_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-40]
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
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr df45de37ed2f298d29a9 15 66 111 117 110 100 105 110 103 66 111 120 76 101 102 116
; jstr 080aa3efaf23e8bad30e 16 66 111 117 110 100 105 110 103 66 111 120 82 105 103 104 116
f_GDInstructionOperands__s_edgeCoordinate_2__pOS: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 40
    call f_GDInstructionOperands__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+24]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    lea rax, [jlso_df45de37ed2f298d29a9]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L3
    lea rax, [jlso_080aa3efaf23e8bad30e]
    shr rax, 3
    push rax
    push qword [rbp-32]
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
    mov [rbp-40], rax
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
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_GDInstructionOperands__s_property_2__hOS ; jsig II>I
    add rsp, 16
    push rax
    cmp qword [rbp-40], 0
    jz .L5
    push qword [rbp-16]
    call f_jm_spriteOriginX_0 ; jsig I>I
    add rsp, 8
    jmp .L6
.L5:
    push qword [rbp-16]
    call f_jm_spriteOriginY_0 ; jsig I>I
    add rsp, 8
.L6:
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr b034835e412287ab6e29 18 66 111 117 110 100 105 110 103 66 111 120 67 101 110 116 101 114 88
; jstr 743995b9d2b36ff949f5 18 66 111 117 110 100 105 110 103 66 111 120 67 101 110 116 101 114 89
f_GDInstructionOperands__s_movingCenter_2__pOZ: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 40
    call f_GDInstructionOperands__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+24]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    cmp qword [rbp-32], 0
    jz .L1
    push qword [rbp-16]
    call f_jm_spriteOriginX_0 ; jsig I>I
    add rsp, 8
    jmp .L2
.L1:
    push qword [rbp-16]
    call f_jm_spriteOriginY_0 ; jsig I>I
    add rsp, 8
.L2:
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
    cmp qword [rbp-40], 0
    jne .L4
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    cmp qword [rbp-32], 0
    jz .L5
    lea rax, [jlso_b034835e412287ab6e29]
    shr rax, 3
    jmp .L6
.L5:
    lea rax, [jlso_743995b9d2b36ff949f5]
    shr rax, 3
.L6:
    push rax
    call f_GDInstructionOperands__s_property_2__hOS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-8]
    cmp qword [rbp-32], 0
    jz .L7
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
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
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    jmp .L8
.L7:
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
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
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
.L8:
    push rax
    mov rax, [rbp-40]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr df45de37ed2f298d29a9 15 66 111 117 110 100 105 110 103 66 111 120 76 101 102 116
; jstr 080aa3efaf23e8bad30e 16 66 111 117 110 100 105 110 103 66 111 120 82 105 103 104 116
; jstr 4d2dea0fefc1565f3ae3 14 66 111 117 110 100 105 110 103 66 111 120 84 111 112
; jstr 5f3bf32227703a04856f 17 66 111 117 110 100 105 110 103 66 111 120 66 111 116 116 111 109
f_GDInstructionOperands__s_distanceToClosestEdge_2__pOO: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 72
    call f_GDInstructionOperands__clinit ; jsig >I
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
    push qword [rbp-24]
    push 1
    call f_GDInstructionOperands__s_movingCenter_2__hOZ__xGDGameLayer_boolean ; jsig II>I
    add rsp, 16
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
    push qword [rbp-24]
    push 0
    call f_GDInstructionOperands__s_movingCenter_2__hOZ__xGDGameLayer_boolean ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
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
    lea rax, [jlso_df45de37ed2f298d29a9]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_edgeCoordinate_2__hOS__xGDGameLayer_String ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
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
    lea rax, [jlso_080aa3efaf23e8bad30e]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_edgeCoordinate_2__hOS__xGDGameLayer_String ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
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
    lea rax, [jlso_4d2dea0fefc1565f3ae3]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_edgeCoordinate_2__hOS__xGDGameLayer_String ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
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
    push qword [rbp-16]
    lea rax, [jlso_5f3bf32227703a04856f]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_edgeCoordinate_2__hOS__xGDGameLayer_String ; jsig II>I
    add rsp, 16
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
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L7
    mov rax, [rbp-32]
    mov rcx, [rbp-56]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L7
    mov rax, [rbp-40]
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L7
    mov rax, [rbp-40]
    mov rcx, [rbp-72]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L7
    push qword [rbp-8]
    mov rax, [rbp-32]
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-56]
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-40]
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-72]
    mov rcx, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
    push qword [rbp-8]
    mov rax, [rbp-32]
    push rax
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-32]
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-40]
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-40]
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_hypot_2__hDD ; jsig II>I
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
f_GDInstructionOperands__m_rectangleObjects_1__pS: ; jsig II>I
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
    call f_GDInstructionOperands__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDGameLayer
    call f_jisa ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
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
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hO__xGDGameLayer ; jsig II>I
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
.L1:
    cmp qword [g_jexc], 0
    je .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L6
.L5:
    push qword [rbp+24]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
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
.L6:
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
; jstr 3e5b3a17816eda3b11f4 7 79 112 97 99 105 116 121
; jstr dde0fdfe11fb8e1d05c1 11 67 117 114 114 101 110 116 84 105 109 101
; jstr 96dae63dcc7cfbfccab0 8 68 117 114 97 116 105 111 110
; jstr 462af550b0c08f3a6b2c 6 86 111 108 117 109 101
; jstr d8d0e807ad3a23af8aeb 13 80 108 97 121 98 97 99 107 83 112 101 101 100
; jstr b9585062cf835e717018 5 87 105 100 116 104
; jstr 0cbf1f0df404b231c3c7 6 72 101 105 103 104 116
; jstr 1e160201945908b45576 1 88
; jstr 99a22ff80e15a8ca12e3 1 89
; jstr df45de37ed2f298d29a9 15 66 111 117 110 100 105 110 103 66 111 120 76 101 102 116
; jstr 4d2dea0fefc1565f3ae3 14 66 111 117 110 100 105 110 103 66 111 120 84 111 112
; jstr 50c0ed435498b9944f9d 7 67 101 110 116 101 114 88
; jstr b034835e412287ab6e29 18 66 111 117 110 100 105 110 103 66 111 120 67 101 110 116 101 114 88
; jstr ea369b987129626a0ac1 7 67 101 110 116 101 114 89
; jstr 743995b9d2b36ff949f5 18 66 111 117 110 100 105 110 103 66 111 120 67 101 110 116 101 114 89
; jstr 080aa3efaf23e8bad30e 16 66 111 117 110 100 105 110 103 66 111 120 82 105 103 104 116
; jstr 5f3bf32227703a04856f 17 66 111 117 110 100 105 110 103 66 111 120 66 111 116 116 111 109
; jstr 6dc59a5f682ee1ab4788 9 65 110 105 109 97 116 105 111 110
; jstr 19068d3339bbef109a1b 19 65 110 105 109 97 116 105 111 110 83 112 101 101 100 83 99 97 108 101
; jstr b402962d3181dc2472bb 22 83 112 105 110 101 79 98 106 101 99 116 58 58 65 110 105 109 97 116 105 111 110
; jstr f4546e567d3736d0266a 35 83 112 105 110 101 79 98 106 101 99 116 58 58 83 112 105 110 101 79 98 106 101 99 116 58 58 65 110 105 109 97 116 105 111 110
; jstr 0e76682957d24659ffa0 6 90 79 114 100 101 114
; jstr 7b66e8032c3bdfef82e0 9 68 105 114 101 99 116 105 111 110
; jstr 27bea0df06f4080d269d 6 83 99 97 108 101 88
; jstr 9c29830783a0065ce156 6 83 99 97 108 101 89
; jstr bd44cb9b95969428837a 5 65 110 103 108 101
; jstr e17132329a3d4ad1dbd5 16 79 98 106 101 99 116 32 112 114 111 112 101 114 116 121 32
f_GDInstructionOperands__s_property_2__pOS: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 40
    call f_GDInstructionOperands__clinit ; jsig >I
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
.L1:
    push qword [rbp-24]
    call f_jr_unnull ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp-40]
    lea rax, [jlso_3e5b3a17816eda3b11f4]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_opacity__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L5
.L4:
    push qword [rbp-40]
    lea rax, [jlso_dde0fdfe11fb8e1d05c1]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_video__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_time_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L7
.L6:
    push qword [rbp-40]
    lea rax, [jlso_96dae63dcc7cfbfccab0]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_video__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_duration_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L9
.L8:
    push qword [rbp-40]
    lea rax, [jlso_462af550b0c08f3a6b2c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_video__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_volume_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L11
.L10:
    push qword [rbp-40]
    lea rax, [jlso_d8d0e807ad3a23af8aeb]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp-8]
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L13
.L12:
    push qword [rbp-40]
    lea rax, [jlso_b9585062cf835e717018]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L15
.L14:
    push qword [rbp-40]
    lea rax, [jlso_0cbf1f0df404b231c3c7]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L17
.L16:
    push qword [rbp-40]
    lea rax, [jlso_1e160201945908b45576]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L18
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L19
.L18:
    push qword [rbp-40]
    lea rax, [jlso_99a22ff80e15a8ca12e3]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L20
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L21
.L20:
    push qword [rbp-40]
    lea rax, [jlso_df45de37ed2f298d29a9]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L22
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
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
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    push 1
    call f_GDInstructionOperands__s_halfExtent_2__hOZ__xGDObject_boolean ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L23
.L22:
    push qword [rbp-40]
    lea rax, [jlso_4d2dea0fefc1565f3ae3]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L24
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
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
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    push 0
    call f_GDInstructionOperands__s_halfExtent_2__hOZ__xGDObject_boolean ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L25
.L24:
    push qword [rbp-40]
    lea rax, [jlso_50c0ed435498b9944f9d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L27
    push qword [rbp-40]
    lea rax, [jlso_b034835e412287ab6e29]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L26
.L27:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4602678819172646912 ; 0.5
    push rax
    push qword [rbp-16]
    call f_jgetf_maskAnchorX__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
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
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L28
.L26:
    push qword [rbp-40]
    lea rax, [jlso_ea369b987129626a0ac1]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L30
    push qword [rbp-40]
    lea rax, [jlso_743995b9d2b36ff949f5]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L29
.L30:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4602678819172646912 ; 0.5
    push rax
    push qword [rbp-16]
    call f_jgetf_maskAnchorY__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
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
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L31
.L29:
    push qword [rbp-40]
    lea rax, [jlso_080aa3efaf23e8bad30e]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L32
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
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
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    push 1
    call f_GDInstructionOperands__s_halfExtent_2__hOZ__xGDObject_boolean ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L33
.L32:
    push qword [rbp-40]
    lea rax, [jlso_5f3bf32227703a04856f]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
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
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    push 0
    call f_GDInstructionOperands__s_halfExtent_2__hOZ__xGDObject_boolean ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L35
.L34:
    push qword [rbp-40]
    lea rax, [jlso_6dc59a5f682ee1ab4788]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L36
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L37
.L36:
    push qword [rbp-40]
    lea rax, [jlso_19068d3339bbef109a1b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L38
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_timeScale__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L39
.L38:
    push qword [rbp-40]
    lea rax, [jlso_b402962d3181dc2472bb]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L41
    push qword [rbp-40]
    lea rax, [jlso_f4546e567d3736d0266a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L40
.L41:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_animationMixingDuration__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L42
.L40:
    push qword [rbp-40]
    lea rax, [jlso_0e76682957d24659ffa0]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L43
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_zOrder__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_placementDepthBase__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L44
.L43:
    push qword [rbp-40]
    lea rax, [jlso_7b66e8032c3bdfef82e0]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L45
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_directionOrAngle_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L46
.L45:
    push qword [rbp-40]
    lea rax, [jlso_27bea0df06f4080d269d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L47
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_scaleX__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L48
.L47:
    push qword [rbp-40]
    lea rax, [jlso_9c29830783a0065ce156]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L49
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_scaleY__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L50
.L49:
    push qword [rbp-40]
    lea rax, [jlso_bd44cb9b95969428837a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L51
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_Angle_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L52
.L51:
    lea rax, [jlso_e17132329a3d4ad1dbd5]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jr_concat ; jsig II>I
    add rsp, 16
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
    jz .L53
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L53:
.L52:
.L50:
.L48:
.L46:
.L44:
.L42:
.L39:
.L37:
.L35:
.L33:
.L31:
.L28:
.L25:
.L23:
.L21:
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
    push qword [rbp-32]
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
; jstr 7cce2d39c38b6e352161 22 85 110 98 97 108 97 110 99 101 100 32 101 120 112 114 101 115 115 105 111 110 32
; jstr 01a9c69a27619d225738 5 43 45 42 47 40
; jstr 2a474dcee3291e96d213 2 101 69
f_GDInstructionOperands__s_operator_2__pSS: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 80
    call f_GDInstructionOperands__clinit ; jsig >I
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
    mov rax, -1
    mov [rbp-40], rax
    xor eax, eax
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L1:
    cmp qword [rbp-64], 0
    jnz .L3
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L3:
    mov qword [rbp-64], 0
    push qword [rbp-8]
    mov rax, [rbp-56]
    push rax
    push qword [rbp-16]
    call f_jm_length_0 ; jsig I>I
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
    push qword [rbp-16]
    push qword [rbp-56]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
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
    cmp qword [rbp-48], 0
    jz .L6
    cmp qword [rbp-72], 92
    jne .L6
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
    jmp .L1
.L6:
    cmp qword [rbp-72], 34
    jne .L7
    mov rax, [rbp-48]
    test rax, rax
    sete al
    movzx eax, al
    mov [rbp-48], rax
.L7:
    cmp qword [rbp-48], 0
    jz .L8
    jmp .L1
.L8:
    cmp qword [rbp-72], 40
    je .L10
    cmp qword [rbp-72], 91
    jne .L9
.L10:
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    mov [rbp-32], rax
.L9:
    cmp qword [rbp-72], 41
    je .L12
    cmp qword [rbp-72], 93
    jne .L11
.L12:
    mov rax, [rbp-32]
    sub rax, 1
    movsxd rax, eax
    mov [rbp-32], rax
.L11:
    cmp qword [rbp-32], 0
    jge .L13
    lea rax, [jlso_7cce2d39c38b6e352161]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jr_concat ; jsig II>I
    add rsp, 16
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
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L14:
.L13:
    push qword [rbp-8]
    cmp qword [rbp-32], 0
    jne .L16
    push qword [rbp-24]
    push qword [rbp-72]
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    test rax, rax
    jl .L16
    mov eax, 1
    jmp .L17
.L16:
    xor eax, eax
.L17:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L15
    mov rax, [rbp-56]
    sub rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L18:
    push qword [rbp-8]
    cmp qword [rbp-80], 0
    jl .L21
    push qword [rbp-16]
    push qword [rbp-80]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_Character__s_isWhitespace_1__hC ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L21
    mov eax, 1
    jmp .L22
.L21:
    xor eax, eax
.L22:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L20
    jmp .L19
.L20:
    mov rax, [rbp-80]
    sub rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
    jmp .L18
.L19:
    cmp qword [g_jexc], 0
    je .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L23:
    push qword [rbp-8]
    cmp qword [rbp-80], 0
    jl .L27
    lea rax, [jlso_01a9c69a27619d225738]
    shr rax, 3
    push rax
    push qword [rbp-16]
    push qword [rbp-80]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    test rax, rax
    jl .L25
.L27:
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
    jmp .L1
    jmp .L28
.L24:
    cmp qword [g_jexc], 0
    je .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L29:
.L28:
    push qword [rbp-8]
    cmp qword [rbp-80], 0
    jle .L31
    lea rax, [jlso_2a474dcee3291e96d213]
    shr rax, 3
    push rax
    push qword [rbp-16]
    push qword [rbp-80]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    test rax, rax
    jl .L31
    push qword [rbp-16]
    mov rax, [rbp-80]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_Character__s_isDigit_1__hC ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L31
    cmp qword [rbp-72], 43
    je .L33
    cmp qword [rbp-72], 45
    jne .L31
.L33:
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
    jmp .L1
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
    mov rax, [rbp-56]
    mov [rbp-40], rax
    jmp .L36
.L15:
    cmp qword [g_jexc], 0
    je .L37
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L37:
.L36:
    jmp .L1
.L2:
    cmp qword [g_jexc], 0
    je .L38
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L38:
    cmp qword [rbp-32], 0
    jne .L40
    cmp qword [rbp-48], 0
    jz .L39
.L40:
    lea rax, [jlso_7cce2d39c38b6e352161]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jr_concat ; jsig II>I
    add rsp, 16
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
    jz .L41
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L41:
.L39:
    push qword [rbp-8]
    push qword [rbp-40]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 99cb2c482234520f49e0 12 116 104 105 115 46 103 100 85 116 105 108 46
; jstr 2e7f0de3f0a633855b3a 7 103 100 85 116 105 108 46
f_GDInstructionOperands__s_term_1__pS: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 24
    call f_GDInstructionOperands__clinit ; jsig >I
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
    call f_jm_trim_0 ; jsig I>I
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
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_99cb2c482234520f49e0]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_99cb2c482234520f49e0]
    shr rax, 3
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_2e7f0de3f0a633855b3a]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_2e7f0de3f0a633855b3a]
    shr rax, 3
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L6
.L5:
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
    push qword [rbp-24]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 8fb35690eed10380b78b 13 116 104 105 115 46 103 108 111 98 97 108 115 46
; jstr 5cf147713a9b9e410802 17 116 104 105 115 46 103 97 109 101 71 108 111 98 97 108 115 46
; jstr d6f1b7a2401d405f52d0 8 103 108 111 98 97 108 115 46
; jstr ddb12b2adc4b35cbd93b 12 103 97 109 101 71 108 111 98 97 108 115 46
; jstr e3b00e1e8da6db677c4c 5 116 104 105 115 46
f_GDInstructionOperands__s_path_1__pS: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 24
    call f_GDInstructionOperands__clinit ; jsig >I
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
    call f_jm_trim_0 ; jsig I>I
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
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_8fb35690eed10380b78b]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_8fb35690eed10380b78b]
    shr rax, 3
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_5cf147713a9b9e410802]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_5cf147713a9b9e410802]
    shr rax, 3
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L6
.L5:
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
    push qword [rbp-24]
    lea rax, [jlso_d6f1b7a2401d405f52d0]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_d6f1b7a2401d405f52d0]
    shr rax, 3
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L9
.L8:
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
    push qword [rbp-24]
    lea rax, [jlso_ddb12b2adc4b35cbd93b]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_ddb12b2adc4b35cbd93b]
    shr rax, 3
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L12
.L11:
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
.L12:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_e3b00e1e8da6db677c4c]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_e3b00e1e8da6db677c4c]
    shr rax, 3
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L15
.L14:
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
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 5cf147713a9b9e410802 17 116 104 105 115 46 103 97 109 101 71 108 111 98 97 108 115 46
; jstr ddb12b2adc4b35cbd93b 12 103 97 109 101 71 108 111 98 97 108 115 46
; jstr e3b00e1e8da6db677c4c 5 116 104 105 115 46
; jstr d6f1b7a2401d405f52d0 8 103 108 111 98 97 108 115 46
f_GDInstructionOperands__m_scope_1__pS: ; jsig II>I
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
    lea rax, [jlso_5cf147713a9b9e410802]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L4
    push qword [rbp-16]
    lea rax, [jlso_ddb12b2adc4b35cbd93b]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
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
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_game ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp-16]
    lea rax, [jlso_e3b00e1e8da6db677c4c]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L10
    push qword [rbp-16]
    lea rax, [jlso_d6f1b7a2401d405f52d0]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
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
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_scene ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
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
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_owner_1__hS__xString ; jsig II>I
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
f_GDInstructionOperands__s_stringValue_1__pO: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    call f_GDInstructionOperands__clinit ; jsig >I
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
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Number
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
    push qword [rbp-16]
    call f_jcast_Number ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jm_doubleValue_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_longValue_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L4
    jne .L4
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
    push qword [rbp-32]
    call f_jm_longValue_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L6
.L3:
    cmp qword [g_jexc], 0
    je .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
.L6:
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L1:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_strOf ; jsig I>I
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
; jstr d368224758b103b0bb2e 1 93
; jstr acd4c065f9f3b51182e3 2 93 91
; jstr d41d8cd98f00b204e980 0
f_GDInstructionOperands__m_variableText_2__pOS__xAny_String: ; jsig III>I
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
    push qword [rbp-24]
    push 91
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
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
    cmp qword [rbp-32], 0
    jle .L3
    push qword [rbp-24]
    lea rax, [jlso_d368224758b103b0bb2e]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp-24]
    lea rax, [jlso_acd4c065f9f3b51182e3]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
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
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
    push qword [rbp-24]
    push 0
    push qword [rbp-32]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-48]
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-48]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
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
    push qword [rbp-8]
    push qword [rbp-64]
    call f_Object__m_getClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isArray_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp+32]
    push qword [rbp-24]
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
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
    cmp qword [rbp-72], 0
    jl .L13
    mov rax, [rbp-72]
    push rax
    push qword [rbp-64]
    call f_Array__s_getLength_1__hO__xAny ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L11
.L13:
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
    push qword [rbp-8]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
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
    push qword [rbp-8]
    push qword [rbp-64]
    push qword [rbp-72]
    call f_Array__s_get_2__hOI__xAny_int ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_stringValue_1__hO__xObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L16
.L8:
    cmp qword [g_jexc], 0
    je .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
.L16:
    push qword [rbp-56]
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
    push qword [rbp-40]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L20
.L2:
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
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L22
    push qword [rbp-8]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L23
.L22:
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
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    call f_GDInstructionOperands__s_stringValue_1__hO ; jsig I>I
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
f_GDInstructionOperands__s_channel_4__pDDDI: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 64
    call f_GDInstructionOperands__clinit ; jsig >I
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
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 30
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-16]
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
    mov rax, 12
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fmod ; jsig DD>D
    add rsp, 16
    mov [rbp-48], rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp-32]
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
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
    mov [rbp-56], rax
    mov rax, -1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 3
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 9
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
    push qword [rbp-8]
    mov rax, 255
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-56]
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-32]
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
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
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
; jstr 13edf26cbccaba686359 1 44
f_GDInstructionOperands__m_rgbMean_1__pS: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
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
    push qword [rbp-16]
    push 0
    push qword [rbp-24]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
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
    push qword [rbp+24]
    push qword [rbp-16]
    push 0
    push qword [rbp-32]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDRichText__s_rgb_1__hS__xString ; jsig I>I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp-16]
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDRichText__s_rgb_1__hS__xString ; jsig I>I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp-16]
    mov rax, [rbp-24]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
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
    call f_StringBuilder__new_0 ; jsig >I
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
    mov rax, 16
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L7:
    cmp qword [rbp-80], 0
    jnz .L9
    mov rax, [rbp-72]
    sub rax, 8
    movsxd rax, eax
    mov [rbp-72], rax
.L9:
    mov qword [rbp-80], 0
    cmp qword [rbp-72], 0
    jge .L10
    jmp .L8
.L10:
    cmp qword [rbp-72], 16
    jge .L11
    push qword [rbp-64]
    push 59
    call f_jr_strOfChar ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1 ; jsig II>I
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
.L11:
    push qword [rbp-40]
    push qword [rbp-72]
    call f_jiushr ; jsig II>I
    add rsp, 16
    and rax, 255
    mov [rbp-88], rax
    push qword [rbp-48]
    push qword [rbp-72]
    call f_jiushr ; jsig II>I
    add rsp, 16
    and rax, 255
    mov [rbp-96], rax
    push qword [rbp-64]
    push 0
    push 255
    mov rax, [rbp-88]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-96]
    sub rax, [rbp-88]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-56]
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
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1 ; jsig II>I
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
    jmp .L7
.L8:
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_toString_0 ; jsig I>I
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
; jstr 13edf26cbccaba686359 1 44
; jstr 775da16af6edfdfef66b 23 69 120 112 101 99 116 101 100 32 72 83 76 32 99 111 109 112 111 110 101 110 116 115
; jstr a97dadef5d80011ef4a5 29 69 120 112 101 99 116 101 100 32 116 104 114 101 101 32 72 83 76 32 99 111 109 112 111 110 101 110 116 115
; jstr ae915e2c4a21c7f481d0 1 59
f_GDInstructionOperands__m_hslToRgb_1__pS: ; jsig II>I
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
    push qword [rbp-16]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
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
    cmp qword [rbp-24], 0
    jg .L2
    lea rax, [jlso_775da16af6edfdfef66b]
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
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
.L2:
    push qword [rbp-16]
    push 0
    push qword [rbp-24]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-32], rax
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
    cmp qword [rbp-32], 0
    jle .L8
    push qword [rbp-16]
    push 0
    push qword [rbp-32]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    test rax, rax
    jl .L6
.L8:
    mov eax, 1
    jmp .L7
.L6:
    xor eax, eax
.L7:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    lea rax, [jlso_a97dadef5d80011ef4a5]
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
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
    jmp .L10
.L5:
    cmp qword [g_jexc], 0
    je .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
.L10:
    push qword [rbp+24]
    push qword [rbp-16]
    push 0
    push qword [rbp-32]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    mov rax, 360
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fmod ; jsig DD>D
    add rsp, 16
    push rax
    mov rax, 360
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 360
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fmod ; jsig DD>D
    add rsp, 16
    mov [rbp-40], rax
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
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 100
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    push qword [rbp-16]
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    mov rax, 100
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-48], rax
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
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 100
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    push qword [rbp-16]
    mov rax, [rbp-24]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    mov rax, 100
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-56], rax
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
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    push 0
    call f_GDInstructionOperands__s_channel_4__hDDDI__xdouble_double_double_int ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_ae915e2c4a21c7f481d0]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    push 8
    call f_GDInstructionOperands__s_channel_4__hDDDI__xdouble_double_double_int ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_ae915e2c4a21c7f481d0]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    push 4
    call f_GDInstructionOperands__s_channel_4__hDDDI__xdouble_double_double_int ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jr_strOfLong ; jsig I>I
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
; jstr 13edf26cbccaba686359 1 44
f_GDInstructionOperands__m_cameraLayer_1__pS: ; jsig II>I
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
    push qword [rbp-16]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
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
    push qword [rbp-8]
    push qword [rbp+24]
    cmp qword [rbp-24], 0
    jge .L2
    mov rax, [rbp-16]
    jmp .L3
.L2:
    push qword [rbp-16]
    push 0
    push qword [rbp-24]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
.L3:
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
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
; jstr 98f8608787a58a162c88 1 34
; jstr bd89b0f8193f8c54fe2f 1 41
f_GDInstructionOperands__m_structurePath_1__pS: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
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
    call f_StringBuilder__new_0 ; jsig >I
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
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-24]
    push 91
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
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
    cmp qword [rbp-48], 0
    jge .L6
    jmp .L5
.L6:
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    push qword [rbp-24]
    push 93
    push qword [rbp-48]
    call f_String__m_indexOfChar_2 ; jsig III>I
    add rsp, 24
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
    cmp qword [rbp-72], -1
    jne .L8
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp-24]
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-72]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp-24]
    push 0
    push qword [rbp-48]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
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
    push qword [rbp+24]
    push qword [rbp-88]
    call f_jm_owner_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-96]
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
    cmp qword [rbp-40], 0
    jne .L13
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    push qword [rbp-88]
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L13
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    push qword [rbp-88]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    call f_Object__m_getClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isArray_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L13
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
    push qword [rbp-32]
    push qword [rbp-88]
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push 46
    call f_jr_strOfChar ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1 ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-80]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1 ; jsig II>I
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
    jmp .L16
.L12:
    cmp qword [g_jexc], 0
    je .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L18
.L17:
    push qword [rbp-8]
    push qword [rbp-80]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    test rax, rax
    jle .L20
    push qword [rbp-80]
    lea rax, [jlso_98f8608787a58a162c88]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L20
    mov eax, 1
    jmp .L21
.L20:
    xor eax, eax
.L21:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L19
    push qword [rbp-32]
    push qword [rbp-24]
    push qword [rbp-40]
    push qword [rbp-48]
    call f_jm_append_3__hSII ; jsig IIII>I
    add rsp, 32
    push rax
    push 46
    call f_jr_strOfChar ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1 ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-80]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_append_1__hS ; jsig II>I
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
    jmp .L23
.L19:
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L25
.L24:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L26
    push qword [rbp-32]
    push qword [rbp-24]
    push qword [rbp-40]
    push qword [rbp-48]
    call f_jm_append_3__hSII ; jsig IIII>I
    add rsp, 32
    push rax
    push 46
    call f_jr_strOfChar ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1 ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_strOf ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1 ; jsig II>I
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
    jmp .L28
.L26:
    cmp qword [g_jexc], 0
    je .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L30
.L29:
    push qword [rbp-8]
    push qword [rbp-80]
    lea rax, [jlso_98f8608787a58a162c88]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L34
    push qword [rbp-80]
    lea rax, [jlso_bd89b0f8193f8c54fe2f]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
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
    push qword [rbp-32]
    push qword [rbp-24]
    push qword [rbp-40]
    push qword [rbp-48]
    call f_jm_append_3__hSII ; jsig IIII>I
    add rsp, 32
    push rax
    push 46
    call f_jr_strOfChar ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1 ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-80]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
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
    jmp .L38
.L37:
    push qword [rbp-32]
    push qword [rbp-24]
    push qword [rbp-40]
    push qword [rbp-48]
    call f_jm_append_3__hSII ; jsig IIII>I
    add rsp, 32
    push rax
    push 46
    call f_jr_strOfChar ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1 ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-80]
    call f_jm_append_1__hS ; jsig II>I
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
.L38:
.L36:
.L30:
.L28:
.L25:
.L23:
.L18:
.L16:
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
    lea rax, [rbp-48]
    push rax
    push qword [rbp-24]
    push 91
    push qword [rbp-40]
    call f_String__m_indexOfChar_2 ; jsig III>I
    add rsp, 24
    push rax
    call f_jasg ; jsig II>I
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
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L4
.L5:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-32]
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I>I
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
; jstr d41d8cd98f00b204e980 0
f_GDInstructionOperands__m_objectText_2__pSS: ; jsig III>I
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
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_other ; jsig I>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_fret ; jsig II>I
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
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sourceLayer_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push qword [rbp-24]
    call f_jm_has_2__hOS__xGDObject_String ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L6
    push qword [rbp+32]
    push qword [rbp-32]
    push qword [rbp-24]
    call f_jm_variableText_2__hOS__xGDObject_String__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    jmp .L7
.L6:
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
.L7:
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 13edf26cbccaba686359 1 44
f_GDInstructionOperands__m_choose_1__pS: ; jsig II>I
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
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    push -1
    call f_jm_split_2__hSI ; jsig III>I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_Random_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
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
; jstr 737b90d3e23fc1f9df7c 1 43
; jstr 910f29381ac9dd248a19 1 45
f_GDInstructionOperands__s_parseChoice_1__pS: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 64
    call f_GDInstructionOperands__clinit ; jsig >I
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
    call f_jm_trim_0 ; jsig I>I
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
    lea rax, [jlso_737b90d3e23fc1f9df7c]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L4
    push qword [rbp-24]
    lea rax, [jlso_910f29381ac9dd248a19]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
.L4:
    mov rax, 1
    jmp .L3
.L2:
    xor eax, eax
.L3:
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
    mov rax, [rbp-32]
    mov [rbp-40], rax
.L6:
    push qword [rbp-8]
    mov rax, [rbp-32]
    push rax
    push qword [rbp-24]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L9
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    cmp rax, 48
    jl .L9
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    cmp rax, 57
    jg .L9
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
    jmp .L7
.L8:
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    mov [rbp-32], rax
    jmp .L6
.L7:
    cmp qword [g_jexc], 0
    je .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    mov rax, [rbp-32]
    sub rax, [rbp-40]
    movsxd rax, eax
    mov [rbp-48], rax
    push qword [rbp-8]
    mov rax, [rbp-32]
    push rax
    push qword [rbp-24]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L13
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    cmp rax, 46
    jne .L13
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
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    mov [rbp-32], rax
.L15:
    push qword [rbp-8]
    mov rax, [rbp-32]
    push rax
    push qword [rbp-24]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L18
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    cmp rax, 48
    jl .L18
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    cmp rax, 57
    jg .L18
    mov eax, 1
    jmp .L19
.L18:
    xor eax, eax
.L19:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L17
    jmp .L16
.L17:
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    mov [rbp-32], rax
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    mov [rbp-48], rax
    jmp .L15
.L16:
    cmp qword [g_jexc], 0
    je .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
    jmp .L21
.L12:
    cmp qword [g_jexc], 0
    je .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L22:
.L21:
    cmp qword [rbp-48], 0
    jne .L23
    push qword [rbp-8]
    call f_Double__sget_NaN ; jsig >I
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L23:
    push qword [rbp-8]
    mov rax, [rbp-32]
    push rax
    push qword [rbp-24]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L25
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    cmp rax, 69
    je .L27
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    cmp rax, 101
    jne .L25
.L27:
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
    lea rax, [rbp-32]
    push rax
    call f_jr_postinc ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-8]
    mov rax, [rbp-32]
    push rax
    push qword [rbp-24]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L29
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    cmp rax, 45
    je .L31
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    cmp rax, 43
    jne .L29
.L31:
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
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    mov [rbp-32], rax
    jmp .L32
.L28:
    cmp qword [g_jexc], 0
    je .L33
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L33:
.L32:
    mov rax, [rbp-32]
    mov [rbp-64], rax
.L34:
    push qword [rbp-8]
    mov rax, [rbp-32]
    push rax
    push qword [rbp-24]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L37
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    cmp rax, 48
    jl .L37
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    cmp rax, 57
    jg .L37
    mov eax, 1
    jmp .L38
.L37:
    xor eax, eax
.L38:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L36
    jmp .L35
.L36:
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    mov [rbp-32], rax
    jmp .L34
.L35:
    cmp qword [g_jexc], 0
    je .L39
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L39:
    mov rax, [rbp-32]
    cmp rax, [rbp-64]
    jne .L40
    mov rax, [rbp-56]
    mov [rbp-32], rax
.L40:
    jmp .L41
.L24:
    cmp qword [g_jexc], 0
    je .L42
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L42:
.L41:
    push qword [rbp-8]
    push qword [rbp-24]
    push 0
    push qword [rbp-32]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_Double__s_parseDouble_1__hS ; jsig I>I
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
; jstr e04a41ccfd2cda78e1eb 3 48 48 48
f_GDInstructionOperands__m_digits_2__pLI: ; jsig III>I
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
    push qword [rbp-16]
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-24]
    jge .L1
    lea rax, [jlso_e04a41ccfd2cda78e1eb]
    shr rax, 3
    push rax
    push 0
    mov rax, [rbp-24]
    push rax
    push qword [rbp-32]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp-32]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    jmp .L2
.L1:
    mov rax, [rbp-32]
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
; jstr 1572dd3511674c9dac03 12 69 77 80 84 89 95 83 84 82 73 78 71
; jstr d41d8cd98f00b204e980 0
; jstr 737b90d3e23fc1f9df7c 1 43
; jstr 98f8608787a58a162c88 1 34
; jstr 9d6a96d9bb6f9a863378 18 46 67 108 105 99 107 101 100 66 117 116 116 111 110 73 100 40 41
; jstr bd89b0f8193f8c54fe2f 1 41
; jstr f7b64480cdd9a67f9fba 14 68 105 97 108 111 103 117 101 84 114 101 101 58 58
; jstr b217a160bd1f15f4719d 6 79 112 116 105 111 110
; jstr d6983927e13ffdb8d908 12 79 112 116 105 111 110 115 67 111 117 110 116
; jstr 72a8172db8f309f59600 13 46 80 105 99 107 101 100 67 104 111 105 99 101
; jstr 14291c396ac4403fe474 14 46 70 111 99 117 115 101 100 67 104 111 105 99 101
; jstr 3cac6ba09a3bf4930ccf 8 46 83 112 101 97 107 101 114
; jstr f5b02de9e2329c7358d6 9 46 80 111 114 116 114 97 105 116
; jstr 8ecb432c896c25e6bc7c 13 46 83 101 108 101 99 116 101 100 73 116 101 109
; jstr e71505256fda25871e34 17 46 76 111 99 107 101 100 73 116 101 109 67 104 111 105 99 101
; jstr bcab600da865345e103e 12 46 70 111 99 117 115 101 100 73 116 101 109
; jstr 893b38d927fe75a9be93 14 83 101 108 101 99 116 101 100 73 116 101 109 73 100
; jstr 10bd380353670b3c65b2 9 46 73 116 101 109 73 99 111 110
; jstr 5a8a53fbd4f8ef651ccd 13 46 69 113 117 105 112 112 101 100 73 116 101 109
; jstr 7f6dbb144cadc8e9236b 14 46 70 97 105 108 117 114 101 82 101 97 115 111 110
; jstr c535a4aaf41c15dfb3a1 27 83 101 116 116 105 110 103 115 68 105 97 108 111 103 58 58 67 104 111 105 99 101 86 97 108 117 101
; jstr a7e800858a9c24e7529d 39 83 101 116 116 105 110 103 115 68 105 97 108 111 103 58 58 116 104 105 115 46 103 100 85 116 105 108 46 67 104 111 105 99 101 86 97 108 117 101
; jstr 523479ac3e73c15ff771 8 46 83 119 105 112 101 58 58
; jstr 31c8430580f2de37cf13 17 65 118 101 114 97 103 101 52 68 105 114 101 99 116 105 111 110
; jstr 32be51b43fdd01782731 17 65 118 101 114 97 103 101 56 68 105 114 101 99 116 105 111 110
; jstr 6984be4627402cc33ec5 22 70 105 108 101 83 121 115 116 101 109 46 68 101 115 107 116 111 112 80 97 116 104
; jstr d2e2aefe5b5909352958 23 70 105 108 101 83 121 115 116 101 109 58 58 68 101 115 107 116 111 112 80 97 116 104
; jstr 3a898f7376ca82da04c1 35 70 105 108 101 83 121 115 116 101 109 58 58 116 104 105 115 46 103 100 85 116 105 108 46 68 101 115 107 116 111 112 80 97 116 104
; jstr c277b2309dd1ba49590d 24 70 105 108 101 83 121 115 116 101 109 46 68 111 99 117 109 101 110 116 115 80 97 116 104
; jstr fd18c83355e26e0ff7ff 25 70 105 108 101 83 121 115 116 101 109 58 58 68 111 99 117 109 101 110 116 115 80 97 116 104
; jstr 6e6244792cbb37dbb98e 37 70 105 108 101 83 121 115 116 101 109 58 58 116 104 105 115 46 103 100 85 116 105 108 46 68 111 99 117 109 101 110 116 115 80 97 116 104
; jstr 262328437d79b9e0fd98 24 70 105 108 101 83 121 115 116 101 109 46 80 97 116 104 68 101 108 105 109 105 116 101 114
; jstr 589869e12cd25db6252d 25 70 105 108 101 83 121 115 116 101 109 58 58 80 97 116 104 68 101 108 105 109 105 116 101 114
; jstr 317bdefe4fa8c090eb94 37 70 105 108 101 83 121 115 116 101 109 58 58 116 104 105 115 46 103 100 85 116 105 108 46 80 97 116 104 68 101 108 105 109 105 116 101 114
; jstr 4fd214f0ce0a9d3c36c6 23 70 105 108 101 83 121 115 116 101 109 46 85 115 101 114 72 111 109 101 80 97 116 104
; jstr 70a6a6965da6cfed5d5a 24 70 105 108 101 83 121 115 116 101 109 58 58 85 115 101 114 72 111 109 101 80 97 116 104
; jstr b720417bf915a24858b5 36 70 105 108 101 83 121 115 116 101 109 58 58 116 104 105 115 46 103 100 85 116 105 108 46 85 115 101 114 72 111 109 101 80 97 116 104
; jstr 242f6bdca849e1afa438 24 70 105 108 101 83 121 115 116 101 109 46 68 105 114 101 99 116 111 114 121 78 97 109 101
; jstr cc8986e4cf29d1faa9b7 25 70 105 108 101 83 121 115 116 101 109 58 58 68 105 114 101 99 116 111 114 121 78 97 109 101
; jstr 028b1334f2c6ed78053d 37 70 105 108 101 83 121 115 116 101 109 58 58 116 104 105 115 46 103 100 85 116 105 108 46 68 105 114 101 99 116 111 114 121 78 97 109 101
; jstr 04bf88b4c37fc49e818b 24 70 105 108 101 83 121 115 116 101 109 46 69 120 116 101 110 115 105 111 110 78 97 109 101
; jstr f25fe3914815141afa6b 25 70 105 108 101 83 121 115 116 101 109 58 58 69 120 116 101 110 115 105 111 110 78 97 109 101
; jstr 5b3e9a08e492d6b09ec8 37 70 105 108 101 83 121 115 116 101 109 58 58 116 104 105 115 46 103 100 85 116 105 108 46 69 120 116 101 110 115 105 111 110 78 97 109 101
; jstr 29683c1d0a60c0d57c92 14 76 97 115 116 80 114 101 115 115 101 100 75 101 121
; jstr 2eadffaa534d8afda11a 21 84 111 111 108 98 97 114 58 58 83 101 108 101 99 116 101 100 84 111 111 108
; jstr 681d3f1564b8dac7c18b 33 84 111 111 108 98 97 114 58 58 116 104 105 115 46 103 100 85 116 105 108 46 83 101 108 101 99 116 101 100 84 111 111 108
; jstr b38f35bae958272e5410 7 78 101 119 76 105 110 101
; jstr 8f7cbbbe0e8f898a6fa9 1 10
; jstr cb001c030227fe465418 19 71 101 116 65 114 103 117 109 101 110 116 65 115 83 116 114 105 110 103
; jstr 7dd3bf99e78e9da9130f 14 86 97 114 105 97 98 108 101 83 116 114 105 110 103
; jstr a885273c8732bd3ba5db 1 91
; jstr 3be2a67bf24e2471c1b3 20 71 108 111 98 97 108 86 97 114 105 97 98 108 101 83 116 114 105 110 103
; jstr acd4c065f9f3b51182e3 2 93 91
; jstr 270628ab0d80ee428b35 1 46
; jstr 02f44aa75dc964c7e56a 20 67 104 111 111 115 101 58 58 82 97 110 100 111 109 83 116 114 105 110 103
; jstr 0fa9ce01c58c675a156c 32 67 104 111 111 115 101 58 58 116 104 105 115 46 103 100 85 116 105 108 46 82 97 110 100 111 109 83 116 114 105 110 103
; jstr 4f44385dae4f347ff631 16 65 114 114 97 121 84 111 111 108 115 58 58 74 111 105 110
; jstr c9ece6be0bbdf3fec7f6 28 65 114 114 97 121 84 111 111 108 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 74 111 105 110
; jstr 13edf26cbccaba686359 1 44
; jstr 7287d1830ffcd230bb01 13 83 116 114 82 101 112 108 97 99 101 65 108 108
; jstr f74c1c7bc62c4c09c6ab 13 83 116 114 82 101 112 108 97 99 101 79 110 101
; jstr 7b06a924bc38fd40039b 6 83 117 98 83 116 114
; jstr b52e02c447a4d4a174c2 32 86 111 105 99 101 82 101 99 111 103 110 105 116 105 111 110 58 58 82 101 116 114 105 101 118 101 83 116 97 116 117 115
; jstr e95e099b5a39ca2d9c26 44 86 111 105 99 101 82 101 99 111 103 110 105 116 105 111 110 58 58 116 104 105 115 46 103 100 85 116 105 108 46 82 101 116 114 105 101 118 101 83 116 97 116 117 115
; jstr 970d6867eb19f1a542e7 31 86 111 105 99 101 82 101 99 111 103 110 105 116 105 111 110 58 58 82 101 116 114 105 101 118 101 69 114 114 111 114
; jstr e17111bcaae83910085c 43 86 111 105 99 101 82 101 99 111 103 110 105 116 105 111 110 58 58 116 104 105 115 46 103 100 85 116 105 108 46 82 101 116 114 105 101 118 101 69 114 114 111 114
; jstr 4033feabb32bab264008 37 86 111 105 99 101 82 101 99 111 103 110 105 116 105 111 110 58 58 82 101 116 114 105 101 118 101 116 82 101 115 117 108 116 84 101 120 116
; jstr 0c4aab0a29b16e8b2668 49 86 111 105 99 101 82 101 99 111 103 110 105 116 105 111 110 58 58 116 104 105 115 46 103 100 85 116 105 108 46 82 101 116 114 105 101 118 101 116 82 101 115 117 108 116 84 101 120 116
; jstr 2df7b57ebedf8de5b2b8 33 71 97 109 101 112 97 100 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 71 97 109 101 112 97 100 84 121 112 101
; jstr ce609166241cf1e57244 38 71 97 109 101 112 97 100 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 76 97 115 116 66 117 116 116 111 110 83 116 114 105 110 103
; jstr b4b49b98cc71e50082b7 39 67 111 109 109 111 110 85 116 105 108 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 84 111 76 111 99 97 108 101 83 116 114 105 110 103
; jstr 58ec576f879d1b6b5555 23 84 105 109 101 70 111 114 109 97 116 116 101 114 58 58 67 108 105 112 84 105 109 101
; jstr 021987fb855e1d679599 35 84 105 109 101 70 111 114 109 97 116 116 101 114 58 58 116 104 105 115 46 103 100 85 116 105 108 46 67 108 105 112 84 105 109 101
; jstr 42d582097bc31476ea73 1 58
; jstr 5cdc5c8a560ff71fc00f 45 84 105 109 101 70 111 114 109 97 116 116 101 114 58 58 116 104 105 115 46 103 100 85 116 105 108 46 83 101 99 111 110 100 115 84 111 72 72 77 77 83 83 48 48 48
; jstr 4799f59e64228033afbb 42 80 108 97 121 101 114 65 117 116 104 101 110 116 105 99 97 116 105 111 110 58 58 116 104 105 115 46 103 100 85 116 105 108 46 85 115 101 114 110 97 109 101
; jstr 903a4725878e2c9df44a 19 83 119 105 112 101 71 101 115 116 117 114 101 58 58 76 97 121 101 114
; jstr 9c99e977917df0a643c0 31 83 119 105 112 101 71 101 115 116 117 114 101 58 58 116 104 105 115 46 103 100 85 116 105 108 46 76 97 121 101 114
; jstr b2c9388e88d1a9bd2d3c 19 76 97 114 103 101 78 117 109 98 101 114 84 111 83 116 114 105 110 103
; jstr a465eb72db7c1bb652c9 8 84 111 83 116 114 105 110 103
; jstr d15ce9973fc4dc6f7f8a 18 80 108 97 121 105 110 103 67 97 114 100 58 58 67 111 108 111 114
; jstr 3b97431d55a952e52547 30 80 108 97 121 105 110 103 67 97 114 100 58 58 116 104 105 115 46 103 100 85 116 105 108 46 67 111 108 111 114
; jstr 7c3fe8bbf183fb674741 25 67 111 108 111 114 67 111 110 118 101 114 115 105 111 110 58 58 72 115 108 84 111 82 103 98
; jstr 602c1007b18df10245a1 37 67 111 108 111 114 67 111 110 118 101 114 115 105 111 110 58 58 116 104 105 115 46 103 100 85 116 105 108 46 72 115 108 84 111 82 103 98
; jstr 346c60845aac85947ec9 24 67 111 108 111 114 67 111 110 118 101 114 115 105 111 110 58 58 82 103 98 77 101 97 110
; jstr c49700886c0374809483 36 67 111 108 111 114 67 111 110 118 101 114 115 105 111 110 58 58 116 104 105 115 46 103 100 85 116 105 108 46 82 103 98 77 101 97 110
; jstr 65cd699948176eab5960 15 46 86 97 114 105 97 98 108 101 83 116 114 105 110 103
; jstr da1ac2bdffa10e1c0c7e 14 46 65 110 105 109 97 116 105 111 110 78 97 109 101
; jstr b6438cd3d1cc7cb101e5 11 46 79 98 106 101 99 116 78 97 109 101
; jstr 55927259026c8119245f 7 46 83 116 114 105 110 103
; jstr 9628a4e4c33aa5f79e5b 16 71 68 71 97 109 101 76 97 121 101 114 46 84 101 120 116
; jstr fe042e2f3d20d8b69893 16 46 65 110 105 109 97 116 105 111 110 58 58 78 97 109 101
; jstr f31c34f4e624cf0b3e81 28 46 65 110 105 109 97 116 105 111 110 58 58 116 104 105 115 46 103 100 85 116 105 108 46 78 97 109 101
; jstr 1ca6ae3082786650fc60 6 46 76 97 121 101 114
; jstr e3b00e1e8da6db677c4c 5 116 104 105 115 46
; jstr d6f1b7a2401d405f52d0 8 103 108 111 98 97 108 115 46
; jstr ddb12b2adc4b35cbd93b 12 103 97 109 101 71 108 111 98 97 108 115 46
; jstr d368224758b103b0bb2e 1 93
; jstr 14bee653eb83b10db7a6 2 93 46
f_GDInstructionOperands__m_text_1__pS: ; jsig II>I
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
    call f_GDInstructionOperands__s_term_1__hS__xString ; jsig I>I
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
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L5
    push qword [rbp-24]
    lea rax, [jlso_1572dd3511674c9dac03]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_fret ; jsig II>I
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
    push qword [rbp-24]
    lea rax, [jlso_737b90d3e23fc1f9df7c]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-32], rax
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
    cmp qword [rbp-32], 0
    jle .L9
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-24]
    push 0
    push qword [rbp-32]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-24]
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_98f8608787a58a162c88]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push qword [rbp-24]
    call f_GDInstructionOperands__s_unquote_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L11
.L10:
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
    lea rax, [jlso_9d6a96d9bb6f9a863378]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
    push qword [rbp-24]
    push 0
    push qword [rbp-24]
    lea rax, [jlso_9d6a96d9bb6f9a863378]
    shr rax, 3
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_titleClicks__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jm_getOrDefault_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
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
    push qword [rbp-24]
    push 40
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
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
    cmp qword [rbp-40], 0
    jl .L19
    push qword [rbp-24]
    lea rax, [jlso_bd89b0f8193f8c54fe2f]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L19
    mov eax, 1
    jmp .L20
.L19:
    xor eax, eax
.L20:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L18
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    push qword [rbp-24]
    push 0
    push qword [rbp-40]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-24]
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_f7b64480cdd9a67f9fba]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L23
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    push qword [rbp-56]
    lea rax, [jlso_f7b64480cdd9a67f9fba]
    shr rax, 3
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_term_1__hS__xString ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    lea rax, [jlso_b217a160bd1f15f4719d]
    shr rax, 3
    push rax
    push qword [rbp-80]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L25
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_dialogue__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_option_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L26
.L25:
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
    lea rax, [jlso_d6983927e13ffdb8d908]
    shr rax, 3
    push rax
    push qword [rbp-80]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L28
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_dialogue__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_optionCount_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L29
.L28:
    cmp qword [g_jexc], 0
    je .L30
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L30:
.L29:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_dialogue__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    push qword [rbp-64]
    call f_GDInstructionOperands__s_unquote_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_expression_2__hSS__xString_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L31
.L23:
    cmp qword [g_jexc], 0
    je .L32
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L32:
.L31:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_72a8172db8f309f59600]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L36
    push qword [rbp-56]
    lea rax, [jlso_14291c396ac4403fe474]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L36
    push qword [rbp-56]
    lea rax, [jlso_3cac6ba09a3bf4930ccf]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L36
    push qword [rbp-56]
    lea rax, [jlso_f5b02de9e2329c7358d6]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
.L36:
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
    push qword [rbp+24]
    push qword [rbp-56]
    push 0
    push qword [rbp-56]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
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
    jz .L38
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sourceLayer_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_dialogueBox__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    mov rax, [rbp-80]
    push rax
    call f_GDDialogueBox__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L40
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_72a8172db8f309f59600]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L41
    push qword [rbp-8]
    push qword [rbp-80]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_frameIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_picked_1__hL__xlong ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L42
.L41:
    cmp qword [g_jexc], 0
    je .L43
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L43:
.L42:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_14291c396ac4403fe474]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L44
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jm_focusedChoice_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L45
.L44:
    cmp qword [g_jexc], 0
    je .L46
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L46:
.L45:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_3cac6ba09a3bf4930ccf]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L47
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jm_speaker_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L48
.L47:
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
    push qword [rbp-80]
    call f_jm_portrait_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L50
.L40:
    cmp qword [g_jexc], 0
    je .L51
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L51:
.L50:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L52
.L38:
    cmp qword [g_jexc], 0
    je .L53
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L53:
.L52:
    jmp .L54
.L33:
    cmp qword [g_jexc], 0
    je .L55
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L55:
.L54:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_8ecb432c896c25e6bc7c]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L59
    push qword [rbp-56]
    lea rax, [jlso_e71505256fda25871e34]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L59
    push qword [rbp-56]
    lea rax, [jlso_bcab600da865345e103e]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L57
.L59:
    mov eax, 1
    jmp .L58
.L57:
    xor eax, eax
.L58:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L56
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    push qword [rbp+24]
    push qword [rbp-56]
    push 0
    push qword [rbp-56]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L61
    push qword [rbp-8]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L62
.L61:
    cmp qword [g_jexc], 0
    je .L63
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L63:
.L62:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sourceLayer_1__hO ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L64
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L64:
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_characterSelector__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_GDCharacterSelector__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L65
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_e71505256fda25871e34]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L66
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_characterSelector__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_lockedChoice_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L67
.L66:
    cmp qword [g_jexc], 0
    je .L68
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L68:
.L67:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_bcab600da865345e103e]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L69
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_characterSelector__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_focused_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L70
.L69:
    cmp qword [g_jexc], 0
    je .L71
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L71:
.L70:
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jgetf_characterSelector__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_selected_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L72
.L65:
    cmp qword [g_jexc], 0
    je .L73
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L73:
.L72:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-80]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_893b38d927fe75a9be93]
    shr rax, 3
    push rax
    call f_jm_variableText_2__hOS__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L74
.L56:
    cmp qword [g_jexc], 0
    je .L75
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L75:
.L74:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_10bd380353670b3c65b2]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L79
    push qword [rbp-56]
    lea rax, [jlso_5a8a53fbd4f8ef651ccd]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L79
    push qword [rbp-56]
    lea rax, [jlso_7f6dbb144cadc8e9236b]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L77
.L79:
    mov eax, 1
    jmp .L78
.L77:
    xor eax, eax
.L78:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L76
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    push qword [rbp+24]
    push qword [rbp-56]
    push 0
    push qword [rbp-56]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L81
    push qword [rbp-8]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L82
.L81:
    cmp qword [g_jexc], 0
    je .L83
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L83:
.L82:
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_shop__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_7f6dbb144cadc8e9236b]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L85
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jm_failure_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L86
.L85:
    cmp qword [g_jexc], 0
    je .L87
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L87:
.L86:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_10bd380353670b3c65b2]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L88
    push qword [rbp-80]
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_image_1__hS__xString ; jsig II>I
    add rsp, 16
    jmp .L89
.L88:
    push qword [rbp-80]
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equipped_1__hS__xString ; jsig II>I
    add rsp, 16
.L89:
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L90
.L76:
    cmp qword [g_jexc], 0
    je .L91
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L91:
.L90:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_c535a4aaf41c15dfb3a1]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L95
    push qword [rbp-56]
    lea rax, [jlso_a7e800858a9c24e7529d]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L93
.L95:
    mov eax, 1
    jmp .L94
.L93:
    xor eax, eax
.L94:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L92
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_dialogs__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_label_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L96
.L92:
    cmp qword [g_jexc], 0
    je .L97
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L97:
.L96:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_523479ac3e73c15ff771]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L99
    push qword [rbp-56]
    lea rax, [jlso_31c8430580f2de37cf13]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L99
    mov eax, 1
    jmp .L100
.L99:
    xor eax, eax
.L100:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L98
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_objectSwipe__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jm_average_1__hZ__xboolean ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L101
.L98:
    cmp qword [g_jexc], 0
    je .L102
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L102:
.L101:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_523479ac3e73c15ff771]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L104
    push qword [rbp-56]
    lea rax, [jlso_32be51b43fdd01782731]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L104
    mov eax, 1
    jmp .L105
.L104:
    xor eax, eax
.L105:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L103
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_objectSwipe__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jm_average_1__hZ__xboolean ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L106
.L103:
    cmp qword [g_jexc], 0
    je .L107
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L107:
.L106:
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
.L108:
    push qword [rbp-56]
    call f_jr_unnull ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    xor eax, eax
    mov [rbp-88], rax
    push qword [rbp-80]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L111
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L112
.L111:
    push qword [rbp-80]
    lea rax, [jlso_6984be4627402cc33ec5]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L114
    push qword [rbp-80]
    lea rax, [jlso_d2e2aefe5b5909352958]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L114
    push qword [rbp-80]
    lea rax, [jlso_3a898f7376ca82da04c1]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L113
.L114:
    push qword [rbp-8]
    call f_GDDirectories__s_getInstance_0 ; jsig >I
    push rax
    call f_jm_desktopPath_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L115
.L113:
    push qword [rbp-80]
    lea rax, [jlso_c277b2309dd1ba49590d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L117
    push qword [rbp-80]
    lea rax, [jlso_fd18c83355e26e0ff7ff]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L117
    push qword [rbp-80]
    lea rax, [jlso_6e6244792cbb37dbb98e]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L116
.L117:
    push qword [rbp-8]
    call f_GDDirectories__s_getInstance_0 ; jsig >I
    push rax
    call f_jm_documentsPath_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L118
.L116:
    push qword [rbp-80]
    lea rax, [jlso_262328437d79b9e0fd98]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L120
    push qword [rbp-80]
    lea rax, [jlso_589869e12cd25db6252d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L120
    push qword [rbp-80]
    lea rax, [jlso_317bdefe4fa8c090eb94]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L119
.L120:
    push qword [rbp-8]
    call f_FileSystem__s_PathDelimiter_0 ; jsig >I
    push rax
    call f_jr_strOfChar ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L121
.L119:
    push qword [rbp-80]
    lea rax, [jlso_4fd214f0ce0a9d3c36c6]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L123
    push qword [rbp-80]
    lea rax, [jlso_70a6a6965da6cfed5d5a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L123
    push qword [rbp-80]
    lea rax, [jlso_b720417bf915a24858b5]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L122
.L123:
    push qword [rbp-8]
    call f_FileSystem__s_UserHomePath_0 ; jsig >I
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L124
.L122:
    push qword [rbp-80]
    lea rax, [jlso_242f6bdca849e1afa438]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L126
    push qword [rbp-80]
    lea rax, [jlso_cc8986e4cf29d1faa9b7]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L126
    push qword [rbp-80]
    lea rax, [jlso_028b1334f2c6ed78053d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L125
.L126:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_FileSystem__s_DirectoryName_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L127
.L125:
    push qword [rbp-80]
    lea rax, [jlso_04bf88b4c37fc49e818b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L129
    push qword [rbp-80]
    lea rax, [jlso_f25fe3914815141afa6b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L129
    push qword [rbp-80]
    lea rax, [jlso_5b3e9a08e492d6b09ec8]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L128
.L129:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_FileSystem__s_ExtensionName_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L130
.L128:
    push qword [rbp-80]
    lea rax, [jlso_29683c1d0a60c0d57c92]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L131
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_lastPressedKey_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L132
.L131:
    push qword [rbp-80]
    lea rax, [jlso_2eadffaa534d8afda11a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L134
    push qword [rbp-80]
    lea rax, [jlso_681d3f1564b8dac7c18b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L133
.L134:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_selectedTool__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L135
.L133:
    push qword [rbp-80]
    lea rax, [jlso_b38f35bae958272e5410]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L136
    push qword [rbp-8]
    lea rax, [jlso_8f7cbbbe0e8f898a6fa9]
    shr rax, 3
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L137
.L136:
    push qword [rbp-80]
    lea rax, [jlso_cb001c030227fe465418]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L138
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_GDInstructionOperands__s_unquote_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jm_getOrDefault_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_GDInstructionOperands__s_stringValue_1__hO ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L139
.L138:
    push qword [rbp-80]
    lea rax, [jlso_7dd3bf99e78e9da9130f]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L140
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_scope_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-64]
    lea rax, [jlso_a885273c8732bd3ba5db]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L141
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_structurePath_1__hS__xString ; jsig II>I
    add rsp, 16
    jmp .L142
.L141:
    push qword [rbp-64]
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
.L142:
    push rax
    call f_jm_variableText_2__hOS__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L143
.L140:
    push qword [rbp-80]
    lea rax, [jlso_3be2a67bf24e2471c1b3]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L144
    push qword [rbp-64]
    lea rax, [jlso_acd4c065f9f3b51182e3]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L147
    push qword [rbp-64]
    lea rax, [jlso_270628ab0d80ee428b35]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L145
.L147:
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_structurePath_1__hS__xString ; jsig II>I
    add rsp, 16
    jmp .L146
.L145:
    push qword [rbp-64]
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
.L146:
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L148
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L148:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_game ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_implicitStructureStrings__of_org_dallbinary_dgame_dcanvas_dGDGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L149
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_game ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_implicitStructureStrings__of_org_dallbinary_dgame_dcanvas_dGDGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L150
.L149:
    cmp qword [g_jexc], 0
    je .L151
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L151:
.L150:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    call f_jm_variableText_2__hOS__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L152
.L144:
    push qword [rbp-80]
    lea rax, [jlso_02f44aa75dc964c7e56a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L154
    push qword [rbp-80]
    lea rax, [jlso_0fa9ce01c58c675a156c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L153
.L154:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_choose_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L155
.L153:
    push qword [rbp-80]
    lea rax, [jlso_4f44385dae4f347ff631]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L157
    push qword [rbp-80]
    lea rax, [jlso_c9ece6be0bbdf3fec7f6]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L156
.L157:
    push qword [rbp-64]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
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
    push qword [rbp-64]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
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
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-104]
    call f_jm_scope_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-104]
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_2__hOS ; jsig III>I
    add rsp, 24
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-128], rax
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
    push qword [rbp-120]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_JArray
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L161
    push qword [rbp-8]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
.L161:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-64]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-120]
    call f_jcast_JArray ; jsig I>I
    add rsp, 8
    push rax
    call f_String__s_join_2__hSA ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L162
.L156:
    push qword [rbp-80]
    lea rax, [jlso_7287d1830ffcd230bb01]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L164
    push qword [rbp-80]
    lea rax, [jlso_f74c1c7bc62c4c09c6ab]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L163
.L164:
    push qword [rbp-64]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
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
    push qword [rbp-64]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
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
    push qword [rbp+24]
    push qword [rbp-64]
    push 0
    push qword [rbp-104]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-120], rax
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
    push qword [rbp+24]
    push qword [rbp-64]
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-128], rax
    push qword [rbp-128]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-136], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L168
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L168:
    push qword [rbp+24]
    push qword [rbp-64]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-144], rax
    push qword [rbp-144]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L169
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L169:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_7287d1830ffcd230bb01]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L170
    push qword [rbp-8]
    push qword [rbp-112]
    push qword [rbp-128]
    push qword [rbp-144]
    call f_jm_replace_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L171
.L170:
    cmp qword [g_jexc], 0
    je .L172
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L172:
.L171:
    push qword [rbp-112]
    push qword [rbp-128]
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-160], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L173
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L173:
    push qword [rbp-8]
    cmp qword [rbp-160], 0
    jge .L174
    mov rax, [rbp-112]
    jmp .L175
.L174:
    push qword [rbp-112]
    push 0
    push qword [rbp-160]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp-144]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-112]
    mov rax, [rbp-160]
    push rax
    push qword [rbp-128]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
.L175:
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L176
.L163:
    push qword [rbp-80]
    lea rax, [jlso_7b06a924bc38fd40039b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L177
    push qword [rbp-64]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L178
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L178:
    push qword [rbp-64]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L179
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L179:
    push qword [rbp+24]
    push qword [rbp-64]
    push 0
    push qword [rbp-104]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-120], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L180
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L180:
    push qword [rbp-112]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp+24]
    push qword [rbp-64]
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-128], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L181
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L181:
    push 0
    push qword [rbp+24]
    push qword [rbp-64]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L182
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L182:
    push qword [rbp-8]
    push qword [rbp-112]
    push qword [rbp-128]
    mov rax, [rbp-128]
    push rax
    push qword [rbp-88]
    push qword [rbp-112]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    sub rax, [rbp-128]
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L183
.L177:
    push qword [rbp-80]
    lea rax, [jlso_b52e02c447a4d4a174c2]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L185
    push qword [rbp-80]
    lea rax, [jlso_e95e099b5a39ca2d9c26]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L184
.L185:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_voiceRecognition__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_status_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L186
.L184:
    push qword [rbp-80]
    lea rax, [jlso_970d6867eb19f1a542e7]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L188
    push qword [rbp-80]
    lea rax, [jlso_e17111bcaae83910085c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L187
.L188:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_voiceRecognition__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_error_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L189
.L187:
    push qword [rbp-80]
    lea rax, [jlso_4033feabb32bab264008]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L191
    push qword [rbp-80]
    lea rax, [jlso_0c4aab0a29b16e8b2668]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L190
.L191:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_voiceRecognition__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_result_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L192
.L190:
    push qword [rbp-80]
    lea rax, [jlso_2df7b57ebedf8de5b2b8]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L193
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_gamepadType_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L194
.L193:
    push qword [rbp-80]
    lea rax, [jlso_ce609166241cf1e57244]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L195
    push qword [rbp-64]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L196
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L196:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-64]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-64]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_lastGamepadButton_2__hIS__xint_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L197
.L195:
    push qword [rbp-80]
    lea rax, [jlso_b4b49b98cc71e50082b7]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L198
    push qword [rbp-8]
    call f_NumberFormat__s_getNumberInstance_0 ; jsig >I
    push rax
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_format_1__hD ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L199
.L198:
    push qword [rbp-80]
    lea rax, [jlso_58ec576f879d1b6b5555]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L201
    push qword [rbp-80]
    lea rax, [jlso_021987fb855e1d679599]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L200
.L201:
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    push 0
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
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
    push qword [rbp+24]
    push qword [rbp-104]
    push 60
    call f_jldiv ; jsig II>I
    add rsp, 16
    push rax
    push 60
    call f_jlrem ; jsig II>I
    add rsp, 16
    push rax
    push 2
    call f_jm_digits_2__hLI__xlong_int__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_42d582097bc31476ea73]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-104]
    push 60
    call f_jlrem ; jsig II>I
    add rsp, 16
    push rax
    push 2
    call f_jm_digits_2__hLI__xlong_int__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L203
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L203:
    push qword [rbp-8]
    cmp qword [rbp-104], 3600
    jge .L204
    mov rax, [rbp-112]
    jmp .L205
.L204:
    push qword [rbp+24]
    push qword [rbp-104]
    push 3600
    call f_jldiv ; jsig II>I
    add rsp, 16
    push rax
    push 2
    call f_jm_digits_2__hLI__xlong_int__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_42d582097bc31476ea73]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-112]
    call f_jr_concat ; jsig II>I
    add rsp, 16
.L205:
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L206
.L200:
    push qword [rbp-80]
    lea rax, [jlso_5cdc5c8a560ff71fc00f]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L207
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    mov rax, 1000
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2l ; jsig I>I
    add rsp, 8
    push rax
    push 86400000
    call f_Math__s_floorMod_2__hLL ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L208
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L208:
    push qword [rbp+24]
    push qword [rbp-96]
    push 3600000
    call f_jldiv ; jsig II>I
    add rsp, 16
    push rax
    push 2
    call f_jm_digits_2__hLI__xlong_int__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_42d582097bc31476ea73]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-96]
    push 60000
    call f_jldiv ; jsig II>I
    add rsp, 16
    push rax
    push 60
    call f_jlrem ; jsig II>I
    add rsp, 16
    push rax
    push 2
    call f_jm_digits_2__hLI__xlong_int__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_42d582097bc31476ea73]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-96]
    push 1000
    call f_jldiv ; jsig II>I
    add rsp, 16
    push rax
    push 60
    call f_jlrem ; jsig II>I
    add rsp, 16
    push rax
    push 2
    call f_jm_digits_2__hLI__xlong_int__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_270628ab0d80ee428b35]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-96]
    push 1000
    call f_jlrem ; jsig II>I
    add rsp, 16
    push rax
    push 3
    call f_jm_digits_2__hLI__xlong_int__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L209
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L209:
    push qword [rbp-8]
    cmp qword [rbp-96], 3600000
    jge .L210
    push qword [rbp-104]
    push 3
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    jmp .L211
.L210:
    mov rax, [rbp-104]
.L211:
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L212
.L207:
    push qword [rbp-80]
    lea rax, [jlso_4799f59e64228033afbb]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L213
    push qword [rbp-8]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L214
.L213:
    push qword [rbp-80]
    lea rax, [jlso_903a4725878e2c9df44a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L216
    push qword [rbp-80]
    lea rax, [jlso_9c99e977917df0a643c0]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L215
.L216:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_swipe__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_layer__of_org_dallbinary_dgame_dcanvas_dGDInstructionState_iSwipe ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L217
.L215:
    push qword [rbp-80]
    lea rax, [jlso_b2c9388e88d1a9bd2d3c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L219
    push qword [rbp-80]
    lea rax, [jlso_a465eb72db7c1bb652c9]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L218
.L219:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDInstructionOperands__s_stringValue_1__hO ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L220
.L218:
    push qword [rbp-80]
    lea rax, [jlso_d15ce9973fc4dc6f7f8a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L222
    push qword [rbp-80]
    lea rax, [jlso_3b97431d55a952e52547]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L221
.L222:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_cardColor_1__hD__xdouble ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L223
.L221:
    push qword [rbp-80]
    lea rax, [jlso_7c3fe8bbf183fb674741]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L225
    push qword [rbp-80]
    lea rax, [jlso_602c1007b18df10245a1]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L224
.L225:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_hslToRgb_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L226
.L224:
    push qword [rbp-80]
    lea rax, [jlso_346c60845aac85947ec9]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L228
    push qword [rbp-80]
    lea rax, [jlso_c49700886c0374809483]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L227
.L228:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_rgbMean_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L229
.L227:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_65cd699948176eab5960]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L231
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selection ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L231
    mov eax, 1
    jmp .L232
.L231:
    xor eax, eax
.L232:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L230
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selection ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp-56]
    push qword [rbp-104]
    call f_jgetf_name__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_65cd699948176eab5960]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L234
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-104]
    push qword [rbp-64]
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_variableText_2__hOS__xGDObject_String__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L235
.L234:
    cmp qword [g_jexc], 0
    je .L236
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L236:
.L235:
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L237
.L230:
    cmp qword [g_jexc], 0
    je .L238
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L238:
.L237:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_da1ac2bdffa10e1c0c7e]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L239
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    push qword [rbp+24]
    push qword [rbp-56]
    push 0
    push qword [rbp-56]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_da1ac2bdffa10e1c0c7e]
    shr rax, 3
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L240
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L240:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L241
    push qword [rbp-8]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L242
.L241:
    cmp qword [g_jexc], 0
    je .L243
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L243:
.L242:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sourceLayer_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp-104]
    push qword [rbp-104]
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getAnimationFromIndex_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L245
.L239:
    cmp qword [g_jexc], 0
    je .L246
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L246:
.L245:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_b6438cd3d1cc7cb101e5]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L247
    push qword [rbp+24]
    push qword [rbp-56]
    push 0
    push qword [rbp-56]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_b6438cd3d1cc7cb101e5]
    shr rax, 3
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L248
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L248:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L249
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    jmp .L250
.L249:
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_name__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
.L250:
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L251
.L247:
    cmp qword [g_jexc], 0
    je .L252
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L252:
.L251:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_55927259026c8119245f]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L253
    push qword [rbp+24]
    push qword [rbp-56]
    push 0
    push qword [rbp-56]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_55927259026c8119245f]
    shr rax, 3
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L254
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L254:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L255
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    jmp .L256
.L255:
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_Text_0 ; jsig I>I
    add rsp, 8
.L256:
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L257
.L253:
    cmp qword [g_jexc], 0
    je .L258
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L258:
.L257:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_9628a4e4c33aa5f79e5b]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L259
    push qword [rbp+24]
    push qword [rbp-56]
    push 0
    push qword [rbp-56]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_9628a4e4c33aa5f79e5b]
    shr rax, 3
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
    add rsp, 24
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L261
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    jmp .L262
.L261:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sourceLayer_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_Text_0 ; jsig I>I
    add rsp, 8
.L262:
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L263
.L259:
    cmp qword [g_jexc], 0
    je .L264
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L264:
.L263:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_65cd699948176eab5960]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L265
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-56]
    push 0
    push qword [rbp-56]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp-64]
    call f_jm_objectText_2__hSS__xString_String__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L266
.L265:
    cmp qword [g_jexc], 0
    je .L267
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L267:
.L266:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_fe042e2f3d20d8b69893]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L271
    push qword [rbp-56]
    lea rax, [jlso_f31c34f4e624cf0b3e81]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L269
.L271:
    mov eax, 1
    jmp .L270
.L269:
    xor eax, eax
.L270:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L268
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    push qword [rbp+24]
    push qword [rbp-56]
    push 0
    push qword [rbp-56]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L272
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L272:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L273
    push qword [rbp-8]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L274
.L273:
    cmp qword [g_jexc], 0
    je .L275
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L275:
.L274:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sourceLayer_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L276
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L276:
    push qword [rbp-8]
    push qword [rbp-104]
    push qword [rbp-104]
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getAnimationFromIndex_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L277
.L268:
    cmp qword [g_jexc], 0
    je .L278
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L278:
.L277:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_da1ac2bdffa10e1c0c7e]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L279
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    push qword [rbp+24]
    push qword [rbp-56]
    push 0
    push qword [rbp-56]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_da1ac2bdffa10e1c0c7e]
    shr rax, 3
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L280
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L280:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L281
    push qword [rbp-8]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L282
.L281:
    cmp qword [g_jexc], 0
    je .L283
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L283:
.L282:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sourceLayer_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L284
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L284:
    push qword [rbp-8]
    push qword [rbp-104]
    push qword [rbp-104]
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getAnimationFromIndex_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L285
.L279:
    cmp qword [g_jexc], 0
    je .L286
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L286:
.L285:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_b6438cd3d1cc7cb101e5]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L287
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_clickedObject__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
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
    jz .L288
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_clickedObject__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L289
.L288:
    cmp qword [g_jexc], 0
    je .L290
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L290:
.L289:
    push qword [rbp+24]
    push qword [rbp-56]
    push 0
    push qword [rbp-56]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    sub rax, 11
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L291
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L291:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L292
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    jmp .L293
.L292:
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_name__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
.L293:
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L294
.L287:
    cmp qword [g_jexc], 0
    je .L295
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L295:
.L294:
    push qword [rbp-8]
    push qword [rbp-56]
    lea rax, [jlso_1ca6ae3082786650fc60]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L296
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    push qword [rbp-56]
    push 0
    push qword [rbp-56]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    sub rax, 6
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L297
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L297:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GDGameLayer
    call f_jisa ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L298
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_gdLayerName__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L299
.L298:
    cmp qword [g_jexc], 0
    je .L300
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L300:
.L299:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selection ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L302
    push qword [rbp-104]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selection ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_name__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L302
    mov eax, 1
    jmp .L303
.L302:
    xor eax, eax
.L303:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L301
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selection ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_gdLayerName__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L304
.L301:
    cmp qword [g_jexc], 0
    je .L305
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L305:
.L304:
    push qword [rbp+24]
    push qword [rbp-104]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L306
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L306:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L307
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    jmp .L308
.L307:
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_gdLayerName__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
.L308:
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L309
.L296:
    cmp qword [g_jexc], 0
    je .L310
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L310:
.L309:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-24]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDInstructionOperands__s_stringValue_1__hO ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
.L229:
.L226:
.L223:
.L220:
.L217:
.L214:
.L212:
.L206:
.L199:
.L197:
.L194:
.L192:
.L189:
.L186:
.L183:
.L176:
.L162:
.L155:
.L152:
.L143:
.L139:
.L137:
.L135:
.L132:
.L130:
.L127:
.L124:
.L121:
.L118:
.L115:
.L112:
    jmp .L109
    jmp .L108
.L109:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L311
.L18:
    cmp qword [g_jexc], 0
    je .L312
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L312:
.L311:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_eventNumbers__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L313
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_eventNumbers__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_stringValue_1__hO ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L314
.L313:
    cmp qword [g_jexc], 0
    je .L315
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L315:
.L314:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L316
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_stringValue_1__hO ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L317
.L316:
    cmp qword [g_jexc], 0
    je .L318
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L318:
.L317:
    push qword [rbp-24]
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L319
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L319:
    push qword [rbp-24]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L320
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L320:
    push qword [rbp-8]
    cmp qword [rbp-56], 0
    jle .L322
    push qword [rbp-24]
    lea rax, [jlso_e3b00e1e8da6db677c4c]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L322
    push qword [rbp-24]
    lea rax, [jlso_d6f1b7a2401d405f52d0]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L322
    push qword [rbp-24]
    lea rax, [jlso_ddb12b2adc4b35cbd93b]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L322
    mov eax, 1
    jmp .L323
.L322:
    xor eax, eax
.L323:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L321
    push qword [rbp+24]
    push qword [rbp-24]
    push 0
    push qword [rbp-56]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L324
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L324:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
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
    jz .L325
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sourceLayer_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L326
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L326:
    push qword [rbp-24]
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L327
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L327:
    push qword [rbp-80]
    push 91
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L328
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L328:
    push qword [rbp-8]
    cmp qword [rbp-88], 0
    jle .L330
    push qword [rbp-80]
    lea rax, [jlso_d368224758b103b0bb2e]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L330
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    push qword [rbp-80]
    push 0
    push qword [rbp-88]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_has_2__hOS__xGDObject_String ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L330
    mov eax, 1
    jmp .L331
.L330:
    xor eax, eax
.L331:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L329
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_variableText_2__hOS__xGDObject_String__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L332
.L329:
    cmp qword [g_jexc], 0
    je .L333
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L333:
.L332:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_has_2__hOS__xGDObject_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L334
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_variableText_2__hOS__xGDObject_String__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L335
.L334:
    cmp qword [g_jexc], 0
    je .L336
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L336:
.L335:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L337
.L325:
    cmp qword [g_jexc], 0
    je .L338
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L338:
.L337:
    jmp .L339
.L321:
    cmp qword [g_jexc], 0
    je .L340
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L340:
.L339:
    push qword [rbp-48]
    push 91
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L341
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L341:
    push qword [rbp-8]
    cmp qword [rbp-64], 0
    jle .L343
    push qword [rbp-48]
    lea rax, [jlso_d368224758b103b0bb2e]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L343
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-48]
    call f_jm_owner_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-48]
    push 0
    push qword [rbp-64]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_has_2__hOS ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L343
    mov eax, 1
    jmp .L344
.L343:
    xor eax, eax
.L344:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L342
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp+24]
    push qword [rbp-48]
    call f_jm_owner_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-48]
    call f_jm_variableText_2__hOS__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L345
.L342:
    cmp qword [g_jexc], 0
    je .L346
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L346:
.L345:
    push qword [rbp-48]
    lea rax, [jlso_14bee653eb83b10db7a6]
    shr rax, 3
    push rax
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_indexOf_2__hSI ; jsig III>I
    add rsp, 24
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L347
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L347:
    cmp qword [rbp-64], 0
    jle .L348
    mov rax, [rbp-72]
    cmp rax, [rbp-64]
    jle .L348
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
    push qword [rbp+24]
    push qword [rbp-48]
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-72]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L349
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L349:
    push qword [rbp-48]
    push 0
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp-88]
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-48]
    push qword [rbp-72]
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L350
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L350:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_structureStrings__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L351
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_structureStrings__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L352
.L351:
    cmp qword [g_jexc], 0
    je .L353
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L353:
.L352:
    push qword [rbp+24]
    push qword [rbp-96]
    call f_jm_structurePath_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L354
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L354:
    push qword [rbp+24]
    push qword [rbp-24]
    call f_jm_scope_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L355
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L355:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-112]
    push qword [rbp-104]
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L356
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-112]
    push qword [rbp-104]
    call f_jm_variableText_2__hOS__xAny_String__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L357
.L356:
    cmp qword [g_jexc], 0
    je .L358
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L358:
.L357:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L348:
    push qword [rbp+24]
    push qword [rbp-24]
    call f_jm_scope_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L359
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L359:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    push qword [rbp-48]
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L360
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-80]
    push qword [rbp-48]
    call f_jm_variableText_2__hOS__xAny_String__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L361
.L360:
    cmp qword [g_jexc], 0
    je .L362
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L362:
.L361:
    push qword [rbp-24]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L363
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L363:
    push qword [rbp-8]
    cmp qword [rbp-88], 0
    jle .L365
    push qword [rbp-24]
    push 0
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_Character__s_isJavaIdentifierStart_1__hC ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L365
    mov eax, 1
    jmp .L366
.L365:
    xor eax, eax
.L366:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L364
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-24]
    push 0
    push qword [rbp-88]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp-24]
    mov rax, [rbp-88]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_objectText_2__hSS__xString_String__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L367
.L364:
    cmp qword [g_jexc], 0
    je .L368
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L368:
.L367:
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDInstructionOperands__m_numericVariable_2__pOS__xAny_String: ; jsig III>I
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
    push qword [rbp-8]
    mov rax, [rbp-16]
    push rax
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_scene ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L2
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_sliderNumbers__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_sliderNumbers__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    push rax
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L7
.L6:
    cmp qword [g_jexc], 0
    je .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
.L7:
    push qword [rbp+32]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    mov [rbp-32], rax
    push qword [rbp-32]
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
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Number
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jcast_Number ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_doubleValue_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp-32]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Boolean
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    push qword [rbp-8]
    call f_Boolean__sget_TRUE ; jsig >I
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hO__xAny ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    mov rax, 1
    jmp .L13
.L12:
    xor eax, eax
.L13:
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
    push qword [rbp-32]
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp-8]
    push qword [rbp-40]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L15
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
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
    push qword [rbp-8]
    push qword [rbp-40]
    call f_Double__s_parseDouble_1__hS ; jsig I>I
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
; jstr 24008b64fab36e904c51 14 58 58 116 104 105 115 46 103 100 85 116 105 108 46
; jstr 5eb445f26c7a13a09ad9 2 58 58
; jstr ab33084468f6a295f0cf 14 46 80 108 97 121 105 110 103 67 97 114 100 58 58
; jstr d2422d5bd0787fd27c6b 11 80 108 97 121 105 110 103 67 97 114 100
; jstr 4632027e111299a5bf86 13 58 58 65 105 109 105 110 103 65 110 103 108 101
; jstr b1109bc6e27038fefe94 27 46 80 97 116 104 80 97 105 110 116 101 114 58 58 73 110 116 101 114 115 101 99 116 105 111 110 88
; jstr 9db1d4f8bc354b59a58a 27 46 80 97 116 104 80 97 105 110 116 101 114 58 58 73 110 116 101 114 115 101 99 116 105 111 110 89
; jstr a240e5a272e98b753af2 13 73 110 116 101 114 115 101 99 116 105 111 110 88
; jstr d1953b9052a90098e962 37 95 95 98 101 104 97 118 105 111 114 46 80 97 116 104 80 97 105 110 116 101 114 46 77 97 114 99 104 105 110 103 83 113 117 97 114 101
; jstr 33698c5c8ef425a9d2b1 28 85 110 107 110 111 119 110 32 98 101 104 97 118 105 111 114 32 101 120 112 114 101 115 115 105 111 110 32
f_GDInstructionOperands__m_behaviorValue_3__pOSS__xGDGameLayer_String_String: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp-32]
    lea rax, [jlso_24008b64fab36e904c51]
    shr rax, 3
    push rax
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_replace_2__hSS ; jsig III>I
    add rsp, 24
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
    push qword [rbp-8]
    push qword [rbp-48]
    lea rax, [jlso_ab33084468f6a295f0cf]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push qword [rbp+40]
    push qword [rbp-16]
    lea rax, [jlso_d2422d5bd0787fd27c6b]
    shr rax, 3
    push rax
    call f_jm_cardId_2__hOS__xGDGameLayer_String ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp-48]
    push qword [rbp-48]
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_lastIndexOf_1__hS ; jsig II>I
    add rsp, 16
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_cardNumber_2__hDS__xdouble_String ; jsig II>I
    add rsp, 16
    push rax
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
    push qword [rbp-8]
    push qword [rbp-48]
    lea rax, [jlso_4632027e111299a5bf86]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    push qword [rbp-48]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-48]
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_turret_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_angle_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L6
.L5:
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
    push qword [rbp-48]
    lea rax, [jlso_b1109bc6e27038fefe94]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L11
    push qword [rbp-48]
    lea rax, [jlso_9db1d4f8bc354b59a58a]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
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
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_fieldPaths__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_containsKey_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    push qword [rbp+40]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_fieldPaths__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp-48]
    lea rax, [jlso_a240e5a272e98b753af2]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L14
    push qword [rbp-72]
    call f_jgetf_hitX__of_org_dallbinary_dgame_dcanvas_dGDFieldPath ; jsig I>I
    add rsp, 8
    jmp .L15
.L14:
    push qword [rbp-72]
    call f_jgetf_hitY__of_org_dallbinary_dgame_dcanvas_dGDFieldPath ; jsig I>I
    add rsp, 8
.L15:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L16
.L12:
    cmp qword [g_jexc], 0
    je .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
.L16:
    lea rax, [jlso_d1953b9052a90098e962]
    shr rax, 3
    push rax
    push qword [rbp-48]
    push qword [rbp-48]
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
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
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jm_has_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L19
    push qword [rbp-8]
    push qword [rbp+40]
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jm_numericVariable_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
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
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L22
.L8:
    cmp qword [g_jexc], 0
    je .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L23:
.L22:
    lea rax, [jlso_33698c5c8ef425a9d2b1]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jr_concat ; jsig II>I
    add rsp, 16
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
    jz .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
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
; jstr df45de37ed2f298d29a9 15 66 111 117 110 100 105 110 103 66 111 120 76 101 102 116
; jstr 4d2dea0fefc1565f3ae3 14 66 111 117 110 100 105 110 103 66 111 120 84 111 112
; jstr 080aa3efaf23e8bad30e 16 66 111 117 110 100 105 110 103 66 111 120 82 105 103 104 116
; jstr 5f3bf32227703a04856f 17 66 111 117 110 100 105 110 103 66 111 120 66 111 116 116 111 109
f_GDInstructionOperands__m_groupCenter_2__pSZ: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    call f_ArrayList__new_0 ; jsig >I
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
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_collect_2__hSO__xString_ArrayList ; jsig III>I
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
    call f_Double__sget_POSITIVE_INFINITY ; jsig >I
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
    call f_Double__sget_NEGATIVE_INFINITY ; jsig >I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    mov rax, [rbp-32]
    mov [rbp-64], rax
    push qword [rbp-64]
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
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
.L7:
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
    jnz .L9
    jmp .L8
.L9:
    push qword [rbp-72]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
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
    push qword [rbp-88]
    call f_jm_isDestroyed_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    jmp .L7
    jmp .L12
.L11:
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
.L12:
    lea rax, [rbp-40]
    push rax
    push qword [rbp-40]
    push qword [rbp-88]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    cmp qword [rbp-24], 0
    jz .L14
    lea rax, [jlso_df45de37ed2f298d29a9]
    shr rax, 3
    jmp .L15
.L14:
    lea rax, [jlso_4d2dea0fefc1565f3ae3]
    shr rax, 3
.L15:
    push rax
    call f_GDInstructionOperands__s_property_2__hOS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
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
    lea rax, [rbp-48]
    push rax
    push qword [rbp-48]
    push qword [rbp-88]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    cmp qword [rbp-24], 0
    jz .L17
    lea rax, [jlso_080aa3efaf23e8bad30e]
    shr rax, 3
    jmp .L18
.L17:
    lea rax, [jlso_5f3bf32227703a04856f]
    shr rax, 3
.L18:
    push rax
    call f_GDInstructionOperands__s_property_2__hOS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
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
    jmp .L7
.L8:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
    push qword [rbp-8]
    mov rax, [rbp-40]
    mov rcx, [rbp-48]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L21
    mov rax, [rbp-40]
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    jmp .L22
.L21:
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
.L22:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 13edf26cbccaba686359 1 44
f_GDInstructionOperands__m_betweenPositions_2__pSZ: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-16]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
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
    push qword [rbp-16]
    push 0
    push qword [rbp-32]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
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
    push 0
    push qword [rbp-40]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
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
    push qword [rbp-16]
    push 0
    push qword [rbp-48]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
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
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-40]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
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
    push qword [rbp+32]
    push qword [rbp-16]
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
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
    push qword [rbp+32]
    push qword [rbp-16]
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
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
    cmp qword [rbp-24], 0
    jz .L8
    push qword [rbp-8]
    mov rax, [rbp-72]
    mov rcx, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-80]
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp-8]
    mov rax, [rbp-80]
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-72]
    mov rcx, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_atan2_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_toDegrees_1 ; jsig I>I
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
; jstr d141ef4530ba07d3df5c 33 103 97 109 101 84 105 99 107 84 105 109 101 68 101 108 97 121 72 101 108 112 101 114 46 115 116 97 114 116 84 105 109 101
; jstr 482090dfc0d383ad68d4 38 116 104 105 115 46 103 97 109 101 84 105 99 107 84 105 109 101 68 101 108 97 121 72 101 108 112 101 114 46 115 116 97 114 116 84 105 109 101
; jstr 7bb77d4024119d563bd4 2 43 45
; jstr 97c8fa7b595d3970fd2b 2 42 47
; jstr 910f29381ac9dd248a19 1 45
; jstr bd89b0f8193f8c54fe2f 1 41
; jstr 523479ac3e73c15ff771 8 46 83 119 105 112 101 58 58
; jstr c3b19cfd1de730b77dbc 14 83 119 105 112 101 71 101 115 116 117 114 101 58 58
; jstr 13e7dcaf8ebb566c4f9b 22 71 97 109 101 112 97 100 115 58 58 71 97 109 101 112 97 100 67 111 117 110 116
; jstr 238a1a2268893fc862a8 34 71 97 109 101 112 97 100 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 71 97 109 101 112 97 100 67 111 117 110 116
; jstr 5abe8378cfbf5691d605 36 83 112 114 105 116 101 77 117 108 116 105 116 111 117 99 104 74 111 121 115 116 105 99 107 58 58 83 116 105 99 107 65 110 103 108 101
; jstr 4ad64e457736373dfd15 48 83 112 114 105 116 101 77 117 108 116 105 116 111 117 99 104 74 111 121 115 116 105 99 107 58 58 116 104 105 115 46 103 100 85 116 105 108 46 83 116 105 99 107 65 110 103 108 101
; jstr a35a60c701de91c54cb6 36 83 112 114 105 116 101 77 117 108 116 105 116 111 117 99 104 74 111 121 115 116 105 99 107 58 58 83 116 105 99 107 70 111 114 99 101
; jstr 54a96e78619373a93dc8 48 83 112 114 105 116 101 77 117 108 116 105 116 111 117 99 104 74 111 121 115 116 105 99 107 58 58 116 104 105 115 46 103 100 85 116 105 108 46 83 116 105 99 107 70 111 114 99 101
; jstr 13edf26cbccaba686359 1 44
; jstr 9069b3c9eeb7b9865dce 10 83 116 105 99 107 65 110 103 108 101
; jstr 622bf024fbee41422dee 20 71 97 109 101 112 97 100 115 58 58 83 116 105 99 107 65 110 103 108 101
; jstr 30ba12bf5d631955c9f5 32 71 97 109 101 112 97 100 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 83 116 105 99 107 65 110 103 108 101
; jstr a69453fde493b42b9aef 20 71 97 109 101 112 97 100 115 58 58 83 116 105 99 107 70 111 114 99 101
; jstr 65bf17d491774c71a628 32 71 97 109 101 112 97 100 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 83 116 105 99 107 70 111 114 99 101
; jstr ef84fdadb6ffa12f8a80 22 71 97 109 101 112 97 100 115 58 58 76 97 115 116 66 117 116 116 111 110 73 68
; jstr 35905db2de84c37dc9ff 34 71 97 109 101 112 97 100 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 76 97 115 116 66 117 116 116 111 110 73 68
; jstr 77389dcd4059ccb24368 19 71 97 109 101 112 97 100 115 58 58 65 120 105 115 86 97 108 117 101
; jstr 316d63468e346cc60221 31 71 97 109 101 112 97 100 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 65 120 105 115 86 97 108 117 101
; jstr 8e7e1b8d6bd9b304b4f7 27 83 101 116 116 105 110 103 115 68 105 97 108 111 103 58 58 78 117 109 98 101 114 86 97 108 117 101
; jstr f7eac8569933c0b63f55 39 83 101 116 116 105 110 103 115 68 105 97 108 111 103 58 58 116 104 105 115 46 103 100 85 116 105 108 46 78 117 109 98 101 114 86 97 108 117 101
; jstr 3fb091c9dd8acb3ae25a 7 83 116 114 70 105 110 100
; jstr 66006ee16084af851c3e 9 83 116 114 76 101 110 103 116 104
; jstr 12b0820adc02beb7eeec 24 68 105 115 116 97 110 99 101 66 101 116 119 101 101 110 80 111 115 105 116 105 111 110 115
; jstr d13a8430094903c8a794 31 68 101 118 105 99 101 83 101 110 115 111 114 115 58 58 79 114 105 101 110 116 97 116 105 111 110 65 108 112 104 97
; jstr 28c0e80d1cf6f6d9ce31 43 68 101 118 105 99 101 83 101 110 115 111 114 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 79 114 105 101 110 116 97 116 105 111 110 65 108 112 104 97
; jstr 99e7d08ce4eb35f96a72 30 68 101 118 105 99 101 83 101 110 115 111 114 115 58 58 79 114 105 101 110 116 97 116 105 111 110 66 101 116 97
; jstr 555ddc10be33b99b5bed 42 68 101 118 105 99 101 83 101 110 115 111 114 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 79 114 105 101 110 116 97 116 105 111 110 66 101 116 97
; jstr 2e89c7caa2643c04d3ca 31 68 101 118 105 99 101 83 101 110 115 111 114 115 58 58 79 114 105 101 110 116 97 116 105 111 110 71 97 109 109 97
; jstr 1bf99939a95d1037f594 43 68 101 118 105 99 101 83 101 110 115 111 114 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 79 114 105 101 110 116 97 116 105 111 110 71 97 109 109 97
; jstr 2e45d409cba205194e75 28 83 97 118 101 83 116 97 116 101 58 58 84 105 109 101 83 105 110 99 101 76 97 115 116 83 97 118 101
; jstr f3f3a726c46998d933eb 40 83 97 118 101 83 116 97 116 101 58 58 116 104 105 115 46 103 100 85 116 105 108 46 84 105 109 101 83 105 110 99 101 76 97 115 116 83 97 118 101
; jstr 496fc74353410a96f906 28 83 97 118 101 83 116 97 116 101 58 58 84 105 109 101 83 105 110 99 101 76 97 115 116 76 111 97 100
; jstr 6a0a6add0e4368ce5348 40 83 97 118 101 83 116 97 116 101 58 58 116 104 105 115 46 103 100 85 116 105 108 46 84 105 109 101 83 105 110 99 101 76 97 115 116 76 111 97 100
; jstr 36fe53d2993ea4bd57ce 5 84 111 82 97 100
; jstr 6ae1fab11a7f507c1641 5 84 111 68 101 103
; jstr 192c1ff4570f74b0b432 3 99 111 115
; jstr f855c827d33d71328931 4 115 105 103 110
; jstr 42acefd723d6502eaca8 3 115 105 110
; jstr 3087a3b1860bc08e9814 5 97 116 97 110 50
; jstr 6f85bcfd914906f881b2 21 65 110 103 108 101 66 101 116 119 101 101 110 80 111 115 105 116 105 111 110 115
; jstr a02da6f0a8bce7aa1f2c 37 70 105 110 100 67 101 110 116 101 114 79 102 79 98 106 101 99 116 115 58 58 67 101 110 116 101 114 79 102 79 98 106 101 99 116 115 88
; jstr f71b36e555dacdf4caf7 49 70 105 110 100 67 101 110 116 101 114 79 102 79 98 106 101 99 116 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 67 101 110 116 101 114 79 102 79 98 106 101 99 116 115 88
; jstr 8743417253f3e324ee79 37 70 105 110 100 67 101 110 116 101 114 79 102 79 98 106 101 99 116 115 58 58 67 101 110 116 101 114 79 102 79 98 106 101 99 116 115 89
; jstr 3da33f330087ad5daa70 49 70 105 110 100 67 101 110 116 101 114 79 102 79 98 106 101 99 116 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 67 101 110 116 101 114 79 102 79 98 106 101 99 116 115 89
; jstr 1e160201945908b45576 1 88
; jstr d41d8cd98f00b204e980 0
; jstr 9af4912741b475b236f8 24 68 117 110 103 101 111 110 71 101 110 101 114 97 116 111 114 58 58 82 111 111 109 73 68
; jstr f28bb460080546c757f4 36 68 117 110 103 101 111 110 71 101 110 101 114 97 116 111 114 58 58 116 104 105 115 46 103 100 85 116 105 108 46 82 111 111 109 73 68
; jstr 4fba0461ab057b424b41 31 68 117 110 103 101 111 110 71 101 110 101 114 97 116 111 114 58 58 78 101 105 103 104 98 111 114 67 111 117 110 116
; jstr f17e54c483eb0564c8a3 43 68 117 110 103 101 111 110 71 101 110 101 114 97 116 111 114 58 58 116 104 105 115 46 103 100 85 116 105 108 46 78 101 105 103 104 98 111 114 67 111 117 110 116
; jstr 7fc09b4ca9c097f800ca 6 82 111 111 109 73 68
; jstr c0414877b92afd3f19dd 25 95 95 68 117 110 103 101 111 110 71 101 110 101 114 97 116 111 114 46 82 111 111 109 73 68
; jstr c3f18107abcec2f6d7a9 28 95 95 68 117 110 103 101 111 110 71 101 110 101 114 97 116 111 114 46 78 101 105 103 104 98 111 114 115
; jstr e2c9fa5f6131df210fd1 35 77 105 110 101 115 119 101 101 112 101 114 70 117 110 99 116 105 111 110 115 58 58 78 101 105 103 104 98 111 114 67 111 117 110 116
; jstr 0beed5ca7a7250f00ee4 47 77 105 110 101 115 119 101 101 112 101 114 70 117 110 99 116 105 111 110 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 78 101 105 103 104 98 111 114 67 111 117 110 116
; jstr 2cc60d64ae2ab0f3abb4 5 67 111 117 110 116
; jstr 98ec5c16ac4023a62abc 8 86 97 114 105 97 98 108 101
; jstr 751080a6cb7e62f0040b 14 86 97 114 105 97 98 108 101 78 117 109 98 101 114
; jstr acd4c065f9f3b51182e3 2 93 91
; jstr 14bee653eb83b10db7a6 2 93 46
; jstr 6ca7a2236661fa8b3de4 16 46 86 97 114 105 97 98 108 101 83 116 114 105 110 103 40
; jstr 7c90680ddee983d04996 2 91 34
; jstr e9ef167b1829c0846916 14 71 108 111 98 97 108 86 97 114 105 97 98 108 101
; jstr efee9b0a1e491e241336 19 71 101 116 65 114 103 117 109 101 110 116 65 115 78 117 109 98 101 114
; jstr 4afe23eea61158605a86 16 83 99 101 110 101 87 105 110 100 111 119 87 105 100 116 104
; jstr 31e0a316e61a55c20b4b 11 67 97 109 101 114 97 87 105 100 116 104
; jstr 733b4956e031273e9e33 12 83 99 114 101 101 110 72 101 105 103 104 116
; jstr c6889b61ce683ddf2aa3 17 83 99 101 110 101 87 105 110 100 111 119 72 101 105 103 104 116
; jstr 2096625e824e90434eb1 12 67 97 109 101 114 97 72 101 105 103 104 116
; jstr 34ab6286bad34205122d 6 77 111 117 115 101 88
; jstr 2a614b32f849cbe477c5 7 67 117 114 115 111 114 88
; jstr 75e31e1ea4aedc8eead9 6 77 111 117 115 101 89
; jstr 05311d2850d1849a0aff 7 67 117 114 115 111 114 89
; jstr 789f364fc0af60f10035 3 109 105 110
; jstr 3b910f043fdddcaff783 3 109 97 120
; jstr 89472dfe39b567e06e25 4 108 101 114 112
; jstr 9205ba336f9c6848652b 5 99 108 97 109 112
; jstr a113c2c64b4e86a1ff88 28 80 105 110 99 104 71 101 115 116 117 114 101 58 58 67 117 114 114 101 110 116 67 101 110 116 101 114 88
; jstr 0495c3c5cb6cfdab43d2 40 80 105 110 99 104 71 101 115 116 117 114 101 58 58 116 104 105 115 46 103 100 85 116 105 108 46 67 117 114 114 101 110 116 67 101 110 116 101 114 88
; jstr fcba79029676fa6c5076 28 80 105 110 99 104 71 101 115 116 117 114 101 58 58 67 117 114 114 101 110 116 67 101 110 116 101 114 89
; jstr de11bd906a8a2fa68010 40 80 105 110 99 104 71 101 115 116 117 114 101 58 58 116 104 105 115 46 103 100 85 116 105 108 46 67 117 114 114 101 110 116 67 101 110 116 101 114 89
; jstr cc72c012cc9e8244f0fb 24 83 116 97 114 116 101 100 84 111 117 99 104 79 114 77 111 117 115 101 67 111 117 110 116
; jstr 51d4bc754250ec4b09cd 17 83 116 97 114 116 101 100 84 111 117 99 104 67 111 117 110 116
; jstr 28850fc10f29f579b9fd 21 83 116 97 114 116 101 100 84 111 117 99 104 79 114 77 111 117 115 101 73 100
; jstr 54c1356b873145b4186e 14 83 116 97 114 116 101 100 84 111 117 99 104 73 100
; jstr 69244bab47422a99a9ae 6 84 111 117 99 104 88
; jstr 265e4246b3d9921e1cf9 6 84 111 117 99 104 89
; jstr 0ec8b6e49d54125ed316 8 84 111 78 117 109 98 101 114
; jstr 3ee319c761d6bf5ca42e 4 115 113 114 116
; jstr 34d5cde7cc1f876e43c5 3 109 111 100
; jstr c1fcdee7b59de4ef1aac 3 112 111 119
; jstr 1f4126d954d4dbc7e20a 5 102 108 111 111 114
; jstr af7d9beedfb0090a479e 36 82 101 97 100 80 105 120 101 108 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 82 101 97 100 80 105 120 101 108 82 101 100
; jstr 146278f497963ad43c6b 38 82 101 97 100 80 105 120 101 108 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 82 101 97 100 80 105 120 101 108 71 114 101 101 110
; jstr cab4107ea32c6f2e0657 37 82 101 97 100 80 105 120 101 108 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 82 101 97 100 80 105 120 101 108 66 108 117 101
; jstr 3b7f1b59407b275754e4 38 82 101 97 100 80 105 120 101 108 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 82 101 97 100 80 105 120 101 108 65 108 112 104 97
; jstr 446b825e3a6a7a31c19d 24 82 101 97 100 80 105 120 101 108 115 58 58 82 101 97 100 80 105 120 101 108 82 101 100
; jstr ece8a8bed1496a0a4563 26 82 101 97 100 80 105 120 101 108 115 58 58 82 101 97 100 80 105 120 101 108 71 114 101 101 110
; jstr 79ed8b5db29b81599e3f 25 82 101 97 100 80 105 120 101 108 115 58 58 82 101 97 100 80 105 120 101 108 66 108 117 101
; jstr 4472438e14fb179828c6 26 82 101 97 100 80 105 120 101 108 115 58 58 82 101 97 100 80 105 120 101 108 65 108 112 104 97
; jstr 11bbec9f23f28318ce12 7 114 111 117 110 100 84 111
; jstr c32332d3a76b3c07f3cd 5 114 111 117 110 100
; jstr 43091206eaa9c2ce0dbb 4 99 101 105 108
; jstr e21d74d548ed28034459 49 86 97 108 117 101 115 79 102 77 117 108 116 105 112 108 101 79 98 106 101 99 116 115 58 58 65 98 115 111 108 117 116 101 67 101 110 116 101 114 79 102 79 98 106 101 99 116 115 88
; jstr 06276ef191cad895a236 49 86 97 108 117 101 115 79 102 77 117 108 116 105 112 108 101 79 98 106 101 99 116 115 58 58 65 98 115 111 108 117 116 101 67 101 110 116 101 114 79 102 79 98 106 101 99 116 115 89
; jstr 1d4b6d9ce8ae4a143f64 61 86 97 108 117 101 115 79 102 77 117 108 116 105 112 108 101 79 98 106 101 99 116 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 65 98 115 111 108 117 116 101 67 101 110 116 101 114 79 102 79 98 106 101 99 116 115 88
; jstr 4cc7303f600adf5c5268 61 86 97 108 117 101 115 79 102 77 117 108 116 105 112 108 101 79 98 106 101 99 116 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 65 98 115 111 108 117 116 101 67 101 110 116 101 114 79 102 79 98 106 101 99 116 115 89
; jstr a3d2d6ee90ac36dc40cd 18 80 108 97 121 105 110 103 67 97 114 100 58 58 86 97 108 117 101
; jstr 6d11d9b412263b388640 30 80 108 97 121 105 110 103 67 97 114 100 58 58 116 104 105 115 46 103 100 85 116 105 108 46 86 97 108 117 101
; jstr b49e62cf8304e8d85d5c 20 80 108 97 121 105 110 103 67 97 114 100 58 58 83 117 105 116 101 73 100
; jstr 90299aa4a78c5c426e9a 32 80 108 97 121 105 110 103 67 97 114 100 58 58 116 104 105 115 46 103 100 85 116 105 108 46 83 117 105 116 101 73 100
; jstr 5eb445f26c7a13a09ad9 2 58 58
; jstr 99cb2c482234520f49e0 12 116 104 105 115 46 103 100 85 116 105 108 46
; jstr 1e659c50a26d642e2d3e 18 80 108 97 121 105 110 103 67 97 114 100 58 58 67 111 117 110 116
; jstr b6716ca818c142730782 30 80 108 97 121 105 110 103 67 97 114 100 58 58 116 104 105 115 46 103 100 85 116 105 108 46 67 111 117 110 116
; jstr 906a398eae31a2b90f84 40 82 101 99 116 97 110 103 108 101 77 111 118 101 109 101 110 116 58 58 68 105 115 116 97 110 99 101 84 111 67 108 111 115 101 115 116 69 100 103 101
; jstr 8b835c7db2810bec75c8 52 82 101 99 116 97 110 103 108 101 77 111 118 101 109 101 110 116 58 58 116 104 105 115 46 103 100 85 116 105 108 46 68 105 115 116 97 110 99 101 84 111 67 108 111 115 101 115 116 69 100 103 101
; jstr 6ad18c2bc964e902b2e3 21 80 108 97 121 105 110 103 67 97 114 100 58 58 77 97 120 86 97 108 117 101
; jstr ac2c2936d9093996322b 33 80 108 97 121 105 110 103 67 97 114 100 58 58 116 104 105 115 46 103 100 85 116 105 108 46 77 97 120 86 97 108 117 101
; jstr 16c685e8a9baf56fc430 24 67 117 114 118 101 100 77 111 118 101 109 101 110 116 58 58 80 97 116 104 69 110 100 88
; jstr 6f9236f4a4bdb6257a9c 24 67 117 114 118 101 100 77 111 118 101 109 101 110 116 58 58 80 97 116 104 69 110 100 89
; jstr 819dd6f40336fab6aae3 36 67 117 114 118 101 100 77 111 118 101 109 101 110 116 58 58 116 104 105 115 46 103 100 85 116 105 108 46 80 97 116 104 69 110 100 88
; jstr d9a778bde31e1ec0f63c 36 67 117 114 118 101 100 77 111 118 101 109 101 110 116 58 58 116 104 105 115 46 103 100 85 116 105 108 46 80 97 116 104 69 110 100 89
; jstr c5ee0d1310dea1ceb2e2 21 88 70 114 111 109 65 110 103 108 101 65 110 100 68 105 115 116 97 110 99 101
; jstr e17b179e44531f72db0a 21 89 70 114 111 109 65 110 103 108 101 65 110 100 68 105 115 116 97 110 99 101
; jstr 5c6e8189595bc794121f 27 69 120 112 101 99 116 101 100 32 97 110 103 108 101 32 97 110 100 32 100 105 115 116 97 110 99 101
; jstr d19d768a7d873e2a9f4a 20 67 104 111 111 115 101 58 58 82 97 110 100 111 109 78 117 109 98 101 114
; jstr bd5e84997f6d44b8fae9 32 67 104 111 111 115 101 58 58 116 104 105 115 46 103 100 85 116 105 108 46 82 97 110 100 111 109 78 117 109 98 101 114
; jstr 2a812b0df7264b5e3d83 14 82 97 110 100 111 109 87 105 116 104 83 116 101 112
; jstr 1716f7c11c4089ab269f 11 78 111 105 115 101 58 58 83 101 101 100
; jstr 07c0ed8b4c2daa50ede7 23 78 111 105 115 101 58 58 116 104 105 115 46 103 100 85 116 105 108 46 83 101 101 100
; jstr 5e3843ac74332b376488 15 78 111 105 115 101 58 58 83 105 109 112 108 101 120 50
; jstr 6d08f8235e7a083ec622 27 78 111 105 115 101 58 58 116 104 105 115 46 103 100 85 116 105 108 46 83 105 109 112 108 101 120 50
; jstr e6625516e1137aef8394 14 78 111 105 115 101 58 58 78 111 105 115 101 50 100
; jstr fd2ffb36c1a209301d03 26 78 111 105 115 101 58 58 116 104 105 115 46 103 100 85 116 105 108 46 78 111 105 115 101 50 100
; jstr 08cd7b829cb263684020 17 69 120 116 101 110 100 101 100 77 97 116 104 58 58 77 97 112
; jstr d52f2d4af1dd7be64e97 29 69 120 116 101 110 100 101 100 77 97 116 104 58 58 116 104 105 115 46 103 100 85 116 105 108 46 77 97 112
; jstr 792e748aff9d325ba6df 11 82 97 110 100 111 109 70 108 111 97 116
; jstr 28e7555914a5b21fd9f5 18 82 97 110 100 111 109 70 108 111 97 116 73 110 82 97 110 103 101
; jstr 41f0c6de94f7a099ab14 13 82 97 110 100 111 109 73 110 82 97 110 103 101
; jstr a998b235261d20db0613 6 82 97 110 100 111 109
; jstr 7f9f2fbb0f7a02b4f805 26 68 105 97 108 111 103 117 101 84 114 101 101 58 58 79 112 116 105 111 110 115 67 111 117 110 116
; jstr 75f0c3029a9758240a5f 38 68 105 97 108 111 103 117 101 84 114 101 101 58 58 116 104 105 115 46 103 100 85 116 105 108 46 79 112 116 105 111 110 115 67 111 117 110 116
; jstr bf6ae3b3e5e1fe36c69a 15 65 110 103 108 101 68 105 102 102 101 114 101 110 99 101
; jstr 7f298bca1179c37dab08 3 101 120 112
; jstr 60481fd98cea1fed03a0 3 97 98 115
; jstr f78180cbff7f7eca4a43 27 77 111 117 115 101 80 111 105 110 116 101 114 76 111 99 107 58 58 77 111 118 101 109 101 110 116 88
; jstr 8ee4122e926171e39bb9 39 77 111 117 115 101 80 111 105 110 116 101 114 76 111 99 107 58 58 116 104 105 115 46 103 100 85 116 105 108 46 77 111 118 101 109 101 110 116 88
; jstr 78662d263b415af157d6 27 77 111 117 115 101 80 111 105 110 116 101 114 76 111 99 107 58 58 77 111 118 101 109 101 110 116 89
; jstr 753b42e331e72993ea81 39 77 111 117 115 101 80 111 105 110 116 101 114 76 111 99 107 58 58 116 104 105 115 46 103 100 85 116 105 108 46 77 111 118 101 109 101 110 116 89
; jstr 901f65c4440a8f759919 9 77 111 118 101 109 101 110 116 88
; jstr 46b5314f000382b35662 34 77 111 117 115 101 80 111 105 110 116 101 114 76 111 99 107 58 58 84 111 117 99 104 83 112 101 101 100 70 97 99 116 111 114
; jstr f9d422fab5d066be5d25 46 77 111 117 115 101 80 111 105 110 116 101 114 76 111 99 107 58 58 116 104 105 115 46 103 100 85 116 105 108 46 84 111 117 99 104 83 112 101 101 100 70 97 99 116 111 114
; jstr 3129ccdbc88449e5bc94 24 77 111 117 115 101 80 111 105 110 116 101 114 76 111 99 107 58 58 84 111 117 99 104 88
; jstr f8d6ae3093cac3ad8cf7 36 77 111 117 115 101 80 111 105 110 116 101 114 76 111 99 107 58 58 116 104 105 115 46 103 100 85 116 105 108 46 84 111 117 99 104 88
; jstr bee8e7c9283e286f86a6 24 77 111 117 115 101 80 111 105 110 116 101 114 76 111 99 107 58 58 84 111 117 99 104 89
; jstr 4a8a7d503e2d5cc6d4c4 36 77 111 117 115 101 80 111 105 110 116 101 114 76 111 99 107 58 58 116 104 105 115 46 103 100 85 116 105 108 46 84 111 117 99 104 89
; jstr d93ee5b3ca79b4665b99 36 87 105 116 104 84 104 114 101 101 74 83 58 58 116 104 105 115 46 103 100 85 116 105 108 46 67 97 109 101 114 97 65 110 103 108 101
; jstr 99a22ff80e15a8ca12e3 1 89
; jstr a623ab8e2f418e8c5409 12 67 97 109 101 114 97 32 97 120 105 115 32
; jstr 358d24b8d7bc5ba72417 16 84 105 109 101 114 69 108 97 112 115 101 100 84 105 109 101
; jstr 8ceb6745ff73d770d8b6 26 82 97 121 99 97 115 116 101 114 51 68 58 58 73 110 116 101 114 115 101 99 116 105 111 110 88
; jstr da4a72cc4c0eda50895b 38 82 97 121 99 97 115 116 101 114 51 68 58 58 116 104 105 115 46 103 100 85 116 105 108 46 73 110 116 101 114 115 101 99 116 105 111 110 88
; jstr 1bc0d61d8988253301d0 26 82 97 121 99 97 115 116 101 114 51 68 58 58 73 110 116 101 114 115 101 99 116 105 111 110 89
; jstr 98dd45aee641e87b7e4a 38 82 97 121 99 97 115 116 101 114 51 68 58 58 116 104 105 115 46 103 100 85 116 105 108 46 73 110 116 101 114 115 101 99 116 105 111 110 89
; jstr 355d8e05a385c47a6dd2 20 67 111 108 111 114 67 111 110 118 101 114 115 105 111 110 58 58 72 117 101
; jstr 7c6da0a512cd2723a26b 32 67 111 108 111 114 67 111 110 118 101 114 115 105 111 110 58 58 116 104 105 115 46 103 100 85 116 105 108 46 72 117 101
; jstr 7f829e1987430a5e654c 27 67 111 108 111 114 67 111 110 118 101 114 115 105 111 110 58 58 83 97 116 117 114 97 116 105 111 110
; jstr 55effc22e8f645266966 39 67 111 108 111 114 67 111 110 118 101 114 115 105 111 110 58 58 116 104 105 115 46 103 100 85 116 105 108 46 83 97 116 117 114 97 116 105 111 110
; jstr 02ee5e48c1a444d1d3cf 26 67 111 108 111 114 67 111 110 118 101 114 115 105 111 110 58 58 76 105 103 104 116 110 101 115 115
; jstr 6ddcd7207d5d34a2a6bf 38 67 111 108 111 114 67 111 110 118 101 114 115 105 111 110 58 58 116 104 105 115 46 103 100 85 116 105 108 46 76 105 103 104 116 110 101 115 115
; jstr 63c879599e86fe633bd0 18 76 105 110 107 84 111 111 108 115 58 58 67 111 115 116 83 117 109
; jstr 39b47733037242f7f236 30 76 105 110 107 84 111 111 108 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 67 111 115 116 83 117 109
; jstr 2f50f7653f5c332c0c0a 8 70 80 83 58 58 70 80 83
; jstr 21ab7e3632114ffeb4bb 15 70 80 83 58 58 80 114 101 99 105 115 101 70 80 83
; jstr aa03d2868b80b2408b4c 9 84 105 109 101 68 101 108 116 97
; jstr 919ae0e18672d8abe156 18 83 111 117 110 100 67 104 97 110 110 101 108 86 111 108 117 109 101
; jstr a029e98860c148650e94 18 77 117 115 105 99 67 104 97 110 110 101 108 86 111 108 117 109 101
; jstr 355b35cb0ad0064817da 25 77 117 115 105 99 67 104 97 110 110 101 108 80 108 97 121 105 110 103 79 102 102 115 101 116
; jstr 1abe354d2d2b89bee036 13 84 105 109 101 70 114 111 109 83 116 97 114 116
; jstr e8391cbb38a5b79645b4 9 84 105 109 101 83 99 97 108 101
; jstr ae662a7fde8a07496318 14 76 97 121 101 114 84 105 109 101 83 99 97 108 101
; jstr 2ca765ab9d7bee797110 4 84 105 109 101
; jstr 85544988e3df8f638fbf 10 67 97 109 101 114 97 90 111 111 109
; jstr 45ecaec7f3b5d18df718 7 67 97 109 101 114 97 88
; jstr 7ebab323847449ce176a 13 67 97 109 101 114 97 67 101 110 116 101 114 88
; jstr 7d14c9cdd47d8f5643ca 7 67 97 109 101 114 97 89
; jstr cd30e85bffd30acb836b 13 67 97 109 101 114 97 67 101 110 116 101 114 89
; jstr c1c062d1d85a668964d7 14 67 97 109 101 114 97 82 111 116 97 116 105 111 110
; jstr 92cb46c4019ac1a849d7 11 86 117 101 82 111 116 97 116 105 111 110
; jstr a5c942443953d5b41ecc 11 67 97 109 101 114 97 65 110 103 108 101
; jstr f9e6e260380ddd5ad9e8 16 67 97 109 101 114 97 66 111 114 100 101 114 76 101 102 116
; jstr c261cb9cffedff0df6a0 15 67 97 109 101 114 97 66 111 114 100 101 114 84 111 112
; jstr 251844027fe919023cf9 17 67 97 109 101 114 97 66 111 114 100 101 114 82 105 103 104 116
; jstr be01708a5bc22693a398 18 67 97 109 101 114 97 66 111 114 100 101 114 66 111 116 116 111 109
; jstr 1b2c151f52cd2570a016 19 65 114 114 97 121 84 111 111 108 115 58 58 73 110 100 101 120 79 102
; jstr 175e5cb1dd58129adcb9 31 65 114 114 97 121 84 111 111 108 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 73 110 100 101 120 79 102
; jstr 837c231ae3ac34613df4 16 73 110 118 101 110 116 111 114 121 58 58 67 111 117 110 116
; jstr 8b6cc696fb936c86f7c5 22 73 110 118 101 110 116 111 114 105 101 115 58 58 73 116 101 109 67 111 117 110 116
; jstr 4981fd73a16991cc10c2 34 73 110 118 101 110 116 111 114 105 101 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 73 116 101 109 67 111 117 110 116
; jstr 99eb9f54c2f5b66a25a1 25 73 110 118 101 110 116 111 114 105 101 115 58 58 73 116 101 109 67 97 112 97 99 105 116 121
; jstr 3eb2a2c25b82a268044c 37 73 110 118 101 110 116 111 114 105 101 115 58 58 116 104 105 115 46 103 100 85 116 105 108 46 73 116 101 109 67 97 112 97 99 105 116 121
; jstr e4884797b58f7d847f45 12 73 110 118 101 110 116 111 114 105 101 115 46
; jstr 270628ab0d80ee428b35 1 46
; jstr ec4287c4ba7c37a2a492 12 73 116 101 109 67 97 112 97 99 105 116 121
; jstr 392fa1aa407d157ed413 9 46 67 97 112 97 99 105 116 121
; jstr 9423149b66294720796c 6 46 67 111 117 110 116
; jstr 4081d0498e29a1bfad25 19 83 99 101 110 101 73 110 115 116 97 110 99 101 115 67 111 117 110 116
; jstr d6d46f432c47d2b0b55f 20 80 105 99 107 101 100 73 110 115 116 97 110 99 101 115 67 111 117 110 116
; jstr 8134cd06d8401a227f43 18 86 97 114 105 97 98 108 101 67 104 105 108 100 67 111 117 110 116
; jstr cc607ff5dc7e523f44e6 24 71 108 111 98 97 108 86 97 114 105 97 98 108 101 67 104 105 108 100 67 111 117 110 116
; jstr 3c879d48c5450c84e291 9 76 105 110 101 67 111 117 110 116
; jstr 517f3e6f5a61dfd23560 16 67 117 114 114 101 110 116 76 105 110 101 73 110 100 101 120
; jstr 8a9b55c85c606c2160f4 10 65 99 116 105 118 101 83 108 111 116
; jstr 47e7a981a5bc86c94024 12 70 105 114 101 66 117 108 108 101 116 58 58
; jstr 7b0daf93a240622db706 14 82 101 108 111 97 100 84 105 109 101 76 101 102 116
; jstr 85c409e70cad996a61d5 36 95 95 98 101 104 97 118 105 111 114 46 70 105 114 101 66 117 108 108 101 116 46 82 101 108 111 97 100 68 117 114 97 116 105 111 110
; jstr 12dbb77463f8b56a1d24 27 95 95 70 105 114 101 66 117 108 108 101 116 46 82 101 108 111 97 100 105 110 103 84 105 109 101 114
; jstr ecbe3e1e69db25cd4b86 14 83 104 111 116 115 80 101 114 82 101 108 111 97 100
; jstr 46e06b0d715566ededd6 21 83 104 111 116 115 66 101 102 111 114 101 78 101 120 116 82 101 108 111 97 100
; jstr 6cbe2cb7db547411538b 12 65 109 109 111 81 117 97 110 116 105 116 121
; jstr 1cf196b3eea11216fa98 14 82 101 108 111 97 100 68 117 114 97 116 105 111 110
; jstr 581d083e333e46c7aa43 22 95 95 98 101 104 97 118 105 111 114 46 70 105 114 101 66 117 108 108 101 116 46
; jstr 7769e6a6fb79aa8255c2 11 82 101 114 111 108 108 67 111 117 110 116
; jstr 079e81501883da7d1a3c 23 116 104 105 115 46 103 100 85 116 105 108 46 82 101 114 111 108 108 67 111 117 110 116
; jstr 287fd9c6fe17a0428944 9 67 97 114 100 67 111 117 110 116
; jstr 0b9f7f71ef6f8efcb97c 21 116 104 105 115 46 103 100 85 116 105 108 46 67 97 114 100 67 111 117 110 116
; jstr 5e7aaa5e144ca9a89adc 13 80 108 97 121 105 110 103 67 97 114 100 58 58
; jstr d0f755131205d35b7b1a 2 73 100
; jstr 30ddd317749f755656b4 23 84 119 101 101 110 66 101 104 97 118 105 111 114 58 58 80 114 111 103 114 101 115 115
; jstr 60e4ba2fb9e5338ef1b9 35 84 119 101 101 110 66 101 104 97 118 105 111 114 58 58 116 104 105 115 46 103 100 85 116 105 108 46 80 114 111 103 114 101 115 115
; jstr 79864ffe5ae3ab5fb599 13 74 111 121 115 116 105 99 107 65 110 103 108 101
; jstr 6179eb81b4af696e52c4 13 74 111 121 115 116 105 99 107 70 111 114 99 101
; jstr 82bb39792be030fe5a13 10 83 116 105 99 107 70 111 114 99 101
; jstr 6a5ffbed353bf2fd31fb 26 80 108 97 116 102 111 114 109 101 114 79 98 106 101 99 116 58 58 77 97 120 83 112 101 101 100
; jstr 53af6cdf2a8bdc38ba98 38 80 108 97 116 102 111 114 109 101 114 79 98 106 101 99 116 58 58 116 104 105 115 46 103 100 85 116 105 108 46 77 97 120 83 112 101 101 100
; jstr 71267b218ee2881620a0 18 80 108 97 116 102 111 114 109 101 114 79 98 106 101 99 116 58 58
; jstr 957cf90fc3e49002c6c5 7 71 114 97 118 105 116 121
; jstr 3527c54030b5a2839877 15 77 97 120 70 97 108 108 105 110 103 83 112 101 101 100
; jstr cf86c651a2bdb81008aa 15 74 117 109 112 83 117 115 116 97 105 110 84 105 109 101
; jstr a735b87a2577ba706b79 9 74 117 109 112 83 112 101 101 100
; jstr 07bed93ac8d5a7aaab29 21 80 108 97 116 102 111 114 109 101 114 69 118 97 108 117 97 116 111 114 58 58
; jstr 1b094b9a1ff7ef3e4ee5 9 74 117 109 112 80 101 97 107 89
; jstr 70abb13b887a6dd3e2ca 12 74 117 109 112 80 101 97 107 84 105 109 101
; jstr 91576c16bb7f2153fe12 5 74 117 109 112 89
; jstr b32fc007d3f247d6e107 10 74 117 109 112 85 112 84 105 109 101
; jstr 4c430298575106dcc53e 12 74 117 109 112 68 111 119 110 84 105 109 101
; jstr f54aa123df2fb03f2fd3 14 58 58 67 117 114 114 101 110 116 83 112 101 101 100
; jstr 2d7144147112cf6e64ff 26 58 58 116 104 105 115 46 103 100 85 116 105 108 46 67 117 114 114 101 110 116 83 112 101 101 100
; jstr 2df2e5e94a6f0efb27cc 10 80 104 121 115 105 99 115 50 58 58
; jstr 88df64651d0f2494bc83 18 80 104 121 115 105 99 115 50 66 101 104 97 118 105 111 114 58 58
; jstr f2c5383d5a4cb74a1a5c 5 74 111 105 110 116
; jstr 80189bbcdf43c15748ca 18 74 111 105 110 116 82 101 97 99 116 105 111 110 70 111 114 99 101
; jstr ba828532992044ec5090 4 77 97 115 115
; jstr c09fa03ad06411374d14 11 77 97 115 115 67 101 110 116 101 114 88
; jstr 7ee051641e66f6da51fb 11 77 97 115 115 67 101 110 116 101 114 89
; jstr 72125c7875b152ef759a 19 76 105 110 101 97 114 86 101 108 111 99 105 116 121 65 110 103 108 101
; jstr ee6c378660d8e3d2500b 14 76 105 110 101 97 114 86 101 108 111 99 105 116 121
; jstr a7cdfebe97d4d6728b81 20 76 105 110 101 97 114 86 101 108 111 99 105 116 121 76 101 110 103 116 104
; jstr 4b74261df3dbc3091a70 15 76 105 110 101 97 114 86 101 108 111 99 105 116 121 88
; jstr eae7000b5875fc0b792b 15 76 105 110 101 97 114 86 101 108 111 99 105 116 121 89
; jstr 85455c084335b3624e35 20 58 58 74 111 105 110 116 82 101 97 99 116 105 111 110 70 111 114 99 101
; jstr ccde8740359fc7198b92 32 58 58 116 104 105 115 46 103 100 85 116 105 108 46 74 111 105 110 116 82 101 97 99 116 105 111 110 70 111 114 99 101
; jstr 71e02a2fa7b6b07aa2c9 19 82 101 99 116 97 110 103 108 101 77 111 118 101 109 101 110 116 58 58
; jstr 8dbae96f51a2c1c64783 19 83 112 101 101 100 80 97 116 104 77 111 118 101 109 101 110 116 58 58
; jstr b6ec81809ed39f6594b7 13 77 111 118 101 109 101 110 116 65 110 103 108 101
; jstr 03e3ccfb6ffaefbde224 5 83 112 101 101 100
; jstr bf2b0b98568538275ad9 22 84 111 112 68 111 119 110 77 111 118 101 109 101 110 116 58 58 65 110 103 108 101
; jstr 2ab7783b29295535ac0e 34 84 111 112 68 111 119 110 77 111 118 101 109 101 110 116 58 58 116 104 105 115 46 103 100 85 116 105 108 46 65 110 103 108 101
; jstr 853fef43b50024e5ae75 21 84 101 114 114 105 116 111 114 121 58 58 67 111 109 112 108 101 116 105 111 110
; jstr f37006b458ec0822a74d 33 84 101 114 114 105 116 111 114 121 58 58 116 104 105 115 46 103 100 85 116 105 108 46 67 111 109 112 108 101 116 105 111 110
; jstr 06c608f5ef971e565416 25 77 97 114 99 104 105 110 103 83 113 117 97 114 101 115 66 101 104 97 118 105 111 114 58 58
; jstr 7cc2a07d92cdb028ff8e 9 67 101 108 108 87 105 100 116 104
; jstr b19de7868928671214f8 10 67 101 108 108 72 101 105 103 104 116
; jstr 107c22a20269cef88f1f 16 67 111 110 116 111 117 114 84 104 114 101 115 104 111 108 100
; jstr 2bace78dd51c8f4813f5 10 68 105 109 101 110 115 105 111 110 88
; jstr 8aff8daff31d0d51f751 10 68 105 109 101 110 115 105 111 110 89
; jstr 20bce972e6835e01fe56 8 65 114 101 97 76 101 102 116
; jstr 948230284daf129f4e54 7 65 114 101 97 84 111 112
; jstr ada1da9f0f542fab5b09 9 65 114 101 97 82 105 103 104 116
; jstr 7638fc47df8b8b539181 10 65 114 101 97 66 111 116 116 111 109
; jstr 899e68fb7d3b5fc1c12d 7 78 111 114 109 97 108 88
; jstr cc7780d618bc9f37723e 7 78 111 114 109 97 108 89
; jstr 32c261ae593ed156e517 7 78 111 114 109 97 108 90
; jstr ebbc09fe29f233743ff0 10 70 105 101 108 100 86 97 108 117 101
; jstr 0b14508ca0847e3584cd 24 68 114 97 103 103 97 98 108 101 83 108 105 100 101 114 67 111 110 116 114 111 108 58 58
; jstr d3841991fc4e039c2658 36 80 104 121 115 105 99 115 50 58 58 116 104 105 115 46 103 100 85 116 105 108 46 76 105 110 101 97 114 86 101 108 111 99 105 116 121
; jstr cb037e87b618788a0ecb 7 67 104 97 114 103 101 115
; jstr 76dd4e97ad0e6ac1544c 19 116 104 105 115 46 103 100 85 116 105 108 46 67 104 97 114 103 101 115
; jstr 9b5121b6cc1146f66bec 11 70 111 114 99 101 76 101 110 103 116 104
; jstr 09ba3103c4caba35ec67 6 70 111 114 99 101 88
; jstr 4d881ba3c8584c6fe7a5 6 70 111 114 99 101 89
; jstr 04c376b81394b1aa71d6 10 70 111 114 99 101 65 110 103 108 101
; jstr 77b452d9ec448cca5da6 22 79 98 106 101 99 116 84 105 109 101 114 69 108 97 112 115 101 100 84 105 109 101
; jstr d9cc024aa0f140d72144 13 65 110 103 108 101 84 111 79 98 106 101 99 116
; jstr 09ab733d3b713a9da8b0 15 65 110 103 108 101 84 111 80 111 115 105 116 105 111 110
; jstr 6c532d527878a9f97ff9 6 83 112 114 105 116 101
; jstr 770cd5d920c3f44fae3d 7 88 79 102 102 115 101 116
; jstr af7450c3757d79efe45e 7 89 79 102 102 115 101 116
; jstr fc5d24b5cbc849e170bf 13 67 108 97 105 109 101 100 82 101 119 97 114 100
; jstr 4561ff8555993cacc554 13 67 108 97 105 109 101 100 65 109 111 117 110 116
; jstr c2e4a55b0abdba1cf564 13 65 99 116 105 118 101 83 108 111 116 78 117 109
; jstr b50c69d4659d647f3b10 37 80 104 121 115 105 99 115 50 58 58 116 104 105 115 46 103 100 85 116 105 108 46 76 105 110 101 97 114 86 101 108 111 99 105 116 121 88
; jstr 1182be293500fef87fc2 37 80 104 121 115 105 99 115 50 58 58 116 104 105 115 46 103 100 85 116 105 108 46 76 105 110 101 97 114 86 101 108 111 99 105 116 121 89
; jstr 1e4a51cb5ab284e02069 18 68 105 115 116 97 110 99 101 84 111 80 111 115 105 116 105 111 110
; jstr c387546a63ecdb4e38a5 8 68 105 115 116 97 110 99 101
; jstr d6fe88f9866daa589024 11 67 104 111 115 101 110 76 101 118 101 108
; jstr 80bfd834a57d0b8b085c 9 73 116 101 109 76 101 118 101 108
; jstr 26181ff85b5749499ba3 5 77 111 110 101 121
; jstr 9565f5df4fc012f1fef4 12 83 99 97 108 101 58 58 86 97 108 117 101
; jstr 7c8ae958dcc8c8b5adca 24 83 99 97 108 101 58 58 116 104 105 115 46 103 100 85 116 105 108 46 86 97 108 117 101
; jstr 4983bcc9659f99112f61 5 86 97 108 117 101
; jstr 48be4af32a86bc5a4f1c 17 116 104 105 115 46 103 100 85 116 105 108 46 86 97 108 117 101
; jstr f1138b16662339a3d652 41 68 114 97 103 103 97 98 108 101 83 108 105 100 101 114 67 111 110 116 114 111 108 58 58 116 104 105 115 46 103 100 85 116 105 108 46 86 97 108 117 101
; jstr ea3b7a844be4343fe7bc 29 68 114 97 103 103 97 98 108 101 83 108 105 100 101 114 67 111 110 116 114 111 108 58 58 86 97 108 117 101
; jstr b3b99589ebe548e00e04 6 80 111 105 110 116 88
; jstr 4d80d9ae6de94062c3f7 6 80 111 105 110 116 89
; jstr 900081ffce4e8c5aeb1f 31 85 110 115 117 112 112 111 114 116 101 100 32 110 117 109 101 114 105 99 32 101 120 112 114 101 115 115 105 111 110 32
; jstr e3b00e1e8da6db677c4c 5 116 104 105 115 46
; jstr d368224758b103b0bb2e 1 93
f_GDInstructionOperands__m_number_1__pS: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDInstructionOperands__s_term_1__hS__xString ; jsig I>I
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
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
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
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_d141ef4530ba07d3df5c]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L8
    push qword [rbp-24]
    lea rax, [jlso_482090dfc0d383ad68d4]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
.L8:
    mov eax, 1
    jmp .L7
.L6:
    xor eax, eax
.L7:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_startTime__of_org_dallbinary_dtime_dGameTickTimeDelayHelper ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L9
.L5:
    cmp qword [g_jexc], 0
    je .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
.L9:
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
.L11:
    push qword [rbp-24]
    call f_Double__s_parseDouble_1__hS ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    jmp .L12
.L13:
    push qword [rbp-8]
    push qword [rbp-40]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L12
    jmp .L11
.L12:
    push qword [rbp-32]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L14
    push jcid_NumberFormatException
    call f_jr_catch ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L14
    call f_jr_excTake ; jsig >I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-32]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L14:
    cmp qword [g_jexc], 0
    je .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
    push qword [rbp-24]
    lea rax, [jlso_7bb77d4024119d563bd4]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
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
    cmp qword [rbp-40], 0
    jge .L17
    lea rax, [rbp-40]
    push rax
    push qword [rbp-24]
    lea rax, [jlso_97c8fa7b595d3970fd2b]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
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
.L17:
    cmp qword [rbp-40], 0
    jle .L19
    push qword [rbp+24]
    push qword [rbp-24]
    push 0
    push qword [rbp-40]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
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
    push qword [rbp+24]
    push qword [rbp-24]
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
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
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
.L22:
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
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
    cmp qword [rbp-72], 43
    jne .L25
    push qword [rbp-8]
    mov rax, [rbp-48]
    mov rcx, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L26
.L25:
    cmp qword [rbp-72], 45
    jne .L27
    push qword [rbp-8]
    mov rax, [rbp-48]
    mov rcx, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L28
.L27:
    cmp qword [rbp-72], 42
    jne .L29
    push qword [rbp-8]
    mov rax, [rbp-48]
    mov rcx, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L30
.L29:
    push qword [rbp-8]
    mov rax, [rbp-48]
    mov rcx, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L30:
.L28:
.L26:
    jmp .L23
    jmp .L22
.L23:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
.L19:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_910f29381ac9dd248a19]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L31
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-24]
    push 1
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    btc rax, 63
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L32
.L31:
    cmp qword [g_jexc], 0
    je .L33
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L33:
.L32:
    push qword [rbp-24]
    push 40
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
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
    push qword [rbp-8]
    cmp qword [rbp-48], 0
    jl .L36
    push qword [rbp-24]
    lea rax, [jlso_bd89b0f8193f8c54fe2f]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L36
    mov eax, 1
    jmp .L37
.L36:
    xor eax, eax
.L37:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L35
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-24]
    push 0
    push qword [rbp-48]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    mov [rbp-64], rax
    push qword [rbp-64]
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
    push qword [rbp-24]
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp-64]
    lea rax, [jlso_523479ac3e73c15ff771]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L40
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_objectSwipe__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jm_measure_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L41
.L40:
    cmp qword [g_jexc], 0
    je .L42
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L42:
.L41:
    push qword [rbp-8]
    push qword [rbp-64]
    lea rax, [jlso_c3b19cfd1de730b77dbc]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L43
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_swipe__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sceneTime_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_value_2__hSL__xString_long ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L44
.L43:
    cmp qword [g_jexc], 0
    je .L45
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L45:
.L44:
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
.L46:
    push qword [rbp-64]
    call f_jr_unnull ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-88]
    lea rax, [jlso_13e7dcaf8ebb566c4f9b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L50
    push qword [rbp-88]
    lea rax, [jlso_238a1a2268893fc862a8]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L49
.L50:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_gamepadCount_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L51
.L49:
    push qword [rbp-88]
    lea rax, [jlso_5abe8378cfbf5691d605]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L53
    push qword [rbp-88]
    lea rax, [jlso_4ad64e457736373dfd15]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L53
    push qword [rbp-88]
    lea rax, [jlso_a35a60c701de91c54cb6]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L53
    push qword [rbp-88]
    lea rax, [jlso_54a96e78619373a93dc8]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L52
.L53:
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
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
    cmp qword [rbp-96], 0
    jge .L55
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L55:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-64]
    lea rax, [jlso_9069b3c9eeb7b9865dce]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_touchStick_3__hISZ__xint_String_boolean ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L56
.L52:
    push qword [rbp-88]
    lea rax, [jlso_622bf024fbee41422dee]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L58
    push qword [rbp-88]
    lea rax, [jlso_30ba12bf5d631955c9f5]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L58
    push qword [rbp-88]
    lea rax, [jlso_a69453fde493b42b9aef]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L58
    push qword [rbp-88]
    lea rax, [jlso_65bf17d491774c71a628]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L57
.L58:
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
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
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-64]
    lea rax, [jlso_9069b3c9eeb7b9865dce]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_stick_3__hISZ__xint_String_boolean ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L60
.L57:
    push qword [rbp-88]
    lea rax, [jlso_ef84fdadb6ffa12f8a80]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L62
    push qword [rbp-88]
    lea rax, [jlso_35905db2de84c37dc9ff]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L61
.L62:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_lastButtonId_1__hI__xint ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L63
.L61:
    push qword [rbp-88]
    lea rax, [jlso_77389dcd4059ccb24368]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L65
    push qword [rbp-88]
    lea rax, [jlso_316d63468e346cc60221]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L64
.L65:
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L66
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L66:
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L67
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L67:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-104]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_axisValue_3__hISS__xint_String_String ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L68
.L64:
    push qword [rbp-88]
    lea rax, [jlso_8e7e1b8d6bd9b304b4f7]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L70
    push qword [rbp-88]
    lea rax, [jlso_f7eac8569933c0b63f55]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L69
.L70:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_dialogs__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L71
.L69:
    push qword [rbp-88]
    lea rax, [jlso_3fb091c9dd8acb3ae25a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L72
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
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
    cmp qword [rbp-104], 0
    jge .L74
    push qword [rbp-8]
    mov rax, -1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L74:
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-104]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp-112]
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L76
.L72:
    push qword [rbp-88]
    lea rax, [jlso_66006ee16084af851c3e]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L77
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L78
.L77:
    push qword [rbp-88]
    lea rax, [jlso_12b0820adc02beb7eeec]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L79
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    push 1
    call f_jm_betweenPositions_2__hSZ__xString_boolean__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L80
.L79:
    push qword [rbp-88]
    lea rax, [jlso_d13a8430094903c8a794]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L82
    push qword [rbp-88]
    lea rax, [jlso_28c0e80d1cf6f6d9ce31]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L81
.L82:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_orientationAlpha_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L83
.L81:
    push qword [rbp-88]
    lea rax, [jlso_99e7d08ce4eb35f96a72]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L85
    push qword [rbp-88]
    lea rax, [jlso_555ddc10be33b99b5bed]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L84
.L85:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_orientationBeta_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L86
.L84:
    push qword [rbp-88]
    lea rax, [jlso_2e89c7caa2643c04d3ca]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L88
    push qword [rbp-88]
    lea rax, [jlso_1bf99939a95d1037f594]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L87
.L88:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_orientationGamma_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L89
.L87:
    push qword [rbp-88]
    lea rax, [jlso_2e45d409cba205194e75]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L91
    push qword [rbp-88]
    lea rax, [jlso_f3f3a726c46998d933eb]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L90
.L91:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_saves__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push 1
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sceneTime_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_elapsed_2__hZL__xboolean_long ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L92
.L90:
    push qword [rbp-88]
    lea rax, [jlso_496fc74353410a96f906]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L94
    push qword [rbp-88]
    lea rax, [jlso_6a0a6add0e4368ce5348]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L93
.L94:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_saves__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sceneTime_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_elapsed_2__hZL__xboolean_long ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L95
.L93:
    push qword [rbp-88]
    lea rax, [jlso_36fe53d2993ea4bd57ce]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L96
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L97
.L96:
    push qword [rbp-88]
    lea rax, [jlso_6ae1fab11a7f507c1641]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L98
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_toDegrees_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L99
.L98:
    push qword [rbp-88]
    lea rax, [jlso_192c1ff4570f74b0b432]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L100
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_cos_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L101
.L100:
    push qword [rbp-88]
    lea rax, [jlso_f855c827d33d71328931]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L102
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_signum_1__hD ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L103
.L102:
    push qword [rbp-88]
    lea rax, [jlso_42acefd723d6502eaca8]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L104
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_sin_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L105
.L104:
    push qword [rbp-88]
    lea rax, [jlso_3087a3b1860bc08e9814]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L106
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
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
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_atan2_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L108
.L106:
    push qword [rbp-88]
    lea rax, [jlso_6f85bcfd914906f881b2]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L109
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    call f_jm_betweenPositions_2__hSZ__xString_boolean__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L110
.L109:
    push qword [rbp-88]
    lea rax, [jlso_a02da6f0a8bce7aa1f2c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L112
    push qword [rbp-88]
    lea rax, [jlso_f71b36e555dacdf4caf7]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L112
    push qword [rbp-88]
    lea rax, [jlso_8743417253f3e324ee79]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L112
    push qword [rbp-88]
    lea rax, [jlso_3da33f330087ad5daa70]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L111
.L112:
    push qword [rbp+24]
    push qword [rbp-72]
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
    add rsp, 24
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
    push qword [rbp-64]
    lea rax, [jlso_1e160201945908b45576]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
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
    call f_Integer__sget_MAX_VALUE ; jsig >I
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L115
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L115:
    call f_Integer__sget_MIN_VALUE ; jsig >I
    mov [rbp-112], rax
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
    call f_jr_lmark ; jsig >I
    mov [rbp-120], rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    mov [rbp-128], rax
    push qword [rbp-128]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L117
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L117:
    push qword [rbp-128]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-136], rax
    push qword [rbp-136]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L118
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L118:
    call f_jr_lmark ; jsig >I
    mov [rbp-144], rax
.L119:
    push qword [rbp-144]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-136]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L121
    jmp .L120
.L121:
    push qword [rbp-136]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-152]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L122
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L122:
    push qword [rbp-8]
    push qword [rbp-152]
    call f_jm_isDestroyed_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L123
    lea rax, [rbp-104]
    push rax
    push qword [rbp-104]
    cmp qword [rbp-96], 0
    jz .L124
    push qword [rbp-152]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    jmp .L125
.L124:
    push qword [rbp-152]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
.L125:
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L126
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L126:
    lea rax, [rbp-112]
    push rax
    push qword [rbp-112]
    cmp qword [rbp-96], 0
    jz .L127
    push qword [rbp-152]
    call f_jm_getX2_0 ; jsig I>I
    add rsp, 8
    jmp .L128
.L127:
    push qword [rbp-152]
    call f_jm_getY2_0 ; jsig I>I
    add rsp, 8
.L128:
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
    jz .L129
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L129:
    jmp .L130
.L123:
    cmp qword [g_jexc], 0
    je .L131
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L131:
.L130:
    jmp .L119
.L120:
    push qword [rbp-120]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L132
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L132:
    mov rax, [rbp-112]
    cmp rax, [rbp-104]
    jge .L133
    push qword [rbp-8]
    cmp qword [rbp-96], 0
    jz .L134
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jm_cameraLeft_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_SceneWindowWidth_0 ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    jmp .L135
.L134:
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jm_cameraTop_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_SceneWindowHeight_0 ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
.L135:
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L133:
    push qword [rbp-8]
    mov rax, [rbp-112]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-104]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L136
.L111:
    push qword [rbp-88]
    lea rax, [jlso_9af4912741b475b236f8]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L138
    push qword [rbp-88]
    lea rax, [jlso_f28bb460080546c757f4]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L138
    push qword [rbp-88]
    lea rax, [jlso_4fba0461ab057b424b41]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L138
    push qword [rbp-88]
    lea rax, [jlso_f17e54c483eb0564c8a3]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L137
.L138:
    push qword [rbp+24]
    push qword [rbp-72]
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
    add rsp, 24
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L140
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L141
.L140:
    push qword [rbp+24]
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sourceLayer_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    lea rax, [jlso_7fc09b4ca9c097f800ca]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L142
    lea rax, [jlso_c0414877b92afd3f19dd]
    shr rax, 3
    jmp .L143
.L142:
    lea rax, [jlso_c3f18107abcec2f6d7a9]
    shr rax, 3
.L143:
    push rax
    call f_jm_numericVariable_2__hOS ; jsig III>I
    add rsp, 24
.L141:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L144
.L137:
    push qword [rbp-88]
    lea rax, [jlso_e2c9fa5f6131df210fd1]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L146
    push qword [rbp-88]
    lea rax, [jlso_0beed5ca7a7250f00ee4]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L145
.L146:
    push qword [rbp+24]
    push qword [rbp-72]
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L147
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L147:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L148
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L149
.L148:
    push qword [rbp+24]
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sourceLayer_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_GDInstructionOperands__sget_GRID_NEIGHBORS ; jsig >I
    push rax
    call f_jm_numericVariable_2__hOS ; jsig III>I
    add rsp, 24
.L149:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L150
.L145:
    push qword [rbp-88]
    lea rax, [jlso_2cc60d64ae2ab0f3abb4]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L151
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jm_countInstances_2__hSZ__xString_boolean ; jsig III>I
    add rsp, 24
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L152
.L151:
    push qword [rbp-88]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L154
    push qword [rbp-88]
    lea rax, [jlso_98ec5c16ac4023a62abc]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L154
    push qword [rbp-88]
    lea rax, [jlso_751080a6cb7e62f0040b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L153
.L154:
    push qword [rbp-8]
    push qword [rbp-72]
    lea rax, [jlso_acd4c065f9f3b51182e3]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L158
    push qword [rbp-72]
    lea rax, [jlso_14bee653eb83b10db7a6]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L158
    push qword [rbp-72]
    lea rax, [jlso_6ca7a2236661fa8b3de4]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L158
    push qword [rbp-72]
    lea rax, [jlso_7c90680ddee983d04996]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L156
.L158:
    mov eax, 1
    jmp .L157
.L156:
    xor eax, eax
.L157:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L155
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_scope_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_structurePath_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_numericVariable_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L159
.L155:
    cmp qword [g_jexc], 0
    je .L160
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L160:
.L159:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L161
.L153:
    push qword [rbp-88]
    lea rax, [jlso_e9ef167b1829c0846916]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L162
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_numericVariable_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L163
.L162:
    push qword [rbp-88]
    lea rax, [jlso_efee9b0a1e491e241336]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L164
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_GDInstructionOperands__s_unquote_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getOrDefault_2__hSO ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp-104]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L166
    xor eax, eax
    jmp .L167
.L166:
    push qword [rbp-104]
    call f_Double__s_parseDouble_1__hS ; jsig I>I
    add rsp, 8
.L167:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L168
.L164:
    push qword [rbp-88]
    lea rax, [jlso_4afe23eea61158605a86]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L170
    push qword [rbp-88]
    lea rax, [jlso_31e0a316e61a55c20b4b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L169
.L170:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_SceneWindowWidth_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L171
.L169:
    push qword [rbp-88]
    lea rax, [jlso_733b4956e031273e9e33]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L173
    push qword [rbp-88]
    lea rax, [jlso_c6889b61ce683ddf2aa3]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L173
    push qword [rbp-88]
    lea rax, [jlso_2096625e824e90434eb1]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L172
.L173:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_SceneWindowHeight_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L174
.L172:
    push qword [rbp-88]
    lea rax, [jlso_34ab6286bad34205122d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L176
    push qword [rbp-88]
    lea rax, [jlso_2a614b32f849cbe477c5]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L175
.L176:
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_SceneWindowWidth_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4611686018427387904 ; 2.0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-96], rax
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
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_cameraLayer_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L178
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L178:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push 1
    call f_jm_projectedOrigin_2__hSZ__xString_boolean ; jsig III>I
    add rsp, 24
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-96]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_MouseX_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-96]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jm_cameraZoom_1__hS__xString ; jsig II>I
    add rsp, 16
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L179
.L175:
    push qword [rbp-88]
    lea rax, [jlso_75e31e1ea4aedc8eead9]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L181
    push qword [rbp-88]
    lea rax, [jlso_05311d2850d1849a0aff]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L180
.L181:
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_SceneWindowHeight_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4611686018427387904 ; 2.0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L182
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L182:
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_cameraLayer_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L183
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L183:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push 0
    call f_jm_projectedOrigin_2__hSZ__xString_boolean ; jsig III>I
    add rsp, 24
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-96]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_MouseY_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-96]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jm_cameraZoom_1__hS__xString ; jsig II>I
    add rsp, 16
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L184
.L180:
    push qword [rbp-88]
    lea rax, [jlso_789f364fc0af60f10035]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L186
    push qword [rbp-88]
    lea rax, [jlso_3b910f043fdddcaff783]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L185
.L186:
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L187
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L187:
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L188
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L188:
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L189
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L189:
    push qword [rbp-8]
    lea rax, [jlso_789f364fc0af60f10035]
    shr rax, 3
    push rax
    push qword [rbp-64]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L190
    push qword [rbp-104]
    push qword [rbp-112]
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    jmp .L191
.L190:
    push qword [rbp-104]
    push qword [rbp-112]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
.L191:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L192
.L185:
    push qword [rbp-88]
    lea rax, [jlso_89472dfe39b567e06e25]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L193
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L194
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L194:
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L195
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L195:
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-104]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L196
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L196:
    push qword [rbp-8]
    mov rax, [rbp-112]
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-112]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L197
.L193:
    push qword [rbp-88]
    lea rax, [jlso_9205ba336f9c6848652b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L198
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L199
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L199:
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L200
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L200:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-104]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L201
.L198:
    push qword [rbp-88]
    lea rax, [jlso_a113c2c64b4e86a1ff88]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L203
    push qword [rbp-88]
    lea rax, [jlso_0495c3c5cb6cfdab43d2]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L202
.L203:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push 1
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_pinchCenter_2__hZS__xboolean_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L204
.L202:
    push qword [rbp-88]
    lea rax, [jlso_fcba79029676fa6c5076]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L206
    push qword [rbp-88]
    lea rax, [jlso_de11bd906a8a2fa68010]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L205
.L206:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_pinchCenter_2__hZS__xboolean_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L207
.L205:
    push qword [rbp-88]
    lea rax, [jlso_cc72c012cc9e8244f0fb]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L209
    push qword [rbp-88]
    lea rax, [jlso_51d4bc754250ec4b09cd]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L208
.L209:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_startedTouches_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L210
.L208:
    push qword [rbp-88]
    lea rax, [jlso_28850fc10f29f579b9fd]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L212
    push qword [rbp-88]
    lea rax, [jlso_54c1356b873145b4186e]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L211
.L212:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_startedId_1__hI__xint ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L213
.L211:
    push qword [rbp-88]
    lea rax, [jlso_69244bab47422a99a9ae]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L215
    push qword [rbp-88]
    lea rax, [jlso_265e4246b3d9921e1cf9]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L214
.L215:
    mov rax, [rbp-72]
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-96]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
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
.L217:
    cmp qword [rbp-112], 0
    jge .L219
    jmp .L218
.L219:
    push qword [rbp-104]
    lea rax, [rbp-96]
    push rax
    push qword [rbp-96]
    push 0
    push qword [rbp-112]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L220
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L220:
    lea rax, [rbp-112]
    push rax
    push qword [rbp-96]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L221
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L221:
    jmp .L217
.L218:
    push qword [rbp+24]
    push qword [rbp-96]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-120], rax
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-120]
    lea rax, [jlso_69244bab47422a99a9ae]
    shr rax, 3
    push rax
    push qword [rbp-64]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_touchCoordinate_2__hIZ__xint_boolean ; jsig III>I
    add rsp, 24
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L223
.L214:
    push qword [rbp-88]
    lea rax, [jlso_0ec8b6e49d54125ed316]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L224
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
.L225:
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Double__s_parseDouble_1__hS ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    cmp qword [g_jexc], 0
    je .L227
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    jmp .L226
.L227:
    push qword [rbp-8]
    push qword [rbp-104]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L226
    jmp .L225
.L226:
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L228
    push jcid_NumberFormatException
    call f_jr_catch ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L228
    call f_jr_excTake ; jsig >I
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-112], rax
    cmp qword [g_jexc], 0
    je .L229
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L229:
    push qword [rbp-8]
    push qword [rbp-112]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L228:
    cmp qword [g_jexc], 0
    je .L230
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L230:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_sqrt_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L231
.L224:
    push qword [rbp-88]
    lea rax, [jlso_3ee319c761d6bf5ca42e]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L232
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_sqrt_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L233
.L232:
    push qword [rbp-88]
    lea rax, [jlso_34d5cde7cc1f876e43c5]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L234
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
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
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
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
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-104]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L237
    jne .L237
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L238
.L237:
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-104]
    call f_jr_fmod ; jsig DD>D
    add rsp, 16
.L238:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L239
.L234:
    push qword [rbp-88]
    lea rax, [jlso_c1fcdee7b59de4ef1aac]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L240
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L241
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L241:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_pow_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L242
.L240:
    push qword [rbp-88]
    lea rax, [jlso_1f4126d954d4dbc7e20a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L243
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_floor_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L244
.L243:
    push qword [rbp-88]
    lea rax, [jlso_af7d9beedfb0090a479e]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L246
    push qword [rbp-88]
    lea rax, [jlso_146278f497963ad43c6b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L246
    push qword [rbp-88]
    lea rax, [jlso_cab4107ea32c6f2e0657]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L246
    push qword [rbp-88]
    lea rax, [jlso_3b7f1b59407b275754e4]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L246
    push qword [rbp-88]
    lea rax, [jlso_446b825e3a6a7a31c19d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L246
    push qword [rbp-88]
    lea rax, [jlso_ece8a8bed1496a0a4563]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L246
    push qword [rbp-88]
    lea rax, [jlso_79ed8b5db29b81599e3f]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L246
    push qword [rbp-88]
    lea rax, [jlso_4472438e14fb179828c6]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L245
.L246:
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L247
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L247:
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L248
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L248:
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L249
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L249:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-104]
    push qword [rbp-112]
    call f_jm_channel_3__hSII__xString_int_int ; jsig IIII>I
    add rsp, 32
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L250
.L245:
    push qword [rbp-88]
    lea rax, [jlso_11bbec9f23f28318ce12]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L251
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L252
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L252:
    mov rax, 10
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_pow_2 ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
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
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-104]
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
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_floor_1 ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-104]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L254
.L251:
    push qword [rbp-88]
    lea rax, [jlso_c32332d3a76b3c07f3cd]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L255
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    mov rax, 4602678819172646912 ; 0.5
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L256
.L255:
    push qword [rbp-88]
    lea rax, [jlso_43091206eaa9c2ce0dbb]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L257
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L258
.L257:
    push qword [rbp-88]
    lea rax, [jlso_e21d74d548ed28034459]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L260
    push qword [rbp-88]
    lea rax, [jlso_06276ef191cad895a236]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L260
    push qword [rbp-88]
    lea rax, [jlso_1d4b6d9ce8ae4a143f64]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L260
    push qword [rbp-88]
    lea rax, [jlso_4cc7303f600adf5c5268]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L259
.L260:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    push qword [rbp-64]
    lea rax, [jlso_1e160201945908b45576]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_groupCenter_2__hSZ__xString_boolean__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L261
.L259:
    push qword [rbp-88]
    lea rax, [jlso_a3d2d6ee90ac36dc40cd]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L263
    push qword [rbp-88]
    lea rax, [jlso_6d11d9b412263b388640]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L263
    push qword [rbp-88]
    lea rax, [jlso_b49e62cf8304e8d85d5c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L263
    push qword [rbp-88]
    lea rax, [jlso_90299aa4a78c5c426e9a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L262
.L263:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-64]
    push qword [rbp-64]
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_lastIndexOf_1__hS ; jsig II>I
    add rsp, 16
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_99cb2c482234520f49e0]
    shr rax, 3
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jm_replace_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_GDInstructionOperands__s_cardNumber_2__hDS__xdouble_String ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L264
.L262:
    push qword [rbp-88]
    lea rax, [jlso_1e659c50a26d642e2d3e]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L266
    push qword [rbp-88]
    lea rax, [jlso_b6716ca818c142730782]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L265
.L266:
    push qword [rbp-8]
    call f_GDInstructionOperands__sget_RANKS_PER_SUIT ; jsig >I
    push rax
    call f_GDInstructionOperands__sget_SUITS ; jsig >I
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L267
.L265:
    push qword [rbp-88]
    lea rax, [jlso_906a398eae31a2b90f84]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L269
    push qword [rbp-88]
    lea rax, [jlso_8b835c7db2810bec75c8]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L268
.L269:
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L270
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L270:
    cmp qword [rbp-104], 0
    jge .L271
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L271:
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-104]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_rectangleObjects_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L272
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L272:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L273
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L274
.L273:
    cmp qword [g_jexc], 0
    je .L275
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L275:
.L274:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sourceLayer_1__hO ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L276
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L276:
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_rectangleObjects_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L277
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L277:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L278
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L279
.L278:
    cmp qword [g_jexc], 0
    je .L280
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L280:
.L279:
    push qword [rbp-8]
    push qword [rbp-112]
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sourceLayer_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_distanceToClosestEdge_2__hOO ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L281
.L268:
    push qword [rbp-88]
    lea rax, [jlso_6ad18c2bc964e902b2e3]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L283
    push qword [rbp-88]
    lea rax, [jlso_ac2c2936d9093996322b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L282
.L283:
    push qword [rbp-8]
    call f_GDInstructionOperands__sget_RANKS_PER_SUIT ; jsig >I
    sub rax, 1
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L284
.L282:
    push qword [rbp-88]
    lea rax, [jlso_16c685e8a9baf56fc430]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L286
    push qword [rbp-88]
    lea rax, [jlso_6f9236f4a4bdb6257a9c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L286
    push qword [rbp-88]
    lea rax, [jlso_819dd6f40336fab6aae3]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L286
    push qword [rbp-88]
    lea rax, [jlso_d9a778bde31e1ec0f63c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L285
.L286:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_curves__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-64]
    lea rax, [jlso_1e160201945908b45576]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_endpoint_2__hSZ__xString_boolean ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L287
.L285:
    push qword [rbp-88]
    lea rax, [jlso_c5ee0d1310dea1ceb2e2]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L289
    push qword [rbp-88]
    lea rax, [jlso_e17b179e44531f72db0a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L288
.L289:
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L290
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L290:
    cmp qword [rbp-96], 0
    jge .L291
    lea rax, [jlso_5c6e8189595bc794121f]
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
    jz .L292
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L292:
.L291:
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L293
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L293:
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L294
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L294:
    push qword [rbp-8]
    mov rax, [rbp-112]
    push rax
    push qword [rbp-64]
    lea rax, [jlso_1e160201945908b45576]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L295
    push qword [rbp-104]
    call f_Math__s_cos_1 ; jsig I>I
    add rsp, 8
    jmp .L296
.L295:
    push qword [rbp-104]
    call f_Math__s_sin_1 ; jsig I>I
    add rsp, 8
.L296:
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L297
.L288:
    push qword [rbp-88]
    lea rax, [jlso_d19d768a7d873e2a9f4a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L299
    push qword [rbp-88]
    lea rax, [jlso_bd5e84997f6d44b8fae9]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L298
.L299:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_choose_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_parseChoice_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L300
.L298:
    push qword [rbp-88]
    lea rax, [jlso_2a812b0df7264b5e3d83]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L301
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L302
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L302:
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L303
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L303:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-104]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_RandomWithStep_3__hIII__xint_int_int ; jsig IIII>I
    add rsp, 32
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L304
.L301:
    push qword [rbp-88]
    lea rax, [jlso_1716f7c11c4089ab269f]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L306
    push qword [rbp-88]
    lea rax, [jlso_07c0ed8b4c2daa50ede7]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L305
.L306:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_noise__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_seed_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L307
.L305:
    push qword [rbp-88]
    lea rax, [jlso_5e3843ac74332b376488]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L309
    push qword [rbp-88]
    lea rax, [jlso_6d08f8235e7a083ec622]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L308
.L309:
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L310
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L310:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_noise2d_3__hSDD__xString_double_double ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L311
.L308:
    push qword [rbp-88]
    lea rax, [jlso_e6625516e1137aef8394]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L313
    push qword [rbp-88]
    lea rax, [jlso_fd2ffb36c1a209301d03]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L312
.L313:
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L314
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L314:
    push qword [rbp-72]
    push 0
    push qword [rbp-104]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L315
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L315:
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-112]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L316
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L316:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-120]
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-112]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-104]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_noise2d_3__hSDD__xString_double_double ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L317
.L312:
    push qword [rbp-88]
    lea rax, [jlso_08cd7b829cb263684020]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L319
    push qword [rbp-88]
    lea rax, [jlso_d52f2d4af1dd7be64e97]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L318
.L319:
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    push 5
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L320
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L320:
    push qword [rbp-72]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L321
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L321:
    mov rax, 4
    mov [rbp-120], rax
    mov rax, 1
    mov [rbp-128], rax
.L322:
    cmp qword [rbp-128], 0
    jnz .L324
    mov rax, [rbp-120]
    sub rax, 1
    movsxd rax, eax
    mov [rbp-120], rax
.L324:
    mov qword [rbp-128], 0
    cmp qword [rbp-120], 0
    jge .L325
    jmp .L323
.L325:
    push qword [rbp-72]
    push 0
    push qword [rbp-112]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-136], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L326
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L326:
    push qword [rbp-104]
    push qword [rbp-120]
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-136]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-112]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L327
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L327:
    mov rax, [rbp-136]
    mov [rbp-112], rax
    jmp .L322
.L323:
    push qword [rbp-8]
    push qword [rbp-104]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-104]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L329
    jne .L329
    mov eax, 1
    jmp .L330
.L329:
    xor eax, eax
.L330:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L328
    push qword [rbp-8]
    push qword [rbp-104]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L331
.L328:
    cmp qword [g_jexc], 0
    je .L332
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L332:
.L331:
    push qword [rbp-8]
    push qword [rbp-104]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-104]
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-104]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp-104]
    push 4
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-104]
    push 3
    call f_jr_aget ; jsig II>I
    add rsp, 16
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
    push qword [rbp-104]
    push 2
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-104]
    push 1
    call f_jr_aget ; jsig II>I
    add rsp, 16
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
    divsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L333
.L318:
    push qword [rbp-88]
    lea rax, [jlso_792e748aff9d325ba6df]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L334
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_RandomFloat_1__hD__xdouble ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L335
.L334:
    push qword [rbp-88]
    lea rax, [jlso_28e7555914a5b21fd9f5]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L336
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L337
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L337:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_RandomFloatInRange_2__hDD__xdouble_double ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L338
.L336:
    push qword [rbp-88]
    lea rax, [jlso_41f0c6de94f7a099ab14]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L339
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L340
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L340:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_RandomInRange_2__hII__xint_int ; jsig III>I
    add rsp, 24
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L341
.L339:
    push qword [rbp-88]
    lea rax, [jlso_a998b235261d20db0613]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L342
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Random_1__hI__xint ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L343
.L342:
    push qword [rbp-88]
    lea rax, [jlso_7f9f2fbb0f7a02b4f805]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L345
    push qword [rbp-88]
    lea rax, [jlso_75f0c3029a9758240a5f]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L344
.L345:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_dialogue__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_optionCount_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L346
.L344:
    push qword [rbp-88]
    lea rax, [jlso_bf6ae3b3e5e1fe36c69a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L347
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L348
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L348:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 4645040803167600640 ; 360.0
    push rax
    call f_Math__s_IEEEremainder_2__hDD ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L349
.L347:
    push qword [rbp-88]
    lea rax, [jlso_7f298bca1179c37dab08]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L350
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_exp_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L351
.L350:
    push qword [rbp-88]
    lea rax, [jlso_60481fd98cea1fed03a0]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L352
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L353
.L352:
    push qword [rbp-88]
    lea rax, [jlso_f78180cbff7f7eca4a43]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L355
    push qword [rbp-88]
    lea rax, [jlso_8ee4122e926171e39bb9]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L355
    push qword [rbp-88]
    lea rax, [jlso_78662d263b415af157d6]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L355
    push qword [rbp-88]
    lea rax, [jlso_753b42e331e72993ea81]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L354
.L355:
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_relativePointer__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_MouseX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_MouseY_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_hover_2__hII__xint_int ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L356
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L356:
    push qword [rbp-8]
    push qword [rbp-64]
    lea rax, [jlso_901f65c4440a8f759919]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L357
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_relativePointer__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_dx__of_org_dallbinary_dgame_dcanvas_dGDRelativePointer ; jsig I>I
    add rsp, 8
    jmp .L358
.L357:
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_relativePointer__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_dy__of_org_dallbinary_dgame_dcanvas_dGDRelativePointer ; jsig I>I
    add rsp, 8
.L358:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L359
.L354:
    push qword [rbp-88]
    lea rax, [jlso_46b5314f000382b35662]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L361
    push qword [rbp-88]
    lea rax, [jlso_f9d422fab5d066be5d25]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L360
.L361:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_relativePointer__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_touchSpeed__of_org_dallbinary_dgame_dcanvas_dGDRelativePointer ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L362
.L360:
    push qword [rbp-88]
    lea rax, [jlso_3129ccdbc88449e5bc94]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L364
    push qword [rbp-88]
    lea rax, [jlso_f8d6ae3093cac3ad8cf7]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L364
    push qword [rbp-88]
    lea rax, [jlso_bee8e7c9283e286f86a6]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L364
    push qword [rbp-88]
    lea rax, [jlso_4a8a7d503e2d5cc6d4c4]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L363
.L364:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    lea rax, [jlso_69244bab47422a99a9ae]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_touchCoordinate_2__hIZ__xint_boolean ; jsig III>I
    add rsp, 24
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L365
.L363:
    push qword [rbp-88]
    lea rax, [jlso_d93ee5b3ca79b4665b99]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L366
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L367
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L367:
    push qword [rbp-8]
    lea rax, [jlso_1e160201945908b45576]
    shr rax, 3
    push rax
    push qword [rbp-96]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L368
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_cameraPitch__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 360
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_IEEEremainder_2__hDD ; jsig II>I
    add rsp, 16
    btc rax, 63
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L369
.L368:
    cmp qword [g_jexc], 0
    je .L370
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L370:
.L369:
    push qword [rbp-8]
    lea rax, [jlso_99a22ff80e15a8ca12e3]
    shr rax, 3
    push rax
    push qword [rbp-96]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L371
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_cameraYaw__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 360
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_IEEEremainder_2__hDD ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L372
.L371:
    cmp qword [g_jexc], 0
    je .L373
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L373:
.L372:
    lea rax, [jlso_a623ab8e2f418e8c5409]
    shr rax, 3
    push rax
    push qword [rbp-96]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_UnsupportedOperationException__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L374
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L374:
    jmp .L375
.L366:
    push qword [rbp-88]
    lea rax, [jlso_358d24b8d7bc5ba72417]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L376
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_timerSeconds_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L377
.L376:
    push qword [rbp-88]
    lea rax, [jlso_8ceb6745ff73d770d8b6]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L379
    push qword [rbp-88]
    lea rax, [jlso_da4a72cc4c0eda50895b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L378
.L379:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_intersectionX__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L380
.L378:
    push qword [rbp-88]
    lea rax, [jlso_1bc0d61d8988253301d0]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L382
    push qword [rbp-88]
    lea rax, [jlso_98dd45aee641e87b7e4a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L381
.L382:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_intersectionY__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L383
.L381:
    push qword [rbp-88]
    lea rax, [jlso_355d8e05a385c47a6dd2]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L385
    push qword [rbp-88]
    lea rax, [jlso_7c6da0a512cd2723a26b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L384
.L385:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstruction__s_tintColor_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_Hsl__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_hue__of_org_dallbinary_dgame_dcanvas_dGDRecolorizer_iHsl ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 360
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L386
.L384:
    push qword [rbp-88]
    lea rax, [jlso_7f829e1987430a5e654c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L388
    push qword [rbp-88]
    lea rax, [jlso_55effc22e8f645266966]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L387
.L388:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstruction__s_tintColor_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_Hsl__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_saturation__of_org_dallbinary_dgame_dcanvas_dGDRecolorizer_iHsl ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 100
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L389
.L387:
    push qword [rbp-88]
    lea rax, [jlso_02ee5e48c1a444d1d3cf]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L391
    push qword [rbp-88]
    lea rax, [jlso_6ddcd7207d5d34a2a6bf]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L390
.L391:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstruction__s_tintColor_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_Hsl__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_lightness__of_org_dallbinary_dgame_dcanvas_dGDRecolorizer_iHsl ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 100
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L392
.L390:
    push qword [rbp-88]
    lea rax, [jlso_63c879599e86fe633bd0]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L394
    push qword [rbp-88]
    lea rax, [jlso_39b47733037242f7f236]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L393
.L394:
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L395
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L395:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L396
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L397
.L396:
    cmp qword [g_jexc], 0
    je .L398
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L398:
.L397:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sourceLayer_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_GDLinkedGrid__sget_DISTANCE ; jsig >I
    push rax
    call f_jm_numericVariable_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L399
.L393:
    push qword [rbp-88]
    lea rax, [jlso_2f50f7653f5c332c0c0a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L401
    push qword [rbp-88]
    lea rax, [jlso_21ab7e3632114ffeb4bb]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L400
.L401:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_frameRate_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L402
.L400:
    push qword [rbp-88]
    lea rax, [jlso_aa03d2868b80b2408b4c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L403
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_TimeDelta_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L404
.L403:
    push qword [rbp-88]
    lea rax, [jlso_919ae0e18672d8abe156]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L406
    push qword [rbp-88]
    lea rax, [jlso_a029e98860c148650e94]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L405
.L406:
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    lea rax, [jlso_919ae0e18672d8abe156]
    shr rax, 3
    push rax
    push qword [rbp-64]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L407
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_game ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_soundChannels__of_org_dallbinary_dgame_dcanvas_dGDGlobals ; jsig I>I
    add rsp, 8
    jmp .L408
.L407:
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_game ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_musicChannels__of_org_dallbinary_dgame_dcanvas_dGDGlobals ; jsig I>I
    add rsp, 8
.L408:
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hO ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L409
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L409:
    push qword [rbp-8]
    cmp qword [rbp-104], 0
    jne .L410
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L411
.L410:
    push qword [rbp-104]
    call f_jgetf_volume__of_org_dallbinary_dgame_dcanvas_dGDGlobals_iChannel ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-104]
    call f_jgetf_volumeFraction__of_org_dallbinary_dgame_dcanvas_dGDGlobals_iChannel ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
.L411:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L412
.L405:
    push qword [rbp-88]
    lea rax, [jlso_355b35cb0ad0064817da]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L413
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_game ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_musicChannels__of_org_dallbinary_dgame_dcanvas_dGDGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hO ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L414
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L414:
    push qword [rbp-8]
    cmp qword [rbp-96], 0
    jne .L415
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L416
.L415:
    push qword [rbp-96]
    call f_jgetf_player__of_org_dallbinary_dgame_dcanvas_dGDGlobals_iChannel ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getMediaTime_0 ; jsig I>I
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
.L416:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L417
.L413:
    push qword [rbp-88]
    lea rax, [jlso_1abe354d2d2b89bee036]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L418
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sceneTime_0 ; jsig I>I
    add rsp, 8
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
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L419
.L418:
    push qword [rbp-88]
    lea rax, [jlso_e8391cbb38a5b79645b4]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L420
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_timeScale__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L421
.L420:
    push qword [rbp-88]
    lea rax, [jlso_ae662a7fde8a07496318]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L422
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_layerTimeScale__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getOrDefault_2__hSO ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L423
.L422:
    push qword [rbp-88]
    lea rax, [jlso_2ca765ab9d7bee797110]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L424
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_Time_1__hS__xString ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L425
.L424:
    push qword [rbp-88]
    lea rax, [jlso_85544988e3df8f638fbf]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L426
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_cameraLayer_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_cameraZoom_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L427
.L426:
    push qword [rbp-88]
    lea rax, [jlso_45ecaec7f3b5d18df718]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L429
    push qword [rbp-88]
    lea rax, [jlso_7ebab323847449ce176a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L428
.L429:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_cameraLayer_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_cameraLeft_1__hS__xString ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_SceneWindowWidth_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4611686018427387904 ; 2.0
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L430
.L428:
    push qword [rbp-88]
    lea rax, [jlso_7d14c9cdd47d8f5643ca]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L432
    push qword [rbp-88]
    lea rax, [jlso_cd30e85bffd30acb836b]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L431
.L432:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_cameraLayer_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_cameraTop_1__hS__xString ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_SceneWindowHeight_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4611686018427387904 ; 2.0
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L433
.L431:
    push qword [rbp-88]
    lea rax, [jlso_c1c062d1d85a668964d7]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L435
    push qword [rbp-88]
    lea rax, [jlso_92cb46c4019ac1a849d7]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L435
    push qword [rbp-88]
    lea rax, [jlso_a5c942443953d5b41ecc]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L434
.L435:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_cameraAngles__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_cameraLayer_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push rax
    xor eax, eax
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getOrDefault_2__hSO ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L436
.L434:
    push qword [rbp-88]
    lea rax, [jlso_f9e6e260380ddd5ad9e8]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L437
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_cameraLayer_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_cameraLeft_1__hS__xString ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L438
.L437:
    push qword [rbp-88]
    lea rax, [jlso_c261cb9cffedff0df6a0]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L439
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_cameraLayer_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_cameraTop_1__hS__xString ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L440
.L439:
    push qword [rbp-88]
    lea rax, [jlso_251844027fe919023cf9]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L441
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_cameraLayer_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_cameraLeft_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_SceneWindowWidth_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L442
.L441:
    push qword [rbp-88]
    lea rax, [jlso_be01708a5bc22693a398]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L443
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_cameraLayer_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_cameraTop_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_util ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_SceneWindowHeight_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L444
.L443:
    push qword [rbp-88]
    lea rax, [jlso_1b2c151f52cd2570a016]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L446
    push qword [rbp-88]
    lea rax, [jlso_175e5cb1dd58129adcb9]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L445
.L446:
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L447
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L447:
    cmp qword [rbp-96], 0
    jge .L448
    push qword [rbp-8]
    mov rax, -1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L448:
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L449
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L449:
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-104]
    call f_jm_scope_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-104]
    call f_jm_get_2__hOS ; jsig III>I
    add rsp, 24
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-128], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L450
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L450:
    push qword [rbp-8]
    push qword [rbp-120]
    call f_Object__m_getClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isArray_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L451
    push qword [rbp-8]
    mov rax, -1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L452
.L451:
    cmp qword [g_jexc], 0
    je .L453
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L453:
.L452:
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-136], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L454
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L454:
    call f_jr_lmark ; jsig >I
    mov [rbp-144], rax
    xor eax, eax
    mov [rbp-152], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-160], rax
    mov rax, 1
    mov [rbp-168], rax
.L455:
    push qword [rbp-160]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-168], 0
    jnz .L457
    mov rax, [rbp-152]
    add rax, 1
    movsxd rax, eax
    mov [rbp-152], rax
.L457:
    mov qword [rbp-168], 0
    push qword [rbp-8]
    mov rax, [rbp-152]
    push rax
    push qword [rbp-120]
    call f_Array__s_getLength_1__hO__xAny ; jsig I>I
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
    jnz .L458
    jmp .L456
.L458:
    call f_jr_lmark ; jsig >I
    mov [rbp-176], rax
    push qword [rbp-120]
    push qword [rbp-152]
    call f_Array__s_get_2__hOI__xAny_int ; jsig II>I
    add rsp, 16
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L459
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L459:
    push qword [rbp-8]
    push qword [rbp-184]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Number
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L461
    push qword [rbp-184]
    call f_jcast_Number ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_doubleValue_0 ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-136]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L461
    jne .L461
    mov eax, 1
    jmp .L462
.L461:
    xor eax, eax
.L462:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L460
    push qword [rbp-8]
    mov rax, [rbp-152]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L463
.L460:
    cmp qword [g_jexc], 0
    je .L464
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L464:
.L463:
    push qword [rbp-176]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L455
.L456:
    push qword [rbp-144]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L465
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L465:
    push qword [rbp-8]
    mov rax, -1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L466
.L445:
    push qword [rbp-88]
    lea rax, [jlso_837c231ae3ac34613df4]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L468
    push qword [rbp-88]
    lea rax, [jlso_8b6cc696fb936c86f7c5]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L468
    push qword [rbp-88]
    lea rax, [jlso_4981fd73a16991cc10c2]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L468
    push qword [rbp-88]
    lea rax, [jlso_99eb9f54c2f5b66a25a1]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L468
    push qword [rbp-88]
    lea rax, [jlso_3eb2a2c25b82a268044c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L467
.L468:
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L469
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L469:
    cmp qword [rbp-96], 0
    jge .L470
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L470:
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L471
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L471:
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-128], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L472
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L472:
    push qword [rbp-8]
    push qword [rbp-120]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L473
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L474
.L473:
    cmp qword [g_jexc], 0
    je .L475
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L475:
.L474:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_scene ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_e4884797b58f7d847f45]
    shr rax, 3
    push rax
    push qword [rbp-104]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_270628ab0d80ee428b35]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-120]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-64]
    lea rax, [jlso_ec4287c4ba7c37a2a492]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L476
    lea rax, [jlso_392fa1aa407d157ed413]
    shr rax, 3
    jmp .L477
.L476:
    lea rax, [jlso_9423149b66294720796c]
    shr rax, 3
.L477:
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_numericVariable_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L478
.L467:
    push qword [rbp-88]
    lea rax, [jlso_4081d0498e29a1bfad25]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L479
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jm_countInstances_2__hSZ__xString_boolean ; jsig III>I
    add rsp, 24
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L480
.L479:
    push qword [rbp-88]
    lea rax, [jlso_d6d46f432c47d2b0b55f]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L481
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jm_countInstances_2__hSZ__xString_boolean ; jsig III>I
    add rsp, 24
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L482
.L481:
    push qword [rbp-88]
    lea rax, [jlso_8134cd06d8401a227f43]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L483
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_scope_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-72]
    lea rax, [jlso_acd4c065f9f3b51182e3]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L484
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_structurePath_1__hS__xString ; jsig II>I
    add rsp, 16
    jmp .L485
.L484:
    push qword [rbp-72]
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
.L485:
    push rax
    call f_jm_count_2__hOS ; jsig III>I
    add rsp, 24
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L486
.L483:
    push qword [rbp-88]
    lea rax, [jlso_cc607ff5dc7e523f44e6]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L487
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_game ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_count_2__hOS ; jsig III>I
    add rsp, 24
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L488
.L487:
    push qword [rbp-64]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L489
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L489:
    cmp qword [rbp-96], 0
    jle .L490
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
    push qword [rbp-64]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L491
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L491:
    push qword [rbp-64]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L492
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L492:
    xor eax, eax
    mov [rbp-128], rax
    push qword [rbp-128]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-136], rax
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selection ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L494
    push qword [rbp-112]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selection ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_name__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L494
    mov eax, 1
    jmp .L495
.L494:
    xor eax, eax
.L495:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L493
    push qword [rbp-136]
    lea rax, [rbp-128]
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selection ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L496
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L496:
    jmp .L497
.L493:
    cmp qword [g_jexc], 0
    je .L498
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L499
.L498:
    push qword [rbp+24]
    push qword [rbp-112]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L500
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L500:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L501
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L502
.L501:
    cmp qword [g_jexc], 0
    je .L503
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L503:
.L502:
    push qword [rbp-136]
    lea rax, [rbp-128]
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sourceLayer_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L504
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L504:
.L499:
.L497:
    push qword [rbp-120]
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-144], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L505
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L505:
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_dialogueBox__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L506
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_3c879d48c5450c84e291]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L507
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_dialogueBox__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_lineCount_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L508
.L507:
    cmp qword [g_jexc], 0
    je .L509
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L509:
.L508:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_517f3e6f5a61dfd23560]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L510
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_dialogueBox__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_lineIndex_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L511
.L510:
    cmp qword [g_jexc], 0
    je .L512
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L512:
.L511:
    jmp .L513
.L506:
    cmp qword [g_jexc], 0
    je .L514
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L514:
.L513:
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_weaponHud__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_GDWeaponHud__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L516
    push qword [rbp-120]
    lea rax, [jlso_8a9b55c85c606c2160f4]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L516
    mov eax, 1
    jmp .L517
.L516:
    xor eax, eax
.L517:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L515
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_weaponHud__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_selected_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L518
.L515:
    cmp qword [g_jexc], 0
    je .L519
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L519:
.L518:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_47e7a981a5bc86c94024]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L520
    call f_jr_lmark ; jsig >I
    mov [rbp-152], rax
    push qword [rbp-120]
    lea rax, [jlso_47e7a981a5bc86c94024]
    shr rax, 3
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_term_1__hS__xString ; jsig I>I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L521
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L521:
    push qword [rbp-8]
    push qword [rbp-160]
    lea rax, [jlso_7b0daf93a240622db706]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L522
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_85c409e70cad996a61d5]
    shr rax, 3
    push rax
    call f_jm_numericVariable_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    lea rax, [jlso_12dbb77463f8b56a1d24]
    shr rax, 3
    push rax
    call f_jm_readObjectTimer_2__hOS__xGDGameLayer_String ; jsig III>I
    add rsp, 24
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L523
.L522:
    cmp qword [g_jexc], 0
    je .L524
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L524:
.L523:
    push qword [rbp-8]
    push qword [rbp-160]
    lea rax, [jlso_ecbe3e1e69db25cd4b86]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L528
    push qword [rbp-160]
    lea rax, [jlso_46e06b0d715566ededd6]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L528
    push qword [rbp-160]
    lea rax, [jlso_6cbe2cb7db547411538b]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L528
    push qword [rbp-160]
    lea rax, [jlso_1cf196b3eea11216fa98]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L526
.L528:
    mov eax, 1
    jmp .L527
.L526:
    xor eax, eax
.L527:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L525
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_581d083e333e46c7aa43]
    shr rax, 3
    push rax
    push qword [rbp-160]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_numericVariable_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L529
.L525:
    cmp qword [g_jexc], 0
    je .L530
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L530:
.L529:
    push qword [rbp-152]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L531
.L520:
    cmp qword [g_jexc], 0
    je .L532
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L532:
.L531:
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_upgradePicker__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_GDUpgradePicker__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L533
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_7769e6a6fb79aa8255c2]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L537
    push qword [rbp-120]
    lea rax, [jlso_079e81501883da7d1a3c]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L535
.L537:
    mov eax, 1
    jmp .L536
.L535:
    xor eax, eax
.L536:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L534
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_upgradePicker__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_rerolls__of_org_dallbinary_dgame_dcanvas_dGDUpgradePicker ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L538
.L534:
    cmp qword [g_jexc], 0
    je .L539
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L539:
.L538:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_287fd9c6fe17a0428944]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L543
    push qword [rbp-120]
    lea rax, [jlso_0b9f7f71ef6f8efcb97c]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L541
.L543:
    mov eax, 1
    jmp .L542
.L541:
    xor eax, eax
.L542:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L540
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_upgradePicker__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_count_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L544
.L540:
    cmp qword [g_jexc], 0
    je .L545
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L545:
.L544:
    jmp .L546
.L533:
    cmp qword [g_jexc], 0
    je .L547
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L547:
.L546:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_5e7aaa5e144ca9a89adc]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L548
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-128]
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jm_behaviorValue_3__hOSS__xGDGameLayer_String_String ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L549
.L548:
    cmp qword [g_jexc], 0
    je .L550
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L550:
.L549:
    push qword [rbp-8]
    cmp qword [rbp-144], 0
    jle .L552
    push qword [rbp-120]
    lea rax, [jlso_d0f755131205d35b7b1a]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L552
    push qword [rbp-72]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L552
    mov eax, 1
    jmp .L553
.L552:
    xor eax, eax
.L553:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L551
    call f_jr_lmark ; jsig >I
    mov [rbp-152], rax
    push qword [rbp-120]
    push 0
    mov rax, [rbp-144]
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L554
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L554:
    push qword [rbp-120]
    mov rax, [rbp-144]
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_term_1__hS__xString ; jsig I>I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-168]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L555
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L555:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-168]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_numericVariable_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L556
.L551:
    cmp qword [g_jexc], 0
    je .L557
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L557:
.L556:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_30ddd317749f755656b4]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L561
    push qword [rbp-120]
    lea rax, [jlso_60e4ba2fb9e5338ef1b9]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L559
.L561:
    mov eax, 1
    jmp .L560
.L559:
    xor eax, eax
.L560:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L558
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_tweens__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sceneTime_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_progress_3__hOSL__xGDGameLayer_String_long ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L562
.L558:
    cmp qword [g_jexc], 0
    je .L563
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L563:
.L562:
    push qword [rbp-8]
    lea rax, [jlso_79864ffe5ae3ab5fb599]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L567
    lea rax, [jlso_6179eb81b4af696e52c4]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L567
    lea rax, [jlso_9069b3c9eeb7b9865dce]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L565
.L567:
    mov eax, 1
    jmp .L566
.L565:
    xor eax, eax
.L566:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L564
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    lea rax, [jlso_6179eb81b4af696e52c4]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jm_joystick_2__hOZ__xGDGameLayer_boolean ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L568
.L564:
    cmp qword [g_jexc], 0
    je .L569
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L569:
.L568:
    push qword [rbp-8]
    lea rax, [jlso_82bb39792be030fe5a13]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L571
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_SoftJoystickInterface
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L571
    mov eax, 1
    jmp .L572
.L571:
    xor eax, eax
.L572:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L570
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    push 0
    call f_jm_joystick_2__hOZ__xGDGameLayer_boolean ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L573
.L570:
    cmp qword [g_jexc], 0
    je .L574
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L574:
.L573:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_6a5ffbed353bf2fd31fb]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L578
    push qword [rbp-120]
    lea rax, [jlso_53af6cdf2a8bdc38ba98]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L576
.L578:
    mov eax, 1
    jmp .L577
.L576:
    xor eax, eax
.L577:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L575
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_platforms__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jm_maximumSpeed_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L579
.L575:
    cmp qword [g_jexc], 0
    je .L580
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L580:
.L579:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_71267b218ee2881620a0]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L581
    call f_jr_lmark ; jsig >I
    mov [rbp-152], rax
    push qword [rbp-120]
    mov rax, [rbp-144]
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_99cb2c482234520f49e0]
    shr rax, 3
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jm_replace_2__hSS ; jsig III>I
    add rsp, 24
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L582
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L582:
    call f_jr_lmark ; jsig >I
    mov [rbp-168], rax
.L583:
    push qword [rbp-160]
    call f_jr_unnull ; jsig I>I
    add rsp, 8
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L585
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L585:
    push qword [rbp-176]
    lea rax, [jlso_957cf90fc3e49002c6c5]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L586
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_platforms__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jm_gravity_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L587
.L586:
    push qword [rbp-176]
    lea rax, [jlso_3527c54030b5a2839877]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L588
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_platforms__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jm_maxFall_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L589
.L588:
    push qword [rbp-176]
    lea rax, [jlso_cf86c651a2bdb81008aa]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L590
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_platforms__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jm_sustain_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L591
.L590:
    push qword [rbp-176]
    lea rax, [jlso_a735b87a2577ba706b79]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L592
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_platforms__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jm_jumpSpeed_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L592:
.L591:
.L589:
.L587:
    jmp .L584
    jmp .L583
.L584:
    push qword [rbp-168]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-152]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L593
.L581:
    cmp qword [g_jexc], 0
    je .L594
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L594:
.L593:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_07bed93ac8d5a7aaab29]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L595
    call f_jr_lmark ; jsig >I
    mov [rbp-152], rax
    push qword [rbp-120]
    mov rax, [rbp-144]
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_99cb2c482234520f49e0]
    shr rax, 3
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jm_replace_2__hSS ; jsig III>I
    add rsp, 24
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L596
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L596:
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L597
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L597:
    push qword [rbp-8]
    push qword [rbp-160]
    lea rax, [jlso_1b094b9a1ff7ef3e4ee5]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L601
    push qword [rbp-160]
    lea rax, [jlso_70abb13b887a6dd3e2ca]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L599
.L601:
    mov eax, 1
    jmp .L600
.L599:
    xor eax, eax
.L600:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L598
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_platforms__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    push qword [rbp-160]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_evaluateJump_4__hOSDD__xGDGameLayer_String_double_double ; jsig IIIII>I
    add rsp, 40
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L602
.L598:
    cmp qword [g_jexc], 0
    je .L603
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L603:
.L602:
    push qword [rbp-8]
    cmp qword [rbp-168], 0
    jl .L605
    push qword [rbp-160]
    lea rax, [jlso_91576c16bb7f2153fe12]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L607
    push qword [rbp-160]
    lea rax, [jlso_b32fc007d3f247d6e107]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L607
    push qword [rbp-160]
    lea rax, [jlso_4c430298575106dcc53e]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L605
.L607:
    mov eax, 1
    jmp .L606
.L605:
    xor eax, eax
.L606:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L604
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_platforms__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    push qword [rbp-160]
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-168]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-168]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_evaluateJump_4__hOSDD__xGDGameLayer_String_double_double ; jsig IIIII>I
    add rsp, 40
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L608
.L604:
    cmp qword [g_jexc], 0
    je .L609
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L609:
.L608:
    push qword [rbp-152]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L610
.L595:
    cmp qword [g_jexc], 0
    je .L611
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L611:
.L610:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_f54aa123df2fb03f2fd3]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L615
    push qword [rbp-120]
    lea rax, [jlso_2d7144147112cf6e64ff]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L613
.L615:
    mov eax, 1
    jmp .L614
.L613:
    xor eax, eax
.L614:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L612
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_platforms__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jm_horizontalSpeed_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L616
.L612:
    cmp qword [g_jexc], 0
    je .L617
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L617:
.L616:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_2df2e5e94a6f0efb27cc]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L621
    push qword [rbp-120]
    lea rax, [jlso_88df64651d0f2494bc83]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L619
.L621:
    mov eax, 1
    jmp .L620
.L619:
    xor eax, eax
.L620:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L618
    call f_jr_lmark ; jsig >I
    mov [rbp-152], rax
    push qword [rbp-120]
    push qword [rbp-120]
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_99cb2c482234520f49e0]
    shr rax, 3
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jm_replace_2__hSS ; jsig III>I
    add rsp, 24
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L622
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L622:
    push qword [rbp-8]
    push qword [rbp-160]
    lea rax, [jlso_e8391cbb38a5b79645b4]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L623
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_timeScale_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L624
.L623:
    cmp qword [g_jexc], 0
    je .L625
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L625:
.L624:
    push qword [rbp-8]
    push qword [rbp-160]
    lea rax, [jlso_f2c5383d5a4cb74a1a5c]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L627
    push qword [rbp-160]
    lea rax, [jlso_80189bbcdf43c15748ca]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L627
    mov eax, 1
    jmp .L628
.L627:
    xor eax, eax
.L628:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L626
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_jointValue_2__hSI__xString_int ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L629
.L626:
    cmp qword [g_jexc], 0
    je .L630
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L630:
.L629:
    push qword [rbp-8]
    push qword [rbp-160]
    lea rax, [jlso_ba828532992044ec5090]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L631
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jm_mass_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L632
.L631:
    cmp qword [g_jexc], 0
    je .L633
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L633:
.L632:
    push qword [rbp-8]
    push qword [rbp-160]
    lea rax, [jlso_c09fa03ad06411374d14]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L634
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    push 1
    call f_jm_massCenter_2__hOZ__xGDGameLayer_boolean ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L635
.L634:
    cmp qword [g_jexc], 0
    je .L636
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L636:
.L635:
    push qword [rbp-8]
    push qword [rbp-160]
    lea rax, [jlso_7ee051641e66f6da51fb]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L637
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    push 0
    call f_jm_massCenter_2__hOZ__xGDGameLayer_boolean ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L638
.L637:
    cmp qword [g_jexc], 0
    je .L639
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L639:
.L638:
    push qword [rbp-8]
    push qword [rbp-160]
    lea rax, [jlso_72125c7875b152ef759a]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L640
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_ready_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L641
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L642
.L641:
    cmp qword [g_jexc], 0
    je .L643
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L643:
.L642:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    push 0
    call f_jm_velocity_2__hOZ__xGDGameLayer_boolean ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    push 1
    call f_jm_velocity_2__hOZ__xGDGameLayer_boolean ; jsig III>I
    add rsp, 24
    push rax
    call f_Math__s_atan2_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_toDegrees_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L644
.L640:
    cmp qword [g_jexc], 0
    je .L645
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L645:
.L644:
    push qword [rbp-8]
    push qword [rbp-160]
    lea rax, [jlso_ee6c378660d8e3d2500b]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L649
    push qword [rbp-160]
    lea rax, [jlso_a7cdfebe97d4d6728b81]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L647
.L649:
    mov eax, 1
    jmp .L648
.L647:
    xor eax, eax
.L648:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L646
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_ready_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L650
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L651
.L650:
    cmp qword [g_jexc], 0
    je .L652
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L652:
.L651:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    push 1
    call f_jm_velocity_2__hOZ__xGDGameLayer_boolean ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    push 0
    call f_jm_velocity_2__hOZ__xGDGameLayer_boolean ; jsig III>I
    add rsp, 24
    push rax
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L653
.L646:
    cmp qword [g_jexc], 0
    je .L654
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L654:
.L653:
    push qword [rbp-8]
    push qword [rbp-160]
    lea rax, [jlso_4b74261df3dbc3091a70]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L658
    push qword [rbp-160]
    lea rax, [jlso_eae7000b5875fc0b792b]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L656
.L658:
    mov eax, 1
    jmp .L657
.L656:
    xor eax, eax
.L657:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L655
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_ready_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L659
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    push qword [rbp-160]
    lea rax, [jlso_1e160201945908b45576]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_velocity_2__hOZ__xGDGameLayer_boolean ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L660
.L659:
    cmp qword [g_jexc], 0
    je .L661
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L661:
.L660:
    jmp .L662
.L655:
    cmp qword [g_jexc], 0
    je .L663
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L663:
.L662:
    push qword [rbp-152]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L664
.L618:
    cmp qword [g_jexc], 0
    je .L665
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L665:
.L664:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_85455c084335b3624e35]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L669
    push qword [rbp-120]
    lea rax, [jlso_ccde8740359fc7198b92]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L667
.L669:
    mov eax, 1
    jmp .L668
.L667:
    xor eax, eax
.L668:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L666
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_reactionForce_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L670
.L666:
    cmp qword [g_jexc], 0
    je .L671
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L671:
.L670:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_71e02a2fa7b6b07aa2c9]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L672
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_rectanglePath__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-120]
    push qword [rbp-120]
    push 58
    call f_String__m_lastIndexOfChar_1 ; jsig II>I
    add rsp, 16
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_99cb2c482234520f49e0]
    shr rax, 3
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jm_replace_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_value_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L673
.L672:
    cmp qword [g_jexc], 0
    je .L674
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L674:
.L673:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_8dbae96f51a2c1c64783]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L676
    push qword [rbp-120]
    lea rax, [jlso_b6ec81809ed39f6594b7]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L676
    mov eax, 1
    jmp .L677
.L676:
    xor eax, eax
.L677:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L675
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_curves__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jm_angle_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L678
.L675:
    cmp qword [g_jexc], 0
    je .L679
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L679:
.L678:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_8dbae96f51a2c1c64783]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L681
    push qword [rbp-120]
    lea rax, [jlso_03e3ccfb6ffaefbde224]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L681
    mov eax, 1
    jmp .L682
.L681:
    xor eax, eax
.L682:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L680
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_curves__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jm_speed_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L683
.L680:
    cmp qword [g_jexc], 0
    je .L684
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L684:
.L683:
    push qword [rbp-8]
    lea rax, [jlso_bf2b0b98568538275ad9]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L688
    lea rax, [jlso_2ab7783b29295535ac0e]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L686
.L688:
    mov eax, 1
    jmp .L687
.L686:
    xor eax, eax
.L687:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L685
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_topDown__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jm_angle_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L689
.L685:
    cmp qword [g_jexc], 0
    je .L690
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L690:
.L689:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_853fef43b50024e5ae75]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L694
    push qword [rbp-120]
    lea rax, [jlso_f37006b458ec0822a74d]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L692
.L694:
    mov eax, 1
    jmp .L693
.L692:
    xor eax, eax
.L693:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L691
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_field__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_completion_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L695
.L691:
    cmp qword [g_jexc], 0
    je .L696
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L696:
.L695:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_06c608f5ef971e565416]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L697
    call f_jr_lmark ; jsig >I
    mov [rbp-152], rax
    push qword [rbp-120]
    push qword [rbp-120]
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_GDInstructionOperands__s_term_1__hS__xString ; jsig I>I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L698
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L698:
    push qword [rbp-8]
    lea rax, [jlso_7cc2a07d92cdb028ff8e]
    shr rax, 3
    push rax
    push qword [rbp-160]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L699
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_field__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_cellWidth_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L700
.L699:
    cmp qword [g_jexc], 0
    je .L701
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L701:
.L700:
    push qword [rbp-8]
    lea rax, [jlso_b19de7868928671214f8]
    shr rax, 3
    push rax
    push qword [rbp-160]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L702
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_field__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_cellHeight_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L703
.L702:
    cmp qword [g_jexc], 0
    je .L704
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L704:
.L703:
    push qword [rbp-8]
    lea rax, [jlso_107c22a20269cef88f1f]
    shr rax, 3
    push rax
    push qword [rbp-160]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L705
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_field__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_threshold_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L706
.L705:
    cmp qword [g_jexc], 0
    je .L707
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L707:
.L706:
    push qword [rbp-8]
    lea rax, [jlso_2bace78dd51c8f4813f5]
    shr rax, 3
    push rax
    push qword [rbp-160]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L708
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_field__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_columns_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L709
.L708:
    cmp qword [g_jexc], 0
    je .L710
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L710:
.L709:
    push qword [rbp-8]
    lea rax, [jlso_8aff8daff31d0d51f751]
    shr rax, 3
    push rax
    push qword [rbp-160]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L711
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_field__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_rows_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L712
.L711:
    cmp qword [g_jexc], 0
    je .L713
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L713:
.L712:
    push qword [rbp-8]
    lea rax, [jlso_20bce972e6835e01fe56]
    shr rax, 3
    push rax
    push qword [rbp-160]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L717
    lea rax, [jlso_948230284daf129f4e54]
    shr rax, 3
    push rax
    push qword [rbp-160]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L715
.L717:
    mov eax, 1
    jmp .L716
.L715:
    xor eax, eax
.L716:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L714
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L718
.L714:
    cmp qword [g_jexc], 0
    je .L719
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L719:
.L718:
    push qword [rbp-8]
    lea rax, [jlso_ada1da9f0f542fab5b09]
    shr rax, 3
    push rax
    push qword [rbp-160]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L720
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_field__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_width_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L721
.L720:
    cmp qword [g_jexc], 0
    je .L722
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L722:
.L721:
    push qword [rbp-8]
    lea rax, [jlso_7638fc47df8b8b539181]
    shr rax, 3
    push rax
    push qword [rbp-160]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L723
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_field__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_height_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L724
.L723:
    cmp qword [g_jexc], 0
    je .L725
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L725:
.L724:
    push qword [rbp-8]
    lea rax, [jlso_899e68fb7d3b5fc1c12d]
    shr rax, 3
    push rax
    push qword [rbp-160]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L729
    lea rax, [jlso_cc7780d618bc9f37723e]
    shr rax, 3
    push rax
    push qword [rbp-160]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L729
    lea rax, [jlso_32c261ae593ed156e517]
    shr rax, 3
    push rax
    push qword [rbp-160]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L727
.L729:
    mov eax, 1
    jmp .L728
.L727:
    xor eax, eax
.L728:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L726
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L730
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L730:
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_field__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-168]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-168]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-160]
    push 6
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    sub rax, 88
    movsxd rax, eax
    push rax
    call f_jm_normal_3__hDDI__xdouble_double_int ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L731
.L726:
    cmp qword [g_jexc], 0
    je .L732
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L732:
.L731:
    push qword [rbp-8]
    lea rax, [jlso_ebbc09fe29f233743ff0]
    shr rax, 3
    push rax
    push qword [rbp-160]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L733
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L734
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L734:
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_field__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-168]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-168]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_valueAt_2__hDD__xdouble_double ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L735
.L733:
    cmp qword [g_jexc], 0
    je .L736
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L736:
.L735:
    push qword [rbp-152]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L737
.L697:
    cmp qword [g_jexc], 0
    je .L738
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L738:
.L737:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_5eb445f26c7a13a09ad9]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L740
    push qword [rbp-120]
    lea rax, [jlso_0b14508ca0847e3584cd]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L740
    push qword [rbp-120]
    lea rax, [jlso_d3841991fc4e039c2658]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L740
    mov eax, 1
    jmp .L741
.L740:
    xor eax, eax
.L741:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L739
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-128]
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jm_behaviorValue_3__hOSS__xGDGameLayer_String_String ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L742
.L739:
    cmp qword [g_jexc], 0
    je .L743
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L743:
.L742:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_cb037e87b618788a0ecb]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L747
    push qword [rbp-120]
    lea rax, [jlso_76dd4e97ad0e6ac1544c]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L745
.L747:
    mov eax, 1
    jmp .L746
.L745:
    xor eax, eax
.L746:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L744
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_abilities__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_charges_1__hS__xString ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L748
.L744:
    cmp qword [g_jexc], 0
    je .L749
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L749:
.L748:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_9b5121b6cc1146f66bec]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L750
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_eventForces__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jm_speed_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L751
.L750:
    cmp qword [g_jexc], 0
    je .L752
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L752:
.L751:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_09ba3103c4caba35ec67]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L756
    push qword [rbp-120]
    lea rax, [jlso_4d881ba3c8584c6fe7a5]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L754
.L756:
    mov eax, 1
    jmp .L755
.L754:
    xor eax, eax
.L755:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L753
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_eventForces__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    push qword [rbp-120]
    lea rax, [jlso_09ba3103c4caba35ec67]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_frameIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_component_3__hOZL__xGDGameLayer_boolean_long ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L757
.L753:
    cmp qword [g_jexc], 0
    je .L758
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L758:
.L757:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_04c376b81394b1aa71d6]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L759
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_eventForces__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jm_angle_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L760
.L759:
    cmp qword [g_jexc], 0
    je .L761
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L761:
.L760:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_77b452d9ec448cca5da6]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L762
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_readObjectTimer_2__hOS__xGDGameLayer_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L763
.L762:
    cmp qword [g_jexc], 0
    je .L764
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L764:
.L763:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_d9cc024aa0f140d72144]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L765
    call f_jr_lmark ; jsig >I
    mov [rbp-152], rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L766
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L766:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L767
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L768
.L767:
    cmp qword [g_jexc], 0
    je .L769
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L769:
.L768:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sourceLayer_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L770
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L770:
    push qword [rbp-8]
    push qword [rbp-160]
    call f_jm_CenterY_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_CenterY_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-160]
    call f_jm_CenterX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_CenterX_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_atan2_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_toDegrees_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L771
.L765:
    cmp qword [g_jexc], 0
    je .L772
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L772:
.L771:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_09ab733d3b713a9da8b0]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L773
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-152], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L774
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L774:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-152]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-128]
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
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-152]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-128]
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
    call f_Math__s_atan2_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_Math__s_toDegrees_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L775
.L773:
    cmp qword [g_jexc], 0
    je .L776
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L776:
.L775:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_8134cd06d8401a227f43]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L777
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_count_2__hOS ; jsig III>I
    add rsp, 24
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L778
.L777:
    cmp qword [g_jexc], 0
    je .L779
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L779:
.L778:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_6c532d527878a9f97ff9]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L780
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jm_getIndexedAnimationInterface_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getFrame_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L781
.L780:
    cmp qword [g_jexc], 0
    je .L782
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L782:
.L781:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_770cd5d920c3f44fae3d]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L783
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_textureOffsetX__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L784
.L783:
    cmp qword [g_jexc], 0
    je .L785
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L785:
.L784:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_af7450c3757d79efe45e]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L786
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_textureOffsetY__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L787
.L786:
    cmp qword [g_jexc], 0
    je .L788
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L788:
.L787:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_fc5d24b5cbc849e170bf]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L789
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_4561ff8555993cacc554]
    shr rax, 3
    push rax
    call f_jm_numericVariable_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L790
.L789:
    cmp qword [g_jexc], 0
    je .L791
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L791:
.L790:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_8a9b55c85c606c2160f4]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L792
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_c2e4a55b0abdba1cf564]
    shr rax, 3
    push rax
    call f_jm_numericVariable_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L793
.L792:
    cmp qword [g_jexc], 0
    je .L794
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L794:
.L793:
    push qword [rbp-8]
    push qword [rbp-120]
    lea rax, [jlso_98ec5c16ac4023a62abc]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L795
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jm_numericVariable_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L796
.L795:
    cmp qword [g_jexc], 0
    je .L797
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L797:
.L796:
    push qword [rbp-8]
    lea rax, [jlso_b50c69d4659d647f3b10]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L798
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jm_isMovingX_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L799
.L798:
    cmp qword [g_jexc], 0
    je .L800
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L800:
.L799:
    push qword [rbp-8]
    lea rax, [jlso_1182be293500fef87fc2]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L801
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jm_isMovingY_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L802
.L801:
    cmp qword [g_jexc], 0
    je .L803
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L803:
.L802:
    push qword [rbp-8]
    lea rax, [jlso_1e4a51cb5ab284e02069]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L804
    push qword [rbp-72]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_GDInstructionOperands__s_operator_2__hSS__xString_String ; jsig II>I
    add rsp, 16
    mov [rbp-152], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L805
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L805:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-72]
    push 0
    push qword [rbp-152]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-128]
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
    push qword [rbp+24]
    push qword [rbp-72]
    mov rax, [rbp-152]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-128]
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
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L806
.L804:
    cmp qword [g_jexc], 0
    je .L807
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L807:
.L806:
    push qword [rbp-8]
    lea rax, [jlso_c387546a63ecdb4e38a5]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L808
    call f_jr_lmark ; jsig >I
    mov [rbp-152], rax
    push qword [rbp+24]
    push qword [rbp-72]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L809
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L809:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L810
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L811
.L810:
    cmp qword [g_jexc], 0
    je .L812
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L812:
.L811:
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L813
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L813:
    push qword [rbp-8]
    push qword [rbp-160]
    call f_jm_CenterX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_CenterX_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-160]
    call f_jm_CenterY_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_CenterY_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L814
.L808:
    cmp qword [g_jexc], 0
    je .L815
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L815:
.L814:
    push qword [rbp-8]
    lea rax, [jlso_d6fe88f9866daa589024]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L816
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_selector__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_chosen__of_org_dallbinary_dgame_dlayer_dGDLevelSelector ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L817
.L816:
    cmp qword [g_jexc], 0
    je .L818
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L818:
.L817:
    push qword [rbp-8]
    lea rax, [jlso_80bfd834a57d0b8b085c]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L819
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_shop__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_level_1__hS__xString ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L820
.L819:
    cmp qword [g_jexc], 0
    je .L821
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L821:
.L820:
    push qword [rbp-8]
    lea rax, [jlso_26181ff85b5749499ba3]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L822
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_shop__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-72]
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_money_1__hS__xString ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L823
.L822:
    cmp qword [g_jexc], 0
    je .L824
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L824:
.L823:
    push qword [rbp-8]
    lea rax, [jlso_9565f5df4fc012f1fef4]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L828
    lea rax, [jlso_7c8ae958dcc8c8b5adca]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L826
.L828:
    mov eax, 1
    jmp .L827
.L826:
    xor eax, eax
.L827:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L825
    push qword [rbp-8]
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_scaleX__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L829
.L825:
    cmp qword [g_jexc], 0
    je .L830
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L830:
.L829:
    push qword [rbp-8]
    lea rax, [jlso_4983bcc9659f99112f61]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L834
    lea rax, [jlso_48be4af32a86bc5a4f1c]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L832
.L834:
    mov eax, 1
    jmp .L833
.L832:
    xor eax, eax
.L833:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L831
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_panelControls__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jm_get_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L835
.L831:
    cmp qword [g_jexc], 0
    je .L836
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L836:
.L835:
    push qword [rbp-8]
    lea rax, [jlso_f1138b16662339a3d652]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L840
    lea rax, [jlso_ea3b7a844be4343fe7bc]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L838
.L840:
    mov eax, 1
    jmp .L839
.L838:
    xor eax, eax
.L839:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L837
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_sliderValues__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    xor eax, eax
    push rax
    call f_Double__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getOrDefault_2__hOO ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L841
.L837:
    cmp qword [g_jexc], 0
    je .L842
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L842:
.L841:
    push qword [rbp-8]
    lea rax, [jlso_b3b99589ebe548e00e04]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L846
    lea rax, [jlso_4d80d9ae6de94062c3f7]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L844
.L846:
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_hasPhysics_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L844
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    push qword [rbp-72]
    call f_GDInstructionOperands__s_unquote_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_hasAnchor_2__hOS__xGDGameLayer_String ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L844
    mov eax, 1
    jmp .L845
.L844:
    xor eax, eax
.L845:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L843
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    push qword [rbp-72]
    call f_GDInstructionOperands__s_unquote_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_b3b99589ebe548e00e04]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_anchorValue_3__hOSZ__xGDGameLayer_String_boolean ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L847
.L843:
    cmp qword [g_jexc], 0
    je .L848
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L848:
.L847:
    push qword [rbp-8]
    lea rax, [jlso_b3b99589ebe548e00e04]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L852
    lea rax, [jlso_4d80d9ae6de94062c3f7]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L850
.L852:
    mov eax, 1
    jmp .L851
.L850:
    xor eax, eax
.L851:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L849
    call f_jr_lmark ; jsig >I
    mov [rbp-152], rax
    lea rax, [jlso_b3b99589ebe548e00e04]
    shr rax, 3
    push rax
    push qword [rbp-120]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-160], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L853
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L853:
    push qword [rbp-72]
    call f_GDInstructionOperands__s_unquote_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-168]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L854
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L854:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-168]
    call f_jm_hasOffsetOrigin_2__hOS ; jsig III>I
    add rsp, 24
    test rax, rax
    jz .L856
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_platforms__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jm_usesLayerBounds_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L856
    mov eax, 1
    jmp .L857
.L856:
    xor eax, eax
.L857:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L855
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-168]
    push qword [rbp-160]
    call f_jm_spriteWorldPoint_3__hOSZ ; jsig IIII>I
    add rsp, 32
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L858
.L855:
    cmp qword [g_jexc], 0
    je .L859
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L859:
.L858:
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    push qword [rbp-168]
    cmp qword [rbp-160], 0
    jz .L860
    xor eax, eax
    jmp .L861
.L860:
    mov rax, 1
.L861:
    push rax
    cmp qword [rbp-160], 0
    jz .L862
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_pointOffsetX ; jsig I>I
    add rsp, 8
    jmp .L863
.L862:
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_pointOffsetY ; jsig I>I
    add rsp, 8
.L863:
    push rax
    call f_jm_pointOffset_4__hOSII__xGDGameLayer_String_int_int ; jsig IIIII>I
    add rsp, 40
    mov [rbp-176], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L864
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L864:
    cmp qword [rbp-160], 0
    jz .L865
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_scaleX__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    jmp .L866
.L865:
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_scaleY__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
.L866:
    mov [rbp-184], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L867
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L867:
    push qword [rbp-184]
    call f_jr_dabs ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-176]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_Math__s_roundFloat_1 ; jsig I>I
    add rsp, 8
    mov [rbp-192], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L868
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L868:
    cmp qword [rbp-160], 0
    jz .L869
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    jmp .L870
.L869:
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
.L870:
    mov [rbp-200], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L871
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L871:
    push qword [rbp-8]
    cmp qword [rbp-160], 0
    jz .L872
    push qword [rbp-128]
    call f_jm_getXP_0 ; jsig I>I
    add rsp, 8
    jmp .L873
.L872:
    push qword [rbp-128]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
.L873:
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-184]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L874
    mov rax, [rbp-200]
    sub rax, [rbp-192]
    movsxd rax, eax
    jmp .L875
.L874:
    mov rax, [rbp-192]
.L875:
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L876
.L849:
    cmp qword [g_jexc], 0
    je .L877
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L877:
.L876:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-128]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-120]
    call f_jm_expressionProperty_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L490:
.L488:
.L486:
.L482:
.L480:
.L478:
.L466:
.L444:
.L442:
.L440:
.L438:
.L436:
.L433:
.L430:
.L427:
.L425:
.L423:
.L421:
.L419:
.L417:
.L412:
.L404:
.L402:
.L399:
.L392:
.L389:
.L386:
.L383:
.L380:
.L377:
.L375:
.L365:
.L362:
.L359:
.L353:
.L351:
.L349:
.L346:
.L343:
.L341:
.L338:
.L335:
.L333:
.L317:
.L311:
.L307:
.L304:
.L300:
.L297:
.L287:
.L284:
.L281:
.L267:
.L264:
.L261:
.L258:
.L256:
.L254:
.L250:
.L244:
.L242:
.L239:
.L233:
.L231:
.L223:
.L213:
.L210:
.L207:
.L204:
.L201:
.L197:
.L192:
.L184:
.L179:
.L174:
.L171:
.L168:
.L163:
.L161:
.L152:
.L150:
.L144:
.L136:
.L110:
.L108:
.L105:
.L103:
.L101:
.L99:
.L97:
.L95:
.L92:
.L89:
.L86:
.L83:
.L80:
.L78:
.L76:
.L71:
.L68:
.L63:
.L60:
.L56:
.L51:
    jmp .L47
    jmp .L46
.L47:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    lea rax, [jlso_900081ffce4e8c5aeb1f]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jr_concat ; jsig II>I
    add rsp, 16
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
    jz .L878
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L878:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L879
.L35:
    cmp qword [g_jexc], 0
    je .L880
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L880:
.L879:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L881
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_arguments ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Double__s_parseDouble_1__hS ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L882
.L881:
    cmp qword [g_jexc], 0
    je .L883
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L883:
.L882:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_eventNumbers__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L884
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_eventNumbers__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L885
.L884:
    cmp qword [g_jexc], 0
    je .L886
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L886:
.L885:
    push qword [rbp-24]
    push 91
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L887
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L887:
    push qword [rbp-24]
    lea rax, [jlso_14bee653eb83b10db7a6]
    shr rax, 3
    push rax
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_indexOf_2__hSI ; jsig III>I
    add rsp, 24
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L888
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L888:
    push qword [rbp-8]
    cmp qword [rbp-56], 0
    jle .L890
    mov rax, [rbp-64]
    cmp rax, [rbp-56]
    jle .L890
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_structureStrings__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L890
    mov eax, 1
    jmp .L891
.L890:
    xor eax, eax
.L891:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L889
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    push qword [rbp-24]
    push 0
    push qword [rbp-56]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L892
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L892:
    push qword [rbp+24]
    push qword [rbp-24]
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-64]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L893
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L893:
    push qword [rbp-80]
    push 91
    call f_jr_strOfChar ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-88]
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push qword [rbp-64]
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L894
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L894:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_structureStrings__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L895
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_state ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_structureStrings__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L896
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L896:
    push qword [rbp-8]
    push qword [rbp-112]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L897
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L898
.L897:
    push qword [rbp-112]
    call f_Double__s_parseDouble_1__hS ; jsig I>I
    add rsp, 8
.L898:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L899
.L895:
    cmp qword [g_jexc], 0
    je .L900
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L900:
.L899:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L901
.L889:
    cmp qword [g_jexc], 0
    je .L902
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L902:
.L901:
    push qword [rbp-24]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L903
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L903:
    push qword [rbp-8]
    cmp qword [rbp-72], 0
    jle .L905
    push qword [rbp-24]
    lea rax, [jlso_e3b00e1e8da6db677c4c]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L905
    mov eax, 1
    jmp .L906
.L905:
    xor eax, eax
.L906:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L904
    push qword [rbp+24]
    push qword [rbp-24]
    push 0
    push qword [rbp-72]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_collect_2__hSO ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L907
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L907:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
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
    jz .L908
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_other ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_sourceLayer_1__hO ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L909
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L909:
    push qword [rbp-24]
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L910
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L910:
    push qword [rbp-96]
    push 91
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L911
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L911:
    push qword [rbp-8]
    cmp qword [rbp-104], 0
    jle .L913
    push qword [rbp-96]
    lea rax, [jlso_d368224758b103b0bb2e]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L913
    mov eax, 1
    jmp .L914
.L913:
    xor eax, eax
.L914:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L912
    call f_jr_lmark ; jsig >I
    mov [rbp-112], rax
    push qword [rbp-96]
    push 0
    push qword [rbp-104]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L915
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L915:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    push qword [rbp-120]
    call f_jm_has_2__hOS__xGDObject_String ; jsig III>I
    add rsp, 24
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L916
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L917
.L916:
    cmp qword [g_jexc], 0
    je .L918
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L918:
.L917:
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    push qword [rbp-120]
    call f_jm_get_2__hOS__xGDObject_String ; jsig III>I
    add rsp, 24
    mov [rbp-128], rax
    push qword [rbp-128]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L919
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L919:
    push qword [rbp+24]
    push qword [rbp-96]
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-96]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-136], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L920
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L920:
    push qword [rbp-8]
    push qword [rbp-128]
    call f_Object__m_getClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isArray_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L924
    cmp qword [rbp-136], 0
    jl .L924
    mov rax, [rbp-136]
    push rax
    push qword [rbp-128]
    call f_Array__s_getLength_1__hO__xAny ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L922
.L924:
    mov eax, 1
    jmp .L923
.L922:
    xor eax, eax
.L923:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L921
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L925
.L921:
    cmp qword [g_jexc], 0
    je .L926
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L926:
.L925:
    push qword [rbp-8]
    push qword [rbp-128]
    push qword [rbp-136]
    call f_Array__s_get_2__hOI__xAny_int ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Double__s_parseDouble_1__hS ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L927
.L912:
    cmp qword [g_jexc], 0
    je .L928
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L928:
.L927:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-88]
    push qword [rbp-96]
    call f_jm_numericVariable_2__hOS__xGDObject_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L929
.L908:
    cmp qword [g_jexc], 0
    je .L930
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L930:
.L929:
    jmp .L931
.L904:
    cmp qword [g_jexc], 0
    je .L932
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L932:
.L931:
    push qword [rbp-24]
    push 91
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L933
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L933:
    push qword [rbp-8]
    cmp qword [rbp-80], 0
    jle .L935
    push qword [rbp-24]
    lea rax, [jlso_d368224758b103b0bb2e]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L935
    mov eax, 1
    jmp .L936
.L935:
    xor eax, eax
.L936:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L934
    call f_jr_lmark ; jsig >I
    mov [rbp-88], rax
    push qword [rbp-24]
    push 0
    push qword [rbp-80]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L937
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L937:
    push qword [rbp+24]
    push qword [rbp-96]
    call f_jm_scope_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L938
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L938:
    push qword [rbp-96]
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L939
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L939:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push qword [rbp-112]
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L940
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L941
.L940:
    cmp qword [g_jexc], 0
    je .L942
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L942:
.L941:
    push qword [rbp+24]
    call f_GDInstructionOperands__uget_variables ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push qword [rbp-112]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-128], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L943
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L943:
    push qword [rbp-8]
    push qword [rbp-120]
    call f_Object__m_getClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isArray_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L945
    push qword [rbp-24]
    push qword [rbp-80]
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_270628ab0d80ee428b35]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L945
    mov eax, 1
    jmp .L946
.L945:
    xor eax, eax
.L946:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L944
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-104]
    push qword [rbp+24]
    push qword [rbp-24]
    call f_jm_structurePath_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_numericVariable_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L947
.L944:
    cmp qword [g_jexc], 0
    je .L948
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L948:
.L947:
    push qword [rbp-24]
    lea rax, [jlso_acd4c065f9f3b51182e3]
    shr rax, 3
    push rax
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_indexOf_2__hSI ; jsig III>I
    add rsp, 24
    mov [rbp-136], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L949
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L949:
    cmp qword [rbp-136], 0
    jle .L950
    push qword [rbp-120]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_JArray
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L950
    call f_jr_lmark ; jsig >I
    mov [rbp-144], rax
    push qword [rbp+24]
    push qword [rbp-24]
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-136]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L951
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L951:
    push qword [rbp+24]
    push qword [rbp-24]
    mov rax, [rbp-136]
    add rax, 2
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L952
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L952:
    push qword [rbp-120]
    call f_jcast_JArray ; jsig I>I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-168]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L953
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L953:
    push qword [rbp-8]
    cmp qword [rbp-152], 0
    jl .L957
    mov rax, [rbp-152]
    push rax
    push qword [rbp-168]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L957
    cmp qword [rbp-160], 0
    jl .L957
    mov rax, [rbp-160]
    push rax
    push qword [rbp-168]
    push qword [rbp-152]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L955
.L957:
    mov eax, 1
    jmp .L956
.L955:
    xor eax, eax
.L956:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L954
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L958
.L954:
    cmp qword [g_jexc], 0
    je .L959
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L959:
.L958:
    push qword [rbp-8]
    push qword [rbp-168]
    push qword [rbp-152]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-160]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_Double__s_parseDouble_1__hS ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L950:
    push qword [rbp+24]
    push qword [rbp-24]
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_number_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L960
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L960:
    push qword [rbp-8]
    push qword [rbp-120]
    call f_Object__m_getClass_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isArray_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L964
    cmp qword [rbp-144], 0
    jl .L964
    mov rax, [rbp-144]
    push rax
    push qword [rbp-120]
    call f_Array__s_getLength_1__hO__xAny ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L962
.L964:
    mov eax, 1
    jmp .L963
.L962:
    xor eax, eax
.L963:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L961
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L965
.L961:
    cmp qword [g_jexc], 0
    je .L966
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L966:
.L965:
    push qword [rbp-120]
    push qword [rbp-144]
    call f_Array__s_get_2__hOI__xAny_int ; jsig II>I
    add rsp, 16
    mov [rbp-152], rax
    push qword [rbp-152]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L967
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L967:
    cmp qword [rbp-152], 0
    jne .L968
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L968:
    push qword [rbp-152]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Number
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L969
    push qword [rbp-8]
    push qword [rbp-152]
    call f_jcast_Number ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_doubleValue_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L969:
    push qword [rbp-8]
    push qword [rbp-152]
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Double__s_parseDouble_1__hS ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L970
.L934:
    cmp qword [g_jexc], 0
    je .L971
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L971:
.L970:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp+24]
    push qword [rbp-24]
    call f_jm_scope_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    call f_GDInstructionOperands__s_path_1__hS__xString ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_numericVariable_2__hOS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

; jclass GDInstructionOperands_PositionFilter extends Object
; jfield GDInstructionOperands_PositionFilter target horizontal op threshold inverted
; jreflect GDInstructionOperands_PositionFilter target:16:String horizontal:16:boolean op:16:String threshold:16:String inverted:16:boolean
; jprim GDInstructionOperands_PositionFilter horizontal inverted
; jfref GDInstructionOperands_PositionFilter target:String op:String threshold:String
; jouter GDInstructionOperands_PositionFilter GDInstructionOperands
section .data
g_GDInstructionOperands_PositionFilter__sinit: dq 0
section .text
f_GDInstructionOperands_PositionFilter__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDInstructionOperands_PositionFilter__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDInstructionOperands_PositionFilter__sinit], 1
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
f_GDInstructionOperands_PositionFilter__initFields: ; jsig I>I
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
f_GDInstructionOperands_PositionFilter__init_5: ; jsig IIIIII>I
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
    call f_GDInstructionOperands_PositionFilter__initFields ; jsig I>I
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
    push qword [rbp-16]
    call f_GDInstructionOperands_PositionFilter__uset_target ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp-24]
    call f_GDInstructionOperands_PositionFilter__uset_horizontal ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp-32]
    call f_GDInstructionOperands_PositionFilter__uset_op ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp-40]
    call f_GDInstructionOperands_PositionFilter__uset_threshold ; jsig II>I
    add rsp, 16
    push qword [rbp+56]
    push qword [rbp-48]
    call f_GDInstructionOperands_PositionFilter__uset_inverted ; jsig II>I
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
f_GDInstructionOperands_PositionFilter__new_5: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDInstructionOperands_PositionFilter__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDInstructionOperands_PositionFilter
    push jsize_GDInstructionOperands_PositionFilter
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+48]
    push qword [rbp+40]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDInstructionOperands_PositionFilter__init_5 ; jsig IIIIII>I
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

