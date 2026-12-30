; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDFlash extends Object
; jfield GDFlash kind halfPeriod elapsed duration running original opacity target color tint effect
; jreflect GDFlash kind:18:String halfPeriod:2:double elapsed:2:long duration:2:long running:2:boolean original:2:boolean opacity:2:float target:2:double color:2:BasicColor tint:2:BasicColor effect:2:String
; jprim GDFlash halfPeriod elapsed duration running original opacity target
; jfref GDFlash kind:String color:BasicColor tint:BasicColor effect:String
section .data
g_GDFlash__sinit: dq 0
section .text
f_GDFlash__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDFlash__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDFlash__sinit], 1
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
f_GDFlash__initFields: ; jsig I>I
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
    call f_GDFlash__uset_effect ; jsig II>I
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
f_GDFlash__init_2: ; jsig III>I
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
    call f_GDFlash__initFields ; jsig I>I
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
    call f_GDFlash__uset_kind ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDFlash__uset_halfPeriod ; jsig II>I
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
f_GDFlash__new_2: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDFlash__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDFlash
    push jsize_GDFlash
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDFlash__init_2 ; jsig III>I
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
f_GDFlash__m_running_0: ; jsig I>I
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
    call f_GDFlash__uget_running ; jsig I>I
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
f_GDFlash__m_period_0: ; jsig I>I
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
    call f_GDFlash__uget_halfPeriod ; jsig I>I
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
f_GDFlash__m_period_1__pD: ; jsig II>I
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
    mov rax, 4562254508917369340 ; 0.001
    push rax
    push qword [rbp-16]
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDFlash__uset_halfPeriod ; jsig II>I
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
; jstr e8667a86451721c704a9 11 70 108 97 115 104 69 102 102 101 99 116
; jstr b755affa9cf68e2a1839 5 102 97 108 115 101
f_GDFlash__m_start_6__pOODODS__xGDGameLayer_GDInstructionState_double_BasicColor_double_String: ; jsig IIIIIII>I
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
    push qword [rbp-8]
    push qword [rbp+64]
    call f_GDFlash__uget_running ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp+64]
    call f_GDFlash__uget_effect ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L2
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
    push qword [rbp+64]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_stop_2__hOO__xGDGameLayer_GDInstructionState ; jsig III>I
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
    push qword [rbp+64]
    call f_GDFlash__uget_running ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    push qword [rbp+64]
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_basicColor__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_GDFlash__uset_color ; jsig II>I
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
    push qword [rbp+64]
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_opacity__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_GDFlash__uset_opacity ; jsig II>I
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
    push qword [rbp+64]
    push qword [rbp+64]
    call f_GDFlash__uget_kind ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_e8667a86451721c704a9]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp-24]
    push qword [rbp-16]
    call f_jm_effects_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-56]
    lea rax, [jlso_b755affa9cf68e2a1839]
    shr rax, 3
    push rax
    call f_jm_getOrDefault_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_Boolean__s_parseBoolean_1__hS ; jsig I>I
    add rsp, 8
    jmp .L11
.L10:
    push qword [rbp-16]
    call f_jm_isVisible_0 ; jsig I>I
    add rsp, 8
.L11:
    push rax
    call f_GDFlash__uset_original ; jsig II>I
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
    push qword [rbp+64]
    push 1
    call f_GDFlash__uset_running ; jsig II>I
    add rsp, 16
    push qword [rbp+64]
    push 0
    call f_GDFlash__uset_elapsed ; jsig II>I
    add rsp, 16
.L7:
    push qword [rbp+64]
    push qword [rbp-40]
    call f_GDFlash__uset_tint ; jsig II>I
    add rsp, 16
    push qword [rbp+64]
    push qword [rbp-56]
    call f_GDFlash__uset_effect ; jsig II>I
    add rsp, 16
    push qword [rbp+64]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 255
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-48]
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_GDFlash__uset_target ; jsig II>I
    add rsp, 16
    push qword [rbp+64]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L13
    push qword [rbp+64]
    call f_GDFlash__uget_elapsed ; jsig I>I
    add rsp, 8
    push rax
    push 1
    mov rax, 1000
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    jmp .L14
.L13:
    xor eax, eax
.L14:
    push rax
    call f_GDFlash__uset_duration ; jsig II>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    push 0
    call f_jm_step_3__hOOI__xGDGameLayer_GDInstructionState_int ; jsig IIII>I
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
f_GDFlash__m_stop_2__pOO__xGDGameLayer_GDInstructionState: ; jsig III>I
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
    call f_GDFlash__uget_running ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+32]
    push 0
    call f_GDFlash__uset_running ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    push 0
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jm_apply_4__hOOZD__xGDGameLayer_GDInstructionState_boolean_double__of_org_dallbinary_dgame_dcanvas_dGDFlash ; jsig IIIII>I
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
f_GDFlash__m_step_3__pOOL__xGDGameLayer_GDInstructionState_long: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDFlash__uget_running ; jsig I>I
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
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDFlash__uget_elapsed ; jsig I>I
    add rsp, 8
    add rax, [rbp-32]
    push rax
    call f_GDFlash__uset_elapsed ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDFlash__uget_duration ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L3
    push qword [rbp+40]
    call f_GDFlash__uget_elapsed ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDFlash__uget_duration ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L3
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
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_stop_2__hOO__xGDGameLayer_GDInstructionState ; jsig III>I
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+40]
    call f_GDFlash__uget_elapsed ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    mov rax, 1000
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+40]
    call f_GDFlash__uget_halfPeriod ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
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
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fmod ; jsig DD>D
    add rsp, 16
    mov [rbp-40], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-40]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L6
    mov rax, [rbp-40]
    jmp .L7
.L6:
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
.L7:
    mov [rbp-48], rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L8
    mov rax, 4
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    jmp .L9
.L8:
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-48]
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
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-48]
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
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-48]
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
    subsd xmm0, xmm1
    movq rax, xmm0
.L9:
    mov [rbp-56], rax
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-24]
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-40]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L10
    mov eax, 1
    jmp .L11
.L10:
    xor eax, eax
.L11:
    push rax
    push qword [rbp-56]
    call f_jm_apply_4__hOOZD__xGDGameLayer_GDInstructionState_boolean_double__of_org_dallbinary_dgame_dcanvas_dGDFlash ; jsig IIIII>I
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
; jstr b30d59bb2267684325e7 5 70 108 97 115 104
; jstr dbf11b8d6fa84d125a32 10 70 108 97 115 104 67 111 108 111 114
; jstr 53793b0553c8924e3da4 12 70 108 97 115 104 79 112 97 99 105 116 121
; jstr e8667a86451721c704a9 11 70 108 97 115 104 69 102 102 101 99 116
f_GDFlash__m_apply_4__pOOZD__xGDGameLayer_GDInstructionState_boolean_double: ; jsig IIIII>I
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
    mov rax, [rbp+32]
    mov [rbp-24], rax
    mov rax, [rbp+24]
    mov [rbp-32], rax
    mov rax, [rbp+16]
    mov [rbp-40], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
.L1:
    push qword [rbp+48]
    call f_GDFlash__uget_kind ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_unnull ; jsig I>I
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
    push qword [rbp-56]
    lea rax, [jlso_b30d59bb2267684325e7]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-16]
    mov rax, [rbp-32]
    push rax
    push qword [rbp+48]
    call f_GDFlash__uget_original ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jm_setVisible_1__hZ ; jsig II>I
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
    push qword [rbp-56]
    lea rax, [jlso_dbf11b8d6fa84d125a32]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    cmp qword [rbp-32], 0
    jz .L8
    push qword [rbp+48]
    call f_GDFlash__uget_tint ; jsig I>I
    add rsp, 8
    jmp .L9
.L8:
    push qword [rbp+48]
    call f_GDFlash__uget_color ; jsig I>I
    add rsp, 8
.L9:
    push rax
    call f_jsetf_basicColor__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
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
    push qword [rbp-16]
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_basicColor__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setBasicColor_1__hO ; jsig II>I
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
.L7:
    push qword [rbp-56]
    lea rax, [jlso_53793b0553c8924e3da4]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    push qword [rbp-16]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDFlash__uget_opacity ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDFlash__uget_target ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+48]
    call f_GDFlash__uget_opacity ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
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
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jsetf_opacity__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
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
    push qword [rbp-16]
    push 0
    call f_jm_updateGDObject_1__hL__xlong ; jsig II>I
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
    jmp .L2
    jmp .L16
.L13:
    push qword [rbp-56]
    lea rax, [jlso_e8667a86451721c704a9]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L17
    push qword [rbp-24]
    push qword [rbp-16]
    call f_jm_effects_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+48]
    call f_GDFlash__uget_effect ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp+48]
    call f_GDFlash__uget_original ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_strOfBool ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_put_2__hSS ; jsig III>I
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
    jmp .L2
.L17:
.L16:
.L12:
.L6:
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-48]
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

