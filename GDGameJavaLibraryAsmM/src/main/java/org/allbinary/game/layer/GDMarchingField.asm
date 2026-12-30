; Generated Code Do Not Modify
; jpackage org.allbinary.game.layer

; jclass GDMarchingField extends Object
; jfield GDMarchingField cellWidth cellHeight threshold outside interpolated territoryBorder values width height runs bounds dirty hitboxesDirty pixels fill firstRow lastRow floodQueue
; jreflect GDMarchingField cellWidth:2:double cellHeight:2:double threshold:2:double outside:2:boolean interpolated:2:boolean territoryBorder:2:double values:2:double[][] width:18:int height:18:int runs:2:int[] bounds:2:int[] dirty:2:boolean hitboxesDirty:2:boolean pixels:2:int[] fill:2:int firstRow:2:int lastRow:2:int floodQueue:2:int[]
; jprim GDMarchingField cellWidth cellHeight threshold outside interpolated territoryBorder width height dirty hitboxesDirty fill firstRow lastRow
; jfref GDMarchingField values:double[][] runs:int[] bounds:int[] pixels:int[] floodQueue:int[]
section .data
g_GDMarchingField__sinit: dq 0
g_GDMarchingField__sv_EMPTY: dq 0
section .text
f_GDMarchingField__sget_EMPTY: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDMarchingField__clinit ; jsig >I
    push qword [g_GDMarchingField__sv_EMPTY]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDMarchingField__sset_EMPTY: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDMarchingField__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDMarchingField__sv_EMPTY]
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
f_GDMarchingField__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDMarchingField__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDMarchingField__sinit], 1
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
    lea rax, [g_GDMarchingField__sv_EMPTY]
    push rax
    push 0
    push 0
    push 1
    push 1
    call f_GDMarchingField__new_4 ; jsig IIII>I
    add rsp, 32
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
f_GDMarchingField__initFields: ; jsig I>I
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
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDMarchingField__uset_threshold ; jsig II>I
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
    mov rax, 19
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDMarchingField__uset_territoryBorder ; jsig II>I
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
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDMarchingField__uset_runs ; jsig II>I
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
    call f_GDMarchingField__uset_bounds ; jsig II>I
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
    call f_GDMarchingField__uset_pixels ; jsig II>I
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
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDMarchingField__uset_floodQueue ; jsig II>I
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
f_GDMarchingField__m_setFill_4__pIIII: ; jsig IIIII>I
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
    push qword [rbp-40]
    push 24
    call f_jishl ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push 16
    call f_jishl ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    push qword [rbp-24]
    push 8
    call f_jishl ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    or rax, rcx
    or rax, [rbp-32]
    push rax
    call f_GDMarchingField__uset_fill ; jsig II>I
    add rsp, 16
    push qword [rbp+48]
    push qword [rbp+48]
    call f_GDMarchingField__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDMarchingField__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDMarchingField__uset_pixels ; jsig II>I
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
    push qword [rbp+48]
    push 1
    call f_GDMarchingField__uset_dirty ; jsig II>I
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
f_GDMarchingField__m_fillOpacity_0: ; jsig I>I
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
    call f_GDMarchingField__uget_fill ; jsig I>I
    add rsp, 8
    push rax
    push 24
    call f_jiushr ; jsig II>I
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
f_GDMarchingField__m_setFillColor_1__pI: ; jsig II>I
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
    call f_GDMarchingField__uget_fill ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 4278190080
    movsxd rax, eax
    mov rcx, rax
    pop rax
    and rax, rcx
    push rax
    mov rax, [rbp-16]
    and rax, 16777215
    mov rcx, rax
    pop rax
    or rax, rcx
    mov [rbp-24], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDMarchingField__uget_fill ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-24]
    je .L2
    mov rax, [rbp+24]
    push rax
    call f_GDMarchingField__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L2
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
    push qword [rbp-24]
    call f_GDMarchingField__uset_fill ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push 1
    call f_GDMarchingField__uset_dirty ; jsig II>I
    add rsp, 16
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDMarchingField__m_setFillOpacity_1__pI: ; jsig II>I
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
    call f_GDMarchingField__uget_fill ; jsig I>I
    add rsp, 8
    and rax, 16777215
    push rax
    push 0
    push 255
    push qword [rbp-16]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    push 24
    call f_jishl ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    or rax, rcx
    mov [rbp-24], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDMarchingField__uget_fill ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-24]
    je .L2
    mov rax, [rbp+24]
    push rax
    call f_GDMarchingField__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L2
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
    push qword [rbp-24]
    call f_GDMarchingField__uset_fill ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push 1
    call f_GDMarchingField__uset_dirty ; jsig II>I
    add rsp, 16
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDMarchingField__m_threshold_0: ; jsig I>I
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
    call f_GDMarchingField__uget_threshold ; jsig I>I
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
f_GDMarchingField__m_cellWidth_0: ; jsig I>I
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
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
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
f_GDMarchingField__m_cellHeight_0: ; jsig I>I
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
    call f_GDMarchingField__uget_cellHeight ; jsig I>I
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
f_GDMarchingField__m_fillOutside_0: ; jsig I>I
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
    call f_GDMarchingField__uget_outside ; jsig I>I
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
f_GDMarchingField__m_setInterpolated_1__pZ: ; jsig II>I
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
    call f_GDMarchingField__uset_interpolated ; jsig II>I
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
f_GDMarchingField__m_setThreshold_1__pD: ; jsig II>I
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
    mov rax, [rbp+24]
    push rax
    call f_GDMarchingField__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L2
    push qword [rbp+24]
    call f_GDMarchingField__uget_threshold ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L4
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
    push qword [rbp-16]
    call f_GDMarchingField__uset_threshold ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push 1
    call f_GDMarchingField__uset_dirty ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push 1
    call f_GDMarchingField__uset_hitboxesDirty ; jsig II>I
    add rsp, 16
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDMarchingField__m_setFillOutside_1__pZ: ; jsig II>I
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
    mov rax, [rbp+24]
    push rax
    call f_GDMarchingField__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L2
    push qword [rbp+24]
    call f_GDMarchingField__uget_outside ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-16]
    je .L2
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
    push qword [rbp-16]
    call f_GDMarchingField__uset_outside ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push 1
    call f_GDMarchingField__uset_dirty ; jsig II>I
    add rsp, 16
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDMarchingField__m_setCellSize_2__pDD: ; jsig III>I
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
    mov rax, [rbp+32]
    push rax
    call f_GDMarchingField__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L4
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-16]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    ja .L4
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-24]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    ja .L4
    push qword [rbp-16]
    call f_Double__s_isNaN_1__hD ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L4
    push qword [rbp-24]
    call f_Double__s_isNaN_1__hD ; jsig I>I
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
    push qword [rbp-8]
    mov rax, [rbp-16]
    push rax
    push qword [rbp+32]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L10
    jne .L10
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDMarchingField__uget_cellHeight ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L11
    je .L8
.L11:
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
    push qword [rbp-16]
    call f_GDMarchingField__uset_cellWidth ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDMarchingField__uset_cellHeight ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDMarchingField__uget_interpolated ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp+32]
    call f_jm_clear_0 ; jsig I>I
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
.L12:
    push qword [rbp+32]
    push 1
    call f_GDMarchingField__uset_dirty ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push 1
    call f_GDMarchingField__uset_hitboxesDirty ; jsig II>I
    add rsp, 16
.L7:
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
f_GDMarchingField__m_valueAt_2__pDD: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    mov rax, [rbp-16]
    push rax
    push qword [rbp+32]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
    add rsp, 8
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
    call f_jr_d2i ; jsig I>I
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
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDMarchingField__uget_cellHeight ; jsig I>I
    add rsp, 8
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
    call f_jr_d2i ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    cmp qword [rbp-40], 0
    jl .L6
    cmp qword [rbp-32], 0
    jl .L6
    mov rax, [rbp-40]
    push rax
    push qword [rbp+32]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L6
    mov rax, [rbp-32]
    push rax
    push qword [rbp+32]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L4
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
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L7
.L3:
    cmp qword [g_jexc], 0
    je .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
.L7:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDMarchingField__uget_interpolated ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
    push qword [rbp-8]
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    call f_jm_rows_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L13
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    call f_jm_columns_0 ; jsig I>I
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
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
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
    mov rax, [rbp-16]
    push rax
    push qword [rbp+32]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDMarchingField__uget_cellHeight ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-64], rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-72], rax
    mov rax, [rbp-40]
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L16:
    cmp qword [rbp-88], 0
    jnz .L18
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L18:
    mov qword [rbp-88], 0
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-80]
    cmp rax, rcx
    jle .L19
    jmp .L17
.L19:
    mov rax, [rbp-32]
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L20:
    cmp qword [rbp-104], 0
    jnz .L22
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L22:
    mov qword [rbp-104], 0
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-96]
    cmp rax, rcx
    jle .L23
    jmp .L21
.L23:
    mov rax, [rbp-96]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-80]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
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
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-112]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L25
    jne .L25
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-96]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
    lea rax, [rbp-64]
    push rax
    mov rax, [rbp-64]
    push rax
    push qword [rbp+32]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-96]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-112]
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
    call f_jasg ; jsig II>I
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
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-112]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-72], rax
    jmp .L20
.L21:
    jmp .L16
.L17:
    push qword [rbp-8]
    mov rax, [rbp-64]
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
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
f_GDMarchingField__m_contains_2__pDD: ; jsig III>I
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
    call f_GDMarchingField__uget_interpolated ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp+32]
    call f_GDMarchingField__uget_outside ; jsig I>I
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
    push qword [rbp-8]
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_valueAt_2__hDD__xdouble_double ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+32]
    call f_GDMarchingField__uget_threshold ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L4
    mov eax, 1
    jmp .L5
.L4:
    xor eax, eax
.L5:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_valueAt_2__hDD__xdouble_double ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+32]
    call f_GDMarchingField__uget_threshold ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L6
    mov eax, 1
    jmp .L7
.L6:
    xor eax, eax
.L7:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDMarchingField__m_initializeTerritory_1__pD: ; jsig II>I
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
    mov rax, [rbp+24]
    push rax
    call f_GDMarchingField__sget_EMPTY ; jsig >I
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
    push qword [rbp+24]
    push qword [rbp-16]
    call f_GDMarchingField__uset_territoryBorder ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    call f_jm_clear_0 ; jsig I>I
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
    push qword [rbp+24]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDMarchingField__uget_width ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    mov rax, 4609434218613702656 ; 1.5
    push rax
    push 0
    call f_jm_stroke_7__hDDDDDDZ__xdouble_double_double_double_double_double_boolean ; jsig IIIIIIII>I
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDMarchingField__uget_width ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDMarchingField__uget_width ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDMarchingField__uget_height ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    mov rax, 4609434218613702656 ; 1.5
    push rax
    push 0
    call f_jm_stroke_7__hDDDDDDZ__xdouble_double_double_double_double_double_boolean ; jsig IIIIIIII>I
    add rsp, 64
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDMarchingField__uget_width ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDMarchingField__uget_height ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDMarchingField__uget_height ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    mov rax, 4609434218613702656 ; 1.5
    push rax
    push 0
    call f_jm_stroke_7__hDDDDDDZ__xdouble_double_double_double_double_double_boolean ; jsig IIIIIIII>I
    add rsp, 64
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
    push qword [rbp+24]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDMarchingField__uget_height ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    mov rax, 4609434218613702656 ; 1.5
    push rax
    push 0
    call f_jm_stroke_7__hDDDDDDZ__xdouble_double_double_double_double_double_boolean ; jsig IIIIIIII>I
    add rsp, 64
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
    push qword [rbp+24]
    call f_jm_draw_0 ; jsig I>I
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
    push qword [rbp+24]
    call f_jm_updateHitboxes_0 ; jsig I>I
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
f_GDMarchingField__m_completion_0: ; jsig I>I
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
    push qword [rbp+16]
    call f_GDMarchingField__uget_territoryBorder ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 4609434218613702656 ; 1.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-16], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+16]
    call f_GDMarchingField__uget_width ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-16]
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
    push rax
    mov rax, 9
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-24], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+16]
    call f_GDMarchingField__uget_height ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-16]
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
    push rax
    mov rax, 9
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-32], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    xor eax, eax
    mov [rbp-40], rax
    xor eax, eax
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
    cmp qword [rbp-48], 10
    jl .L4
    jmp .L2
.L4:
    xor eax, eax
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
    cmp qword [rbp-64], 10
    jl .L8
    jmp .L6
.L8:
    push qword [rbp-8]
    push qword [rbp+16]
    mov rax, [rbp-64]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-48]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jm_valueAt_2__hDD__xdouble_double ; jsig III>I
    add rsp, 24
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L10
    mov eax, 1
    jmp .L11
.L10:
    xor eax, eax
.L11:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
    jmp .L12
.L9:
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
.L12:
    jmp .L5
.L6:
    jmp .L1
.L2:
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
f_GDMarchingField__m_visit_6__pIIDDZI: ; jsig IIIIIII>I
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
    push qword [rbp-8]
    cmp qword [rbp-16], 0
    jl .L4
    mov rax, [rbp-16]
    push rax
    push qword [rbp+64]
    call f_jm_columns_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L4
    cmp qword [rbp-24], 0
    jl .L4
    mov rax, [rbp-24]
    push rax
    push qword [rbp+64]
    call f_jm_rows_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L2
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
    push qword [rbp-56]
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
    push qword [rbp+64]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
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
    mov rax, [rbp-64]
    mov rcx, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L10
    je .L9
.L10:
    cmp qword [rbp-48], 0
    jz .L11
    mov rax, [rbp-64]
    mov rcx, [rbp-32]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L13
    mov eax, 1
    jmp .L14
.L13:
    xor eax, eax
.L14:
    jmp .L12
.L11:
    mov rax, [rbp-64]
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L15
    mov eax, 1
    jmp .L16
.L15:
    xor eax, eax
.L16:
.L12:
    test rax, rax
    jz .L8
.L9:
    push qword [rbp-8]
    push qword [rbp-56]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+64]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jr_aset ; jsig III>I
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
    push qword [rbp+64]
    call f_GDMarchingField__uget_floodQueue ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+64]
    call f_jm_columns_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    add rax, [rbp-16]
    movsxd rax, eax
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
    mov rax, [rbp-56]
    add rax, 1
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
f_GDMarchingField__m_flood_6__pDDDDDZ: ; jsig IIIIIII>I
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
    push qword [rbp-8]
    mov rax, [rbp+64]
    push rax
    call f_GDMarchingField__sget_EMPTY ; jsig >I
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
    push qword [rbp+64]
    call f_jm_columns_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp+64]
    call f_jm_rows_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp+64]
    call f_GDMarchingField__uget_floodQueue ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-72]
    imul rax, [rbp-64]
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
    jz .L6
    push qword [rbp+64]
    mov rax, [rbp-72]
    imul rax, [rbp-64]
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDMarchingField__uset_floodQueue ; jsig II>I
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
    jmp .L8
.L6:
    cmp qword [g_jexc], 0
    je .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L9:
.L8:
    mov rax, [rbp-40]
    push rax
    push qword [rbp+64]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-80], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    cmp qword [rbp-56], 0
    jz .L10
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L11
.L10:
    push qword [rbp-32]
    mov rax, [rbp-80]
    mov rcx, [rbp-80]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 1024
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 1024
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
.L11:
    mov [rbp-88], rax
    push qword [rbp+64]
    mov rax, [rbp-16]
    push rax
    push qword [rbp+64]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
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
    movsxd rax, eax
    push rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+64]
    call f_GDMarchingField__uget_cellHeight ; jsig I>I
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
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    push qword [rbp-88]
    push qword [rbp-56]
    push 0
    call f_jm_visit_6__hIIDDZI__xint_int_double_double_boolean_int__of_org_dallbinary_dgame_dlayer_dGDMarchingField ; jsig IIIIIII>I
    add rsp, 56
    mov [rbp-96], rax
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
    cmp qword [rbp-96], 0
    jne .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
    xor eax, eax
    mov [rbp-104], rax
    mov rax, 1
    mov [rbp-112], rax
.L14:
    cmp qword [rbp-112], 0
    jnz .L16
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    mov [rbp-104], rax
.L16:
    mov qword [rbp-112], 0
    mov rax, [rbp-104]
    cmp rax, [rbp-96]
    jl .L17
    jmp .L15
.L17:
    push qword [rbp+64]
    call f_GDMarchingField__uget_floodQueue ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-64]
    call f_jirem ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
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
    push qword [rbp+64]
    call f_GDMarchingField__uget_floodQueue ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-64]
    call f_jidiv ; jsig II>I
    add rsp, 16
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
    lea rax, [rbp-96]
    push rax
    push qword [rbp+64]
    mov rax, [rbp-120]
    sub rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-128]
    push qword [rbp-32]
    push qword [rbp-88]
    push qword [rbp-56]
    push qword [rbp-96]
    call f_jm_visit_6__hIIDDZI__xint_int_double_double_boolean_int__of_org_dallbinary_dgame_dlayer_dGDMarchingField ; jsig IIIIIII>I
    add rsp, 56
    push rax
    call f_jasg ; jsig II>I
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
    lea rax, [rbp-96]
    push rax
    push qword [rbp+64]
    mov rax, [rbp-120]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-128]
    push qword [rbp-32]
    push qword [rbp-88]
    push qword [rbp-56]
    push qword [rbp-96]
    call f_jm_visit_6__hIIDDZI__xint_int_double_double_boolean_int__of_org_dallbinary_dgame_dlayer_dGDMarchingField ; jsig IIIIIII>I
    add rsp, 56
    push rax
    call f_jasg ; jsig II>I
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
    lea rax, [rbp-96]
    push rax
    push qword [rbp+64]
    push qword [rbp-120]
    mov rax, [rbp-128]
    sub rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    push qword [rbp-88]
    push qword [rbp-56]
    push qword [rbp-96]
    call f_jm_visit_6__hIIDDZI__xint_int_double_double_boolean_int__of_org_dallbinary_dgame_dlayer_dGDMarchingField ; jsig IIIIIII>I
    add rsp, 56
    push rax
    call f_jasg ; jsig II>I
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
    lea rax, [rbp-96]
    push rax
    push qword [rbp+64]
    push qword [rbp-120]
    mov rax, [rbp-128]
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    push qword [rbp-88]
    push qword [rbp-56]
    push qword [rbp-96]
    call f_jm_visit_6__hIIDDZI__xint_int_double_double_boolean_int__of_org_dallbinary_dgame_dlayer_dGDMarchingField ; jsig IIIIIII>I
    add rsp, 56
    push rax
    call f_jasg ; jsig II>I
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
    jmp .L14
.L15:
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L24
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L24
    xor eax, eax
    mov [rbp-104], rax
    mov rax, 1
    mov [rbp-112], rax
.L25:
    cmp qword [rbp-112], 0
    jnz .L27
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    mov [rbp-104], rax
.L27:
    mov qword [rbp-112], 0
    mov rax, [rbp-104]
    cmp rax, [rbp-96]
    jl .L28
    jmp .L26
.L28:
    push qword [rbp+64]
    call f_GDMarchingField__uget_floodQueue ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-64]
    call f_jirem ; jsig II>I
    add rsp, 16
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
    push qword [rbp+64]
    call f_GDMarchingField__uget_floodQueue ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-64]
    call f_jidiv ; jsig II>I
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
    push qword [rbp-8]
    cmp qword [rbp-120], 0
    jle .L35
    push qword [rbp+64]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-120]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L34
    jne .L34
.L35:
    mov rax, [rbp-120]
    add rax, 1
    movsxd rax, eax
    cmp rax, [rbp-64]
    jge .L36
    push qword [rbp+64]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-120]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L34
    jne .L34
.L36:
    cmp qword [rbp-128], 0
    jle .L37
    push qword [rbp+64]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-128]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-120]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L34
    jne .L34
.L37:
    mov rax, [rbp-128]
    add rax, 1
    movsxd rax, eax
    cmp rax, [rbp-72]
    jge .L32
    push qword [rbp+64]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-128]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-120]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L38
    je .L32
.L38:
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
    push qword [rbp+64]
    mov rax, [rbp-120]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+64]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-128]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+64]
    call f_GDMarchingField__uget_cellHeight ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-120]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+64]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-128]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+64]
    call f_GDMarchingField__uget_cellHeight ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    call f_jm_stroke_7__hDDDDDDZ__xdouble_double_double_double_double_double_boolean ; jsig IIIIIIII>I
    add rsp, 64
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
    push qword [rbp+64]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-120]
    push qword [rbp-88]
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    jmp .L41
.L31:
    cmp qword [g_jexc], 0
    je .L42
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L42:
.L41:
    jmp .L25
.L26:
.L24:
    push qword [rbp+64]
    push 1
    call f_GDMarchingField__uset_dirty ; jsig II>I
    add rsp, 16
    push qword [rbp+64]
    push 1
    call f_GDMarchingField__uset_hitboxesDirty ; jsig II>I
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
f_GDMarchingField__m_width_0: ; jsig I>I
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
    call f_GDMarchingField__uget_width ; jsig I>I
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
f_GDMarchingField__m_height_0: ; jsig I>I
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
    call f_GDMarchingField__uget_height ; jsig I>I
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
f_GDMarchingField__m_columns_0: ; jsig I>I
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
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_alen ; jsig I>I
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
f_GDMarchingField__m_rows_0: ; jsig I>I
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
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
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
f_GDMarchingField__m_setGridValue_3__pIID: ; jsig IIII>I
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
    mov rax, [rbp+40]
    push rax
    call f_GDMarchingField__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L4
    cmp qword [rbp-16], 0
    jl .L4
    cmp qword [rbp-24], 0
    jl .L4
    mov rax, [rbp-16]
    push rax
    push qword [rbp+40]
    call f_jm_columns_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L4
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_jm_rows_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L2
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
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L10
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
    push qword [rbp+40]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    push qword [rbp+40]
    push 1
    call f_GDMarchingField__uset_dirty ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push 1
    call f_GDMarchingField__uset_hitboxesDirty ; jsig II>I
    add rsp, 16
    jmp .L12
.L7:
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDMarchingField__m_transform_2__pDD: ; jsig III>I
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
    push qword [rbp-8]
    mov rax, [rbp+32]
    push rax
    call f_GDMarchingField__sget_EMPTY ; jsig >I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    push qword [rbp+32]
    call f_GDMarchingField__uget_values ; jsig I>I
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
    xor eax, eax
    mov [rbp-48], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
.L5:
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
    jl .L7
    jmp .L6
.L7:
    push qword [rbp-40]
    push qword [rbp-48]
    call f_jr_aget ; jsig II>I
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
    inc qword [rbp-48]
    xor eax, eax
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L9:
    cmp qword [rbp-80], 0
    jnz .L11
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
.L11:
    mov qword [rbp-80], 0
    push qword [rbp-8]
    mov rax, [rbp-72]
    push rax
    push qword [rbp-64]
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
    jnz .L12
    jmp .L10
.L12:
    push qword [rbp-64]
    push qword [rbp-72]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L13
    jne .L13
    mov rax, [rbp-24]
    jmp .L14
.L13:
    mov rax, [rbp-16]
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
.L14:
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    jmp .L9
.L10:
    cmp qword [g_jexc], 0
    je .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
    jmp .L5
.L6:
    push qword [rbp-32]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
    push qword [rbp+32]
    push 1
    call f_GDMarchingField__uset_dirty ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push 1
    call f_GDMarchingField__uset_hitboxesDirty ; jsig II>I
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
f_GDMarchingField__m_clamp_2__pDD: ; jsig III>I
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
    push qword [rbp-8]
    mov rax, [rbp+32]
    push rax
    call f_GDMarchingField__sget_EMPTY ; jsig >I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    push qword [rbp+32]
    call f_GDMarchingField__uget_values ; jsig I>I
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
    xor eax, eax
    mov [rbp-48], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
.L5:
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
    jl .L7
    jmp .L6
.L7:
    push qword [rbp-40]
    push qword [rbp-48]
    call f_jr_aget ; jsig II>I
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
    inc qword [rbp-48]
    xor eax, eax
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L9:
    cmp qword [rbp-80], 0
    jnz .L11
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
.L11:
    mov qword [rbp-80], 0
    push qword [rbp-8]
    mov rax, [rbp-72]
    push rax
    push qword [rbp-64]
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
    jnz .L12
    jmp .L10
.L12:
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aset ; jsig III>I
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
    jmp .L9
.L10:
    cmp qword [g_jexc], 0
    je .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L14:
    jmp .L5
.L6:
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
    push qword [rbp+32]
    push 1
    call f_GDMarchingField__uset_dirty ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push 1
    call f_GDMarchingField__uset_hitboxesDirty ; jsig II>I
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
; jstr e9ab10c0c11446c07cd8 8 65 100 100 105 116 105 111 110
; jstr 55b1e6d52acf2fa74d3d 11 83 117 98 116 114 97 99 116 105 111 110
; jstr 2155db7f3862f3e2e238 14 77 117 108 116 105 112 108 105 99 97 116 105 111 110
; jstr 748125d20fa76d30354f 7 77 105 110 105 109 117 109
f_GDMarchingField__s_combine_3__pDDS: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 48
    call f_GDMarchingField__clinit ; jsig >I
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
    push qword [rbp-32]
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
    lea rax, [jlso_e9ab10c0c11446c07cd8]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-8]
    mov rax, [rbp-16]
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L5
.L4:
    push qword [rbp-48]
    lea rax, [jlso_55b1e6d52acf2fa74d3d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp-8]
    mov rax, [rbp-16]
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L7
.L6:
    push qword [rbp-48]
    lea rax, [jlso_2155db7f3862f3e2e238]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp-8]
    mov rax, [rbp-16]
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L9
.L8:
    push qword [rbp-48]
    lea rax, [jlso_748125d20fa76d30354f]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L11
.L10:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
.L9:
.L7:
.L5:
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
f_GDMarchingField__m_hill_7__pDDDDDDS: ; jsig IIIIIIII>I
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
    push qword [rbp-8]
    mov rax, [rbp+72]
    push rax
    call f_GDMarchingField__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L4
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-40]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L2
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
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-32]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_Math__s_log_1 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+72]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+72]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-40]
    mov rcx, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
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
    mov rax, [rbp-40]
    mov rcx, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-88], rax
    push 0
    mov rax, [rbp-16]
    mov rcx, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+72]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
    add rsp, 8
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
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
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
    call f_jm_columns_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    mov rax, [rbp-16]
    mov rcx, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+72]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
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
    push 0
    mov rax, [rbp-24]
    mov rcx, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+72]
    call f_GDMarchingField__uget_cellHeight ; jsig I>I
    add rsp, 8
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
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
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
    push qword [rbp+72]
    call f_jm_rows_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    mov rax, [rbp-24]
    mov rcx, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+72]
    call f_GDMarchingField__uget_cellHeight ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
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
    mov rax, [rbp-112]
    mov [rbp-128], rax
    mov rax, 1
    mov [rbp-136], rax
.L12:
    cmp qword [rbp-136], 0
    jnz .L14
    mov rax, [rbp-128]
    add rax, 1
    movsxd rax, eax
    mov [rbp-128], rax
.L14:
    mov qword [rbp-136], 0
    mov rax, [rbp-128]
    cmp rax, [rbp-120]
    jle .L15
    jmp .L13
.L15:
    mov rax, [rbp-128]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+72]
    call f_GDMarchingField__uget_cellHeight ; jsig I>I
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
    mov [rbp-144], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, [rbp-96]
    mov [rbp-152], rax
    mov rax, 1
    mov [rbp-160], rax
.L16:
    cmp qword [rbp-160], 0
    jnz .L18
    mov rax, [rbp-152]
    add rax, 1
    movsxd rax, eax
    mov [rbp-152], rax
.L18:
    mov qword [rbp-160], 0
    mov rax, [rbp-152]
    cmp rax, [rbp-104]
    jle .L19
    jmp .L17
.L19:
    mov rax, [rbp-152]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-16]
    push rax
    push qword [rbp+72]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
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
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, 4607182418800017408 ; 1.0
    push rax
    mov rax, 1024
    imul rax, rax, 1024
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-168]
    mov rcx, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-144]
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
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    mov [rbp-176], rax
    mov rax, [rbp-48]
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-176]
    btc rax, 63
    mov rcx, [rbp-80]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_exp_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-184], rax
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
    push qword [rbp+72]
    push qword [rbp-152]
    push qword [rbp-128]
    push qword [rbp+72]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-152]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-184]
    push qword [rbp-64]
    call f_GDMarchingField__s_combine_3__hDDS__xdouble_double_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_setGridValue_3__hIID__xint_int_double ; jsig IIII>I
    add rsp, 32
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
    jmp .L16
.L17:
    jmp .L12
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
f_GDMarchingField__m_normal_3__pDDI: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-16]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    ja .L4
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-24]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    ja .L4
    mov rax, [rbp-16]
    push rax
    push qword [rbp+40]
    call f_GDMarchingField__uget_width ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    ja .L4
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDMarchingField__uget_height ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L2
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
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_jm_rows_0 ; jsig I>I
    add rsp, 8
    cmp rax, 3
    jl .L8
    push qword [rbp+40]
    call f_jm_columns_0 ; jsig I>I
    add rsp, 8
    cmp rax, 3
    jge .L6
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
    cmp qword [rbp-32], 2
    jne .L9
    mov rax, 1
    jmp .L10
.L9:
    xor eax, eax
.L10:
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L11
.L5:
    cmp qword [g_jexc], 0
    je .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
.L11:
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+40]
    call f_jm_columns_0 ; jsig I>I
    add rsp, 8
    sub rax, 2
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-16]
    push rax
    push qword [rbp+40]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
    add rsp, 8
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
    mov [rbp-40], rax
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
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+40]
    call f_jm_rows_0 ; jsig I>I
    add rsp, 8
    sub rax, 2
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+40]
    call f_GDMarchingField__uget_cellHeight ; jsig I>I
    add rsp, 8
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
    mov [rbp-48], rax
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
    push qword [rbp-40]
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-48]
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-72], rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-80], rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-88], rax
    mov rax, [rbp-64]
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L15:
    cmp qword [rbp-104], 0
    jnz .L17
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L17:
    mov qword [rbp-104], 0
    push qword [rbp-8]
    mov rax, [rbp-96]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-48]
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L19
    mov eax, 1
    jmp .L20
.L19:
    xor eax, eax
.L20:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L18
    jmp .L16
.L18:
    mov rax, [rbp-56]
    mov [rbp-112], rax
    mov rax, 1
    mov [rbp-120], rax
.L21:
    cmp qword [rbp-120], 0
    jnz .L23
    mov rax, [rbp-112]
    add rax, 1
    movsxd rax, eax
    mov [rbp-112], rax
.L23:
    mov qword [rbp-120], 0
    push qword [rbp-8]
    mov rax, [rbp-112]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-40]
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L25
    mov eax, 1
    jmp .L26
.L25:
    xor eax, eax
.L26:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L24
    jmp .L22
.L24:
    push qword [rbp+40]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-112]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-128], rax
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
    push qword [rbp+40]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-112]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-128]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-136], rax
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
    push qword [rbp+40]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-96]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-112]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-128]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-144], rax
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
    push qword [rbp+40]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-96]
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-112]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-128]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-152], rax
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
    push qword [rbp+40]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-112]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-128]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-160], rax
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
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-136]
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-168], rax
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
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-144]
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-176], rax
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
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-152]
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-184], rax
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
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-160]
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-192], rax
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
    mov rax, [rbp-112]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-96]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    mov [rbp-200], rax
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
    mov rax, [rbp-200]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L37
    jne .L37
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L38
.L37:
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-200]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
.L38:
    mov [rbp-208], rax
    mov rax, [rbp-136]
    mov rcx, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-144]
    mov rcx, [rbp-176]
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
    push rax
    mov rax, [rbp-184]
    mov rcx, [rbp-192]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-208]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-72], rax
    mov rax, [rbp-152]
    mov rcx, [rbp-184]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-160]
    mov rcx, [rbp-192]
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
    push rax
    mov rax, [rbp-168]
    mov rcx, [rbp-176]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-208]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-80]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-80], rax
    mov rax, [rbp-168]
    mov rcx, [rbp-176]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-184]
    mov rcx, [rbp-192]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-208]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-88], rax
    jmp .L21
.L22:
    cmp qword [g_jexc], 0
    je .L39
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L39:
    jmp .L15
.L16:
    cmp qword [g_jexc], 0
    je .L40
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L40:
    mov rax, [rbp-72]
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-80]
    mov rcx, [rbp-80]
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
    mov rax, [rbp-88]
    mov rcx, [rbp-88]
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
    call f_Math__s_sqrt_1 ; jsig I>I
    add rsp, 8
    mov [rbp-96], rax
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
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-96]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L42
    jne .L42
    push qword [rbp-8]
    cmp qword [rbp-32], 2
    jne .L43
    mov rax, 1
    jmp .L44
.L43:
    xor eax, eax
.L44:
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L42:
    push qword [rbp-8]
    cmp qword [rbp-32], 0
    jne .L45
    mov rax, [rbp-72]
    jmp .L46
.L45:
    cmp qword [rbp-32], 1
    jne .L47
    mov rax, [rbp-80]
    jmp .L48
.L47:
    mov rax, [rbp-88]
.L48:
.L46:
    mov rcx, [rbp-96]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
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
f_GDMarchingField__m_merge_2__pOS__xGDMarchingField_String: ; jsig III>I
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
    mov rax, [rbp+32]
    push rax
    call f_GDMarchingField__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L4
    mov rax, [rbp-16]
    push rax
    call f_GDMarchingField__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L2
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
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_values__of_org_dallbinary_dgame_dlayer_dGDMarchingField ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-32], rax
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
    push qword [rbp+32]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_values__of_org_dallbinary_dgame_dlayer_dGDMarchingField ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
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
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    mov rax, 1
    mov [rbp-72], rax
.L9:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-72], 0
    jnz .L11
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L11:
    mov qword [rbp-72], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-32]
    jl .L12
    jmp .L10
.L12:
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
    push qword [rbp+32]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
    push qword [rbp-88]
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
    call f_jgetf_values__of_org_dallbinary_dgame_dlayer_dGDMarchingField ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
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
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L14:
    xor eax, eax
    mov [rbp-104], rax
    mov rax, 1
    mov [rbp-112], rax
.L15:
    cmp qword [rbp-112], 0
    jnz .L17
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    mov [rbp-104], rax
.L17:
    mov qword [rbp-112], 0
    mov rax, [rbp-104]
    cmp rax, [rbp-40]
    jl .L18
    jmp .L16
.L18:
    push qword [rbp-88]
    push qword [rbp-104]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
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
    push qword [rbp-96]
    push qword [rbp-104]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-128], rax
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
    push qword [rbp-88]
    push qword [rbp-104]
    push qword [rbp-120]
    push qword [rbp-128]
    push qword [rbp-24]
    call f_GDMarchingField__s_combine_3__hDDS__xdouble_double_String ; jsig III>I
    add rsp, 24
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
    push qword [rbp-8]
    push qword [rbp-88]
    push qword [rbp-104]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-120]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L25
    je .L23
.L25:
    mov eax, 1
    jmp .L24
.L23:
    xor eax, eax
.L24:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L22
    push qword [rbp+32]
    push 1
    call f_GDMarchingField__uset_dirty ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push 1
    call f_GDMarchingField__uset_hitboxesDirty ; jsig II>I
    add rsp, 16
    jmp .L26
.L22:
    cmp qword [g_jexc], 0
    je .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L27:
.L26:
    jmp .L15
.L16:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L9
.L10:
    push qword [rbp-48]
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
f_GDMarchingField__m_clear_0: ; jsig I>I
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
    mov rax, 1
    push rax
    push qword [rbp+16]
    call f_GDMarchingField__uget_width ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+16]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-16], rax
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
    mov rax, 1
    push rax
    push qword [rbp+16]
    call f_GDMarchingField__uget_height ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+16]
    call f_GDMarchingField__uget_cellHeight ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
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
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-24]
    jne .L6
    push qword [rbp+16]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-16]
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
    push qword [rbp+16]
    push qword [rbp-24]
    push qword [rbp-16]
    call f_jr_newArray2P ; jsig II>I
    add rsp, 16
    push rax
    call f_GDMarchingField__uset_values ; jsig II>I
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
    jmp .L8
.L3:
    cmp qword [g_jexc], 0
    je .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L10
.L9:
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    push qword [rbp+16]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    xor eax, eax
    mov [rbp-48], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
.L12:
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
    jl .L14
    jmp .L13
.L14:
    push qword [rbp-40]
    push qword [rbp-48]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
    push qword [rbp-64]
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
    inc qword [rbp-48]
    push qword [rbp-64]
    xor eax, eax
    push rax
    call f_Arrays__s_fill_2__hAD ; jsig II>I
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
    jmp .L12
.L13:
    push qword [rbp-32]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
.L10:
.L8:
    push qword [rbp+16]
    push 1
    call f_GDMarchingField__uset_dirty ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push 1
    call f_GDMarchingField__uset_hitboxesDirty ; jsig II>I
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
f_GDMarchingField__init_4: ; jsig IIIII>I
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
    push qword [rbp+48]
    call f_GDMarchingField__initFields ; jsig I>I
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
    push qword [rbp+48]
    push qword [rbp-16]
    call f_GDMarchingField__uset_width ; jsig II>I
    add rsp, 16
    push qword [rbp+48]
    push qword [rbp-24]
    call f_GDMarchingField__uset_height ; jsig II>I
    add rsp, 16
    push qword [rbp+48]
    push 1
    push qword [rbp-32]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDMarchingField__uset_cellWidth ; jsig II>I
    add rsp, 16
    push qword [rbp+48]
    push 1
    push qword [rbp-40]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDMarchingField__uset_cellHeight ; jsig II>I
    add rsp, 16
    push qword [rbp+48]
    mov rax, 1
    push rax
    mov rax, [rbp-24]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+48]
    call f_GDMarchingField__uget_cellHeight ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, 1
    push rax
    mov rax, [rbp-16]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+48]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_newArray2P ; jsig II>I
    add rsp, 16
    push rax
    call f_GDMarchingField__uset_values ; jsig II>I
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
f_GDMarchingField__new_4: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDMarchingField__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDMarchingField
    push jsize_GDMarchingField
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+40]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDMarchingField__init_4 ; jsig IIIII>I
    add rsp, 40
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
f_GDMarchingField__m_stroke_7__pDDDDDDZ: ; jsig IIIIIIII>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-64]
    push 0
    call f_jm_stroke_8__hDDDDDDZZ__xdouble_double_double_double_double_double_boolean_boolean ; jsig IIIIIIIII>I
    add rsp, 72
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
f_GDMarchingField__m_stroke_8__pDDDDDDZZ: ; jsig IIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 248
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
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jae .L4
    mov rax, [rbp+80]
    push rax
    call f_GDMarchingField__sget_EMPTY ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L2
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
    mov rax, [rbp-32]
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-80], rax
    mov rax, [rbp-40]
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-88], rax
    mov rax, [rbp-80]
    mov rcx, [rbp-80]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-88]
    mov rcx, [rbp-88]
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
    mov [rbp-96], rax
    mov rax, [rbp-48]
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-104], rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-56]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L7
    call f_Double__sget_POSITIVE_INFINITY ; jsig >I
    jmp .L8
.L7:
    mov rax, [rbp-56]
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
.L8:
    mov [rbp-112], rax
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
    push 0
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-112]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+80]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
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
    push qword [rbp+80]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-112]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+80]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
    add rsp, 8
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
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-128], rax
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
    push 0
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-112]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+80]
    call f_GDMarchingField__uget_cellHeight ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-136], rax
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
    push qword [rbp+80]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    mov rcx, [rbp-112]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+80]
    call f_GDMarchingField__uget_cellHeight ; jsig I>I
    add rsp, 8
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
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-144], rax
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
    mov rax, [rbp-136]
    mov [rbp-152], rax
    mov rax, 1
    mov [rbp-160], rax
.L14:
    cmp qword [rbp-160], 0
    jnz .L16
    mov rax, [rbp-152]
    add rax, 1
    movsxd rax, eax
    mov [rbp-152], rax
.L16:
    mov qword [rbp-160], 0
    mov rax, [rbp-152]
    cmp rax, [rbp-144]
    jle .L17
    jmp .L15
.L17:
    mov rax, [rbp-152]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+80]
    call f_GDMarchingField__uget_cellHeight ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, [rbp-120]
    mov [rbp-176], rax
    mov rax, 1
    mov [rbp-184], rax
.L18:
    cmp qword [rbp-184], 0
    jnz .L20
    mov rax, [rbp-176]
    add rax, 1
    movsxd rax, eax
    mov [rbp-176], rax
.L20:
    mov qword [rbp-184], 0
    mov rax, [rbp-176]
    cmp rax, [rbp-128]
    jle .L21
    jmp .L19
.L21:
    mov rax, [rbp-176]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+80]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-192], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-96]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L22
    jne .L22
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L23
.L22:
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-192]
    mov rcx, [rbp-80]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-168]
    mov rcx, [rbp-88]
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
    mov rcx, [rbp-96]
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
.L23:
    mov [rbp-200], rax
    mov rcx, [rbp-80]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-192]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-208], rax
    mov rax, [rbp-200]
    mov rcx, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-216], rax
    mov rax, [rbp-208]
    mov rcx, [rbp-208]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-216]
    mov rcx, [rbp-216]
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
    mov [rbp-224], rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L24
    mov rax, [rbp-56]
    mov rcx, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-104]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-224]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L24
    jmp .L18
.L24:
    push qword [rbp+80]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-152]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-176]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-232], rax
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
    mov rax, [rbp-104]
    push rax
    push qword [rbp-224]
    mov rax, 4517329193108106637 ; 0.000001
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-240], rax
    cmp qword [rbp-64], 0
    jz .L26
    push qword [rbp-232]
    mov rax, [rbp-224]
    mov rcx, [rbp-104]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    jmp .L27
.L26:
    cmp qword [rbp-72], 0
    jz .L28
    mov rax, [rbp-232]
    mov rcx, [rbp-240]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    jmp .L29
.L28:
    push qword [rbp-232]
    push qword [rbp-240]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
.L29:
.L27:
    mov [rbp-248], rax
    mov rax, [rbp-232]
    mov rcx, [rbp-248]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L31
    je .L30
.L31:
    push qword [rbp+80]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-152]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-176]
    push qword [rbp-248]
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    push qword [rbp+80]
    push 1
    call f_GDMarchingField__uset_dirty ; jsig II>I
    add rsp, 16
    push qword [rbp+80]
    push 1
    call f_GDMarchingField__uset_hitboxesDirty ; jsig II>I
    add rsp, 16
.L30:
    jmp .L18
.L19:
    jmp .L14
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
f_GDMarchingField__m_spans_1__pZ: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 232
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    cmp qword [rbp-16], 0
    jz .L1
    push qword [rbp+24]
    call f_GDMarchingField__uget_height ; jsig I>I
    add rsp, 8
    jmp .L2
.L1:
    push qword [rbp+24]
    call f_GDMarchingField__uget_width ; jsig I>I
    add rsp, 8
.L2:
    mov [rbp-24], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    cmp qword [rbp-16], 0
    jz .L3
    push qword [rbp+24]
    call f_GDMarchingField__uget_width ; jsig I>I
    add rsp, 8
    jmp .L4
.L3:
    push qword [rbp+24]
    call f_GDMarchingField__uget_height ; jsig I>I
    add rsp, 8
.L4:
    mov [rbp-32], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    cmp qword [rbp-16], 0
    jz .L5
    push qword [rbp+24]
    call f_GDMarchingField__uget_cellHeight ; jsig I>I
    add rsp, 8
    jmp .L6
.L5:
    push qword [rbp+24]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
    add rsp, 8
.L6:
    mov [rbp-40], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    cmp qword [rbp-16], 0
    jz .L7
    push qword [rbp+24]
    call f_GDMarchingField__uget_cellWidth ; jsig I>I
    add rsp, 8
    jmp .L8
.L7:
    push qword [rbp+24]
    call f_GDMarchingField__uget_cellHeight ; jsig I>I
    add rsp, 8
.L8:
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    cmp qword [rbp-16], 0
    jz .L9
    mov rax, 1
    jmp .L10
.L9:
    xor eax, eax
.L10:
    mov [rbp-56], rax
    cmp qword [rbp-16], 0
    jz .L11
    push qword [rbp+24]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    jmp .L12
.L11:
    push qword [rbp+24]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
.L12:
    sub rax, 1
    movsxd rax, eax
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
    cmp qword [rbp-16], 0
    jz .L14
    push qword [rbp+24]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    jmp .L15
.L14:
    push qword [rbp+24]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
.L15:
    sub rax, 1
    movsxd rax, eax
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
    cmp qword [rbp-16], 0
    jnz .L17
    push qword [rbp+24]
    call f_GDMarchingField__uget_outside ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L17
    mov eax, 1
    jmp .L18
.L17:
    xor eax, eax
.L18:
    mov [rbp-80], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push 128
    call f_jr_newArrayP ; jsig I>I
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
    jz .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
    xor eax, eax
    mov [rbp-104], rax
    xor eax, eax
    mov [rbp-112], rax
    mov rax, 1
    mov [rbp-120], rax
.L20:
    cmp qword [rbp-120], 0
    jnz .L22
    mov rax, [rbp-112]
    add rax, 2
    movsxd rax, eax
    mov [rbp-112], rax
.L22:
    mov qword [rbp-120], 0
    mov rax, [rbp-112]
    cmp rax, [rbp-32]
    jl .L23
    jmp .L21
.L23:
    mov rax, [rbp-112]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-128], rax
    cmp rax, [rbp-72]
    jl .L24
    jmp .L21
.L24:
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-112]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-48]
    call f_jr_fmod ; jsig DD>D
    add rsp, 16
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    mov [rbp-136], rax
    mov rax, -1
    mov [rbp-144], rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov [rbp-152], rax
    xor eax, eax
    mov [rbp-160], rax
    xor eax, eax
    mov [rbp-168], rax
    mov rax, 1
    mov [rbp-176], rax
.L25:
    cmp qword [rbp-176], 0
    jnz .L27
    mov rax, [rbp-168]
    add rax, 1
    movsxd rax, eax
    mov [rbp-168], rax
.L27:
    mov qword [rbp-176], 0
    mov rax, [rbp-168]
    cmp rax, [rbp-64]
    jle .L28
    jmp .L26
.L28:
    cmp qword [rbp-16], 0
    jz .L29
    push qword [rbp+24]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-168]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-128]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    jmp .L30
.L29:
    push qword [rbp+24]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-128]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-168]
    call f_jr_aget ; jsig II>I
    add rsp, 16
.L30:
    mov [rbp-184], rax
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
    cmp qword [rbp-16], 0
    jz .L32
    push qword [rbp+24]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-168]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-128]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    jmp .L33
.L32:
    push qword [rbp+24]
    call f_GDMarchingField__uget_values ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-128]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-168]
    call f_jr_aget ; jsig II>I
    add rsp, 16
.L33:
    mov [rbp-192], rax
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
    mov rax, [rbp-192]
    mov rcx, [rbp-184]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-136]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-184]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-200], rax
    mov rax, [rbp-80]
    push rax
    mov rax, [rbp-200]
    push rax
    push qword [rbp+24]
    call f_GDMarchingField__uget_threshold ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L35
    mov eax, 1
    jmp .L36
.L35:
    xor eax, eax
.L36:
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    mov [rbp-208], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, [rbp-208]
    cmp rax, [rbp-160]
    jne .L38
    cmp qword [rbp-208], 0
    jz .L37
    mov rax, [rbp-168]
    cmp rax, [rbp-64]
    jne .L37
.L38:
    xor eax, eax
    mov [rbp-216], rax
    cmp qword [rbp-208], 0
    jz .L39
    cmp qword [rbp-160], 0
    jz .L39
    mov rax, [rbp-24]
    mov [rbp-216], rax
    jmp .L40
.L39:
    cmp qword [rbp-168], 0
    jne .L41
    mov qword [rbp-216], 0
    jmp .L42
.L41:
    lea rax, [rbp-216]
    push rax
    push qword [rbp-24]
    mov rax, [rbp-168]
    sub rax, 1
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+24]
    call f_GDMarchingField__uget_threshold ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-152]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-200]
    mov rcx, [rbp-152]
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
    mov rcx, [rbp-40]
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
    push rax
    call f_jasg ; jsig II>I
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
.L40:
    cmp qword [rbp-208], 0
    jz .L44
    cmp qword [rbp-160], 0
    jnz .L44
    mov rax, [rbp-216]
    mov [rbp-144], rax
.L44:
    mov rax, [rbp-208]
    mov [rbp-160], rax
    cmp qword [rbp-208], 0
    jz .L46
    mov rax, [rbp-168]
    cmp rax, [rbp-64]
    jne .L45
.L46:
    push qword [rbp-8]
    mov rax, [rbp-104]
    add rax, 4
    movsxd rax, eax
    push rax
    push qword [rbp-88]
    call f_jr_alen ; jsig I>I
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
    jz .L47
    push qword [rbp-96]
    lea rax, [rbp-88]
    push rax
    push qword [rbp-88]
    push qword [rbp-88]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    imul rax, rax, 2
    movsxd rax, eax
    push rax
    call f_Arrays__s_copyOf_2__hAI__xintA_int ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lset ; jsig III>I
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
    jmp .L49
.L47:
    cmp qword [g_jexc], 0
    je .L50
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L50:
.L49:
    cmp qword [rbp-208], 0
    jz .L51
    mov rax, [rbp-24]
    jmp .L52
.L51:
    mov rax, [rbp-216]
.L52:
    mov [rbp-224], rax
    push 2
    mov rax, [rbp-32]
    sub rax, [rbp-112]
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-232], rax
    mov rax, [rbp-224]
    cmp rax, [rbp-144]
    jne .L53
    mov rax, [rbp-200]
    mov [rbp-152], rax
    jmp .L25
.L53:
    push qword [rbp-8]
    cmp qword [rbp-104], 4
    jl .L55
    push qword [rbp-88]
    mov rax, [rbp-104]
    sub rax, 4
    movsxd rax, eax
    add rax, [rbp-56]
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cmp rax, [rbp-144]
    jne .L55
    push qword [rbp-88]
    mov rax, [rbp-104]
    sub rax, 2
    movsxd rax, eax
    add rax, [rbp-56]
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-224]
    sub rax, [rbp-144]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L55
    push qword [rbp-88]
    mov rax, [rbp-104]
    sub rax, 3
    movsxd rax, eax
    sub rax, [rbp-56]
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-88]
    mov rax, [rbp-104]
    sub rax, 1
    movsxd rax, eax
    sub rax, [rbp-56]
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    cmp rax, [rbp-112]
    jne .L55
    mov eax, 1
    jmp .L56
.L55:
    xor eax, eax
.L56:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L54
    push qword [rbp-88]
    mov rax, [rbp-104]
    sub rax, 1
    movsxd rax, eax
    sub rax, [rbp-56]
    movsxd rax, eax
    push rax
    push qword [rbp-88]
    mov rax, [rbp-104]
    sub rax, 1
    movsxd rax, eax
    sub rax, [rbp-56]
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    add rax, [rbp-232]
    movsxd rax, eax
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    mov rax, [rbp-200]
    mov [rbp-152], rax
    jmp .L25
    jmp .L58
.L54:
    cmp qword [g_jexc], 0
    je .L59
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L59:
.L58:
    push qword [rbp-88]
    lea rax, [rbp-104]
    push rax
    call f_jr_postinc ; jsig I>I
    add rsp, 8
    push rax
    cmp qword [rbp-16], 0
    jz .L60
    mov rax, [rbp-112]
    jmp .L61
.L60:
    mov rax, [rbp-144]
.L61:
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L62
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L62:
    push qword [rbp-88]
    lea rax, [rbp-104]
    push rax
    call f_jr_postinc ; jsig I>I
    add rsp, 8
    push rax
    cmp qword [rbp-16], 0
    jz .L63
    mov rax, [rbp-144]
    jmp .L64
.L63:
    mov rax, [rbp-112]
.L64:
    push rax
    call f_jr_aset ; jsig III>I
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
    push qword [rbp-88]
    lea rax, [rbp-104]
    push rax
    call f_jr_postinc ; jsig I>I
    add rsp, 8
    push rax
    cmp qword [rbp-16], 0
    jz .L66
    mov rax, [rbp-232]
    jmp .L67
.L66:
    mov rax, [rbp-224]
    sub rax, [rbp-144]
    movsxd rax, eax
.L67:
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L68
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L68:
    push qword [rbp-88]
    lea rax, [rbp-104]
    push rax
    call f_jr_postinc ; jsig I>I
    add rsp, 8
    push rax
    cmp qword [rbp-16], 0
    jz .L69
    mov rax, [rbp-224]
    sub rax, [rbp-144]
    movsxd rax, eax
    jmp .L70
.L69:
    mov rax, [rbp-232]
.L70:
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L71
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L71:
.L45:
.L37:
    mov rax, [rbp-200]
    mov [rbp-152], rax
    jmp .L25
.L26:
    jmp .L20
.L21:
    push qword [rbp-8]
    push qword [rbp-88]
    push qword [rbp-104]
    call f_Arrays__s_copyOf_2__hAI__xintA_int ; jsig II>I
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
f_GDMarchingField__m_draw_0: ; jsig I>I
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
    call f_GDMarchingField__uget_dirty ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+16]
    push qword [rbp+16]
    push 0
    call f_jm_spans_1__hZ__xboolean__of_org_dallbinary_dgame_dlayer_dGDMarchingField ; jsig II>I
    add rsp, 16
    push rax
    call f_GDMarchingField__uset_runs ; jsig II>I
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
    push qword [rbp+16]
    call f_GDMarchingField__uget_pixels ; jsig I>I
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
    jz .L3
    push qword [rbp+16]
    call f_GDMarchingField__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_Arrays__s_fill_2__hAI ; jsig II>I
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
    push qword [rbp+16]
    call f_GDMarchingField__uget_height ; jsig I>I
    add rsp, 8
    push rax
    call f_GDMarchingField__uset_firstRow ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+16]
    push 0
    call f_GDMarchingField__uset_lastRow ; jsig II>I
    add rsp, 16
    xor eax, eax
    mov [rbp-16], rax
    mov rax, 1
    mov [rbp-24], rax
.L5:
    cmp qword [rbp-24], 0
    jnz .L7
    mov rax, [rbp-16]
    add rax, 4
    movsxd rax, eax
    mov [rbp-16], rax
.L7:
    mov qword [rbp-24], 0
    push qword [rbp-8]
    mov rax, [rbp-16]
    push rax
    push qword [rbp+16]
    call f_GDMarchingField__uget_runs ; jsig I>I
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
    jnz .L8
    jmp .L6
.L8:
    push qword [rbp+16]
    call f_GDMarchingField__uget_runs ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-16]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-32], rax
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
    mov rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GDMarchingField__uget_runs ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-16]
    add rax, 3
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-40], rax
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDMarchingField__uget_firstRow ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    call f_GDMarchingField__uset_firstRow ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDMarchingField__uget_lastRow ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDMarchingField__uset_lastRow ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, [rbp-32]
    mov [rbp-48], rax
    mov rax, 1
    mov [rbp-56], rax
.L11:
    cmp qword [rbp-56], 0
    jnz .L13
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    mov [rbp-48], rax
.L13:
    mov qword [rbp-56], 0
    mov rax, [rbp-48]
    cmp rax, [rbp-40]
    jl .L14
    jmp .L12
.L14:
    push qword [rbp+16]
    call f_GDMarchingField__uget_width ; jsig I>I
    add rsp, 8
    imul rax, [rbp-48]
    movsxd rax, eax
    push rax
    push qword [rbp+16]
    call f_GDMarchingField__uget_runs ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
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
    jz .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
    push qword [rbp+16]
    call f_GDMarchingField__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    mov rax, [rbp-64]
    push rax
    push qword [rbp+16]
    call f_GDMarchingField__uget_runs ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-16]
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+16]
    call f_GDMarchingField__uget_fill ; jsig I>I
    add rsp, 8
    push rax
    call f_Arrays__s_fill_4__hAIII ; jsig IIII>I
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
    jmp .L11
.L12:
    jmp .L5
.L6:
    cmp qword [g_jexc], 0
    je .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
    jmp .L18
.L3:
    cmp qword [g_jexc], 0
    je .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
.L18:
    push qword [rbp+16]
    push 0
    call f_GDMarchingField__uset_dirty ; jsig II>I
    add rsp, 16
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
f_GDMarchingField__m_updateHitboxes_0: ; jsig I>I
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
    call f_GDMarchingField__uget_hitboxesDirty ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+16]
    push qword [rbp+16]
    push 1
    call f_jm_spans_1__hZ__xboolean__of_org_dallbinary_dgame_dlayer_dGDMarchingField ; jsig II>I
    add rsp, 16
    push rax
    call f_GDMarchingField__uset_bounds ; jsig II>I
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
    call f_GDMarchingField__uset_hitboxesDirty ; jsig II>I
    add rsp, 16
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
f_GDMarchingField__m_hitboxes_0: ; jsig I>I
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
    call f_GDMarchingField__uget_bounds ; jsig I>I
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
f_GDMarchingField__m_paintFill_1__pO__xGraphics: ; jsig II>I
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
    call f_GDMarchingField__uget_lastRow ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDMarchingField__uget_firstRow ; jsig I>I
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
    jz .L1
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDMarchingField__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDMarchingField__uget_firstRow ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDMarchingField__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+24]
    call f_GDMarchingField__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp+24]
    call f_GDMarchingField__uget_firstRow ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDMarchingField__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDMarchingField__uget_lastRow ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDMarchingField__uget_firstRow ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    push 1
    call f_jm_drawRGB_8__hAIIIIIIZ__xintA_int_int_int_int_int_int_boolean ; jsig IIIIIIIII>I
    add rsp, 72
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
f_GDMarchingField__m_paint_4__pOOII__xGraphics_GDWorldImage_int_int: ; jsig IIIII>I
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
    mov rax, [rbp+40]
    mov [rbp-16], rax
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    push qword [rbp+48]
    call f_GDMarchingField__uget_runs ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L1:
    cmp qword [rbp-64], 0
    jnz .L3
    mov rax, [rbp-56]
    add rax, 4
    movsxd rax, eax
    mov [rbp-56], rax
.L3:
    mov qword [rbp-64], 0
    push qword [rbp-8]
    mov rax, [rbp-56]
    push rax
    push qword [rbp-48]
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
    jnz .L4
    jmp .L2
.L4:
    push qword [rbp-24]
    push qword [rbp-16]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-48]
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-48]
    mov rax, [rbp-56]
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-48]
    mov rax, [rbp-56]
    add rax, 3
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_region_7__hOIIIIII__xGraphics_int_int_int_int_int_int ; jsig IIIIIIII>I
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
    jmp .L1
.L2:
    cmp qword [g_jexc], 0
    je .L6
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

