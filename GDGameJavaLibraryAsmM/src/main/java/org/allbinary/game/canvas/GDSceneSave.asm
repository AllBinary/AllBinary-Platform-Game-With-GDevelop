; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDSceneSave extends Object
; jfield GDSceneSave settings saveFrame loadFrame lastSave lastLoad saved loaded
; jreflect GDSceneSave settings:18:HashMap saveFrame:2:long loadFrame:2:long lastSave:2:long lastLoad:2:long saved:2:boolean loaded:2:boolean
; jprim GDSceneSave saveFrame loadFrame lastSave lastLoad saved loaded
; jfref GDSceneSave settings:HashMap
section .data
g_GDSceneSave__sinit: dq 0
g_GDSceneSave__sv_DEFAULT: dq 0
section .text
f_GDSceneSave__sget_DEFAULT: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDSceneSave__clinit ; jsig >I
    push qword [g_GDSceneSave__sv_DEFAULT]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDSceneSave__sset_DEFAULT: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDSceneSave__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDSceneSave__sv_DEFAULT]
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
; jstr f0ea926d6636226255bf 7 100 101 102 97 117 108 116
f_GDSceneSave__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDSceneSave__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDSceneSave__sinit], 1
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
    lea rax, [g_GDSceneSave__sv_DEFAULT]
    push rax
    lea rax, [jlso_f0ea926d6636226255bf]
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
f_GDSceneSave__initFields: ; jsig I>I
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
    call f_GDSceneSave__uset_settings ; jsig II>I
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
    push -1
    call f_GDSceneSave__uset_saveFrame ; jsig II>I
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
    call f_GDSceneSave__uset_loadFrame ; jsig II>I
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
    call f_GDSceneSave__uset_lastSave ; jsig II>I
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
    call f_GDSceneSave__uset_lastLoad ; jsig II>I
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
f_GDSceneSave__init_0: ; jsig I>I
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
    call f_GDSceneSave__initFields ; jsig I>I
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
f_GDSceneSave__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDSceneSave__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDSceneSave
    push jsize_GDSceneSave
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDSceneSave__init_0 ; jsig I>I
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
f_GDSceneSave__m_clear_0: ; jsig I>I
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
    push -1
    call f_GDSceneSave__uset_saveFrame ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push -1
    call f_GDSceneSave__uset_loadFrame ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push -1
    call f_GDSceneSave__uset_lastSave ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push -1
    call f_GDSceneSave__uset_lastLoad ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    call f_GDSceneSave__uget_settings ; jsig I>I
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
f_GDSceneSave__m_configure_3__pSZS: ; jsig IIII>I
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
    call f_GDSceneSave__uget_settings ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_GDSceneSave_Profiles__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_put_2__hSO__xString_GDSceneSave_Profiles ; jsig III>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDSceneSave__m_completed_3__pZZL: ; jsig IIII>I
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
    cmp qword [rbp-16], 0
    jz .L1
    push qword [rbp+40]
    call f_GDSceneSave__uget_saveFrame ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-32]
    jne .L3
    push qword [rbp+40]
    call f_GDSceneSave__uget_saved ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-24]
    jne .L3
    mov eax, 1
    jmp .L4
.L3:
    xor eax, eax
.L4:
    jmp .L2
.L1:
    push qword [rbp+40]
    call f_GDSceneSave__uget_loadFrame ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-32]
    jne .L5
    push qword [rbp+40]
    call f_GDSceneSave__uget_loaded ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-24]
    jne .L5
    mov eax, 1
    jmp .L6
.L5:
    xor eax, eax
.L6:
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
f_GDSceneSave__m_elapsed_2__pZL: ; jsig III>I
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
    cmp qword [rbp-16], 0
    jz .L1
    push qword [rbp+32]
    call f_GDSceneSave__uget_lastSave ; jsig I>I
    add rsp, 8
    jmp .L2
.L1:
    push qword [rbp+32]
    call f_GDSceneSave__uget_lastLoad ; jsig I>I
    add rsp, 8
.L2:
    mov [rbp-32], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    cmp qword [rbp-32], 0
    jge .L3
    mov rax, -1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L4
.L3:
    mov rax, [rbp-24]
    sub rax, [rbp-32]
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
.L4:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDSceneSave__m_allowed_2__pSS: ; jsig III>I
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
    call f_GDSceneSave__uget_settings ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDSceneSave__uget_settings ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-24]
    call f_jm_allows_1__hS__xString ; jsig II>I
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
    push qword [rbp-24]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L6
    call f_GDSceneSave__sget_DEFAULT ; jsig >I
    push rax
    push qword [rbp-24]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
.L6:
    mov eax, 1
    jmp .L5
.L4:
    xor eax, eax
.L5:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDSceneSave__m_variables_6__pOOOSOZ__xGDInstructionVariables_Any_ArrayList_String_JSONObject_boolean: ; jsig IIIIIII>I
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
    push qword [rbp-48]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    mov rax, [rbp+16]
    mov [rbp-64], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    mov rax, [rbp-32]
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp-80]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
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
    mov [rbp-96], rax
.L3:
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-88]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L5
    jmp .L4
.L5:
    push qword [rbp-88]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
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
    push qword [rbp+64]
    push qword [rbp-104]
    push qword [rbp-40]
    call f_jm_allowed_2__hSS__xString_String__of_org_dallbinary_dgame_dcanvas_dGDSceneSave ; jsig III>I
    add rsp, 24
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    jmp .L3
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
    cmp qword [rbp-64], 0
    jz .L10
    call f_jr_lmark ; jsig >I
    mov [rbp-112], rax
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-104]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    mov [rbp-120], rax
    push qword [rbp-120]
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
    push qword [rbp-120]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Number
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L13
    push qword [rbp-120]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_String
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L13
    push qword [rbp-120]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_Boolean
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
.L13:
    push qword [rbp-48]
    push qword [rbp-104]
    push qword [rbp-120]
    call f_jm_put_2__hSO__xString_Any ; jsig III>I
    add rsp, 24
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
.L12:
    push qword [rbp-112]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L15
.L10:
    push qword [rbp-8]
    push qword [rbp-48]
    push qword [rbp-104]
    call f_jm_has_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-104]
    push qword [rbp-48]
    push qword [rbp-104]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_set_3__hOSU ; jsig IIII>I
    add rsp, 32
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
    jmp .L18
.L16:
    cmp qword [g_jexc], 0
    je .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
.L18:
.L15:
    jmp .L3
.L4:
    push qword [rbp-72]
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 409abe90f6136e29fcf6 1 120
; jstr b9b29f1a9703c8526a76 1 121
; jstr f8fa6c3b1be9e11186ea 5 97 110 103 108 101
; jstr 6844b8b734a246801dc9 9 97 110 105 109 97 116 105 111 110
; jstr 4458292896488237380b 1 122
; jstr 478b6bc6b0556f8fe41b 5 108 97 121 101 114
; jstr 81bc44f8cb8b36e07649 7 118 105 115 105 98 108 101
f_GDSceneSave__s_capture_1__pO: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 88
    call f_GDSceneSave__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    call f_JSONArray__new_0 ; jsig >I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    xor eax, eax
    mov [rbp-40], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    mov rax, 1
    mov [rbp-56], rax
.L2:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-56], 0
    jnz .L4
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
.L4:
    mov qword [rbp-56], 0
    push qword [rbp-8]
    mov rax, [rbp-40]
    push rax
    push qword [rbp-16]
    call f_jgetf_instances__of_org_dallbinary_dgame_dcanvas_dGDExtensionObjectList ; jsig I>I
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
    jnz .L5
    jmp .L3
.L5:
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    push qword [rbp-16]
    call f_jgetf_instances__of_org_dallbinary_dgame_dcanvas_dGDExtensionObjectList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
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
    push qword [rbp-8]
    push qword [rbp-72]
    call f_jm_isDestroyed_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    jmp .L2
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
    push qword [rbp-72]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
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
    call f_JSONObject__new_0 ; jsig >I
    mov [rbp-88], rax
    push qword [rbp-88]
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
    push qword [rbp-88]
    lea rax, [jlso_409abe90f6136e29fcf6]
    shr rax, 3
    push rax
    push qword [rbp-80]
    call f_jm_X_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_put_2__hSI ; jsig III>I
    add rsp, 24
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
    push qword [rbp-88]
    lea rax, [jlso_b9b29f1a9703c8526a76]
    shr rax, 3
    push rax
    push qword [rbp-80]
    call f_jm_Y_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_put_2__hSI ; jsig III>I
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
    push qword [rbp-88]
    lea rax, [jlso_f8fa6c3b1be9e11186ea]
    shr rax, 3
    push rax
    push qword [rbp-80]
    call f_jm_Angle_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_put_2__hSI ; jsig III>I
    add rsp, 24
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
    push qword [rbp-88]
    lea rax, [jlso_6844b8b734a246801dc9]
    shr rax, 3
    push rax
    push qword [rbp-80]
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_put_2__hSI ; jsig III>I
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
    push qword [rbp-88]
    lea rax, [jlso_4458292896488237380b]
    shr rax, 3
    push rax
    push qword [rbp-80]
    call f_jgetf_zOrder__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_put_2__hSI ; jsig III>I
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
    push qword [rbp-88]
    lea rax, [jlso_478b6bc6b0556f8fe41b]
    shr rax, 3
    push rax
    push qword [rbp-80]
    call f_jgetf_gdLayerName__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_put_2__hSS ; jsig III>I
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
    push qword [rbp-88]
    lea rax, [jlso_81bc44f8cb8b36e07649]
    shr rax, 3
    push rax
    push qword [rbp-72]
    call f_jm_isVisible_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_put_2__hSU ; jsig III>I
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
    push qword [rbp-24]
    push qword [rbp-88]
    call f_jm_put_1__hO__xJSONObject ; jsig II>I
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
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L2
.L3:
    push qword [rbp-32]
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
    push qword [rbp-24]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 409abe90f6136e29fcf6 1 120
; jstr b9b29f1a9703c8526a76 1 121
; jstr 478b6bc6b0556f8fe41b 5 108 97 121 101 114
; jstr 4458292896488237380b 1 122
; jstr 6844b8b734a246801dc9 9 97 110 105 109 97 116 105 111 110
; jstr f8fa6c3b1be9e11186ea 5 97 110 103 108 101
; jstr 81bc44f8cb8b36e07649 7 118 105 115 105 98 108 101
f_GDSceneSave__s_restore_3__pOOO: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 120
    call f_GDSceneSave__clinit ; jsig >I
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
    call f_jgetf_instances__of_org_dallbinary_dgame_dcanvas_dGDExtensionObjectList ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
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
    mov rax, 1
    mov [rbp-48], rax
.L2:
    cmp qword [rbp-48], 0
    jnz .L4
    mov rax, [rbp-40]
    sub rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
.L4:
    mov qword [rbp-48], 0
    push qword [rbp-8]
    mov rax, [rbp-40]
    push rax
    push qword [rbp-32]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setge al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L5
    jmp .L3
.L5:
    push qword [rbp-24]
    call f_jgetf_instances__of_org_dallbinary_dgame_dcanvas_dGDExtensionObjectList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    push 1
    call f_jm_setDestroyed_1__hZ__xboolean ; jsig II>I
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
    jmp .L2
.L3:
    cmp qword [g_jexc], 0
    je .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L7:
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
    xor eax, eax
    mov [rbp-48], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L8:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-64], 0
    jnz .L10
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    mov [rbp-48], rax
.L10:
    mov qword [rbp-64], 0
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
    jnz .L11
    jmp .L9
.L11:
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    push qword [rbp-32]
    push qword [rbp-48]
    call f_jm_getJSONObject_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-80]
    lea rax, [jlso_409abe90f6136e29fcf6]
    shr rax, 3
    push rax
    call f_jm_getInt_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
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
    push qword [rbp-80]
    lea rax, [jlso_b9b29f1a9703c8526a76]
    shr rax, 3
    push rax
    call f_jm_getInt_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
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
    push qword [rbp-80]
    lea rax, [jlso_478b6bc6b0556f8fe41b]
    shr rax, 3
    push rax
    call f_jm_getString_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-104]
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
    mov rax, [rbp-48]
    push rax
    push qword [rbp-24]
    call f_jgetf_instances__of_org_dallbinary_dgame_dcanvas_dGDExtensionObjectList ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L16
    push qword [rbp-24]
    call f_jgetf_instances__of_org_dallbinary_dgame_dcanvas_dGDExtensionObjectList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_get_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I>I
    add rsp, 8
    jmp .L17
.L16:
    push qword [rbp-24]
    push qword [rbp-16]
    push qword [rbp-88]
    push qword [rbp-96]
    push qword [rbp-104]
    call f_jm_create_4__hOIIS__xGDInstructionState_int_int_String ; jsig IIIII>I
    add rsp, 40
.L17:
    mov [rbp-112], rax
    push qword [rbp-112]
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
    push qword [rbp-112]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    mov [rbp-120], rax
    push qword [rbp-120]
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
    push qword [rbp-120]
    push qword [rbp-104]
    call f_jsetf_gdLayerName__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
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
    push qword [rbp-120]
    push qword [rbp-80]
    lea rax, [jlso_4458292896488237380b]
    shr rax, 3
    push rax
    call f_jm_getInt_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_zOrder__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II>I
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
    push qword [rbp-112]
    push qword [rbp-88]
    push qword [rbp-96]
    push qword [rbp-120]
    call f_jgetf_zOrder__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_setPosition_3__hIII__xint_int_int ; jsig IIII>I
    add rsp, 32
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
    push qword [rbp-112]
    push 0
    call f_jm_updateGDObject_1__hL__xlong ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp-120]
    push qword [rbp-80]
    lea rax, [jlso_6844b8b734a246801dc9]
    shr rax, 3
    push rax
    call f_jm_getInt_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_setAnimationByIndex_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L24
    push qword [rbp-112]
    call f_jm_resetAnimation_0 ; jsig I>I
    add rsp, 8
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
    jmp .L26
.L24:
    cmp qword [g_jexc], 0
    je .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L27:
.L26:
    push qword [rbp-120]
    push qword [rbp-80]
    lea rax, [jlso_f8fa6c3b1be9e11186ea]
    shr rax, 3
    push rax
    call f_jm_getInt_1__hS ; jsig II>I
    add rsp, 16
    movsx rax, ax
    push rax
    push qword [rbp-112]
    call f_jm_setAngle_2__hIO__xshort_GDGameLayer ; jsig III>I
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
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_hasPhysics_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L29
    push qword [rbp-16]
    call f_jm_physics_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-112]
    call f_jm_restorePlacement_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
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
.L29:
    cmp qword [g_jexc], 0
    je .L32
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L32:
.L31:
    push qword [rbp-112]
    push qword [rbp-80]
    lea rax, [jlso_81bc44f8cb8b36e07649]
    shr rax, 3
    push rax
    call f_jm_getBoolean_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_setVisible_1__hZ ; jsig II>I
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
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L8
.L9:
    push qword [rbp-40]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L34
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L34:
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
; jstr 783f16ae177a16e3c163 8 71 68 83 116 97 116 101 95
; jstr d05b2f881f4288e31ea5 7 103 108 111 98 97 108 115
; jstr c476fbc21a6f7a4f6fb8 5 115 99 101 110 101
; jstr 0221587bc804bbdfede9 7 115 112 114 105 116 101 115
; jstr 33b4cb9a8bdf5773e06e 8 115 110 97 112 115 104 111 116
; jstr 248f804c1dca767be044 5 118 97 108 117 101
f_GDSceneSave__m_run_8__pOOOOSSZO__xGDInstructionState_GDSceneGlobals_GDGlobals_Definition_String_String_boolean_AbeClientInformationInterface: ; jsig IIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 176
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
    lea rax, [jlso_783f16ae177a16e3c163]
    shr rax, 3
    push rax
    push qword [rbp-48]
    push 47
    push 95
    call f_String__m_replaceChar_2 ; jsig III>I
    add rsp, 24
    push rax
    push 92
    push 95
    call f_String__m_replaceChar_2 ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
    push qword [rbp-80]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-88], rax
.L2:
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    xor eax, eax
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    cmp qword [rbp-64], 0
    jz .L4
    push qword [rbp-112]
    lea rax, [rbp-104]
    push rax
    call f_JSONObject__new_0 ; jsig >I
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L3
.L5:
    push qword [rbp-104]
    lea rax, [jlso_d05b2f881f4288e31ea5]
    shr rax, 3
    push rax
    call f_JSONObject__new_0 ; jsig >I
    push rax
    call f_jm_put_2__hSO__xString_JSONObject ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L3
.L6:
    push qword [rbp-104]
    lea rax, [jlso_c476fbc21a6f7a4f6fb8]
    shr rax, 3
    push rax
    call f_JSONObject__new_0 ; jsig >I
    push rax
    call f_jm_put_2__hSO__xString_JSONObject ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L3
.L7:
    push qword [rbp-104]
    lea rax, [jlso_0221587bc804bbdfede9]
    shr rax, 3
    push rax
    call f_JSONObject__new_0 ; jsig >I
    push rax
    call f_jm_put_2__hSO__xString_JSONObject ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L3
.L8:
    jmp .L9
.L4:
    push qword [rbp-112]
    lea rax, [rbp-104]
    push rax
    push qword [rbp-16]
    push qword [rbp-80]
    push qword [rbp-72]
    push 0
    call f_jm_load_3__hSOZ__xString_AbeClientInformationInterface_boolean ; jsig IIII>I
    add rsp, 32
    push rax
    lea rax, [jlso_33b4cb9a8bdf5773e06e]
    shr rax, 3
    push rax
    call f_jm_getJSONObject_1__hS ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_248f804c1dca767be044]
    shr rax, 3
    push rax
    call f_jm_getJSONObject_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L10
    jmp .L3
.L10:
.L9:
    push qword [rbp+80]
    push qword [rbp-16]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push qword [rbp-40]
    call f_jgetf_globals__of_org_dallbinary_dgame_dcanvas_dGDSceneSave_iDefinition ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    push qword [rbp-104]
    lea rax, [jlso_d05b2f881f4288e31ea5]
    shr rax, 3
    push rax
    call f_jm_getJSONObject_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-64]
    call f_jm_variables_6__hOOOSUZ__of_org_dallbinary_dgame_dcanvas_dGDSceneSave ; jsig IIIIIII>I
    add rsp, 56
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L3
.L11:
    push qword [rbp+80]
    push qword [rbp-16]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jgetf_locals__of_org_dallbinary_dgame_dcanvas_dGDSceneSave_iDefinition ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    push qword [rbp-104]
    lea rax, [jlso_c476fbc21a6f7a4f6fb8]
    shr rax, 3
    push rax
    call f_jm_getJSONObject_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-64]
    call f_jm_variables_6__hOOOSUZ__of_org_dallbinary_dgame_dcanvas_dGDSceneSave ; jsig IIIIIII>I
    add rsp, 56
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L3
.L12:
    push qword [rbp-104]
    lea rax, [jlso_0221587bc804bbdfede9]
    shr rax, 3
    push rax
    call f_jm_getJSONObject_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L3
.L13:
    call f_jr_lmark ; jsig >I
    mov [rbp-128], rax
    push qword [rbp-40]
    call f_jgetf_types__of_org_dallbinary_dgame_dcanvas_dGDSceneSave_iDefinition ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_keySet_0 ; jsig I>I
    add rsp, 8
    mov [rbp-136], rax
    push qword [rbp-136]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L3
.L14:
    push qword [rbp-136]
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-144]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L3
.L15:
    call f_jr_lmark ; jsig >I
    mov [rbp-152], rax
.L16:
    push qword [rbp-152]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-144]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L18
    jmp .L17
.L18:
    push qword [rbp-144]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L3
.L19:
    call f_jr_lmark ; jsig >I
    mov [rbp-168], rax
    push qword [rbp-8]
    push qword [rbp-40]
    call f_jgetf_profiles__of_org_dallbinary_dgame_dcanvas_dGDSceneSave_iDefinition ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-160]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-56]
    call f_jm_allows_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L20
    jmp .L16
    jmp .L21
.L20:
    cmp qword [g_jexc], 0
    je .L22
    jmp .L3
.L22:
.L21:
    push qword [rbp-40]
    call f_jgetf_types__of_org_dallbinary_dgame_dcanvas_dGDSceneSave_iDefinition ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-160]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L23
    jmp .L3
.L23:
    cmp qword [rbp-64], 0
    jz .L24
    push qword [rbp-120]
    push qword [rbp-160]
    push qword [rbp-176]
    call f_GDSceneSave__s_capture_1__hO__xGDExtensionObjectList ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_put_2__hSO__xString_JSONArray ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L25
    jmp .L3
.L25:
    jmp .L26
.L24:
    push qword [rbp-8]
    push qword [rbp-120]
    push qword [rbp-160]
    call f_jm_has_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L27
    push qword [rbp-16]
    push qword [rbp-176]
    push qword [rbp-120]
    push qword [rbp-160]
    call f_jm_getJSONArray_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_GDSceneSave__s_restore_3__hOOU ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L28
    jmp .L3
.L28:
    jmp .L29
.L27:
    cmp qword [g_jexc], 0
    je .L30
    jmp .L3
.L30:
.L29:
.L26:
    push qword [rbp-168]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L16
.L17:
    push qword [rbp-128]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L31
    jmp .L3
.L31:
    cmp qword [rbp-64], 0
    jz .L32
    push qword [rbp-16]
    push qword [rbp-80]
    call f_JSONObject__new_0 ; jsig >I
    push rax
    lea rax, [jlso_33b4cb9a8bdf5773e06e]
    shr rax, 3
    push rax
    push qword [rbp-104]
    push qword [rbp-72]
    call f_jm_storeValue_5__hSOSOO__xString_JSONObject_String_JSONObject_AbeClientInformationInterface ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L33
    jmp .L3
.L33:
    push qword [rbp+80]
    push qword [rbp-16]
    call f_jm_sceneTime_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSceneSave__uset_lastSave ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L34
    jmp .L3
.L34:
    push qword [rbp+80]
    push 1
    call f_GDSceneSave__uset_saved ; jsig II>I
    add rsp, 16
    jmp .L35
.L32:
    push qword [rbp+80]
    push qword [rbp-16]
    call f_jm_sceneTime_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSceneSave__uset_lastLoad ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L36
    jmp .L3
.L36:
    push qword [rbp+80]
    push 1
    call f_GDSceneSave__uset_loaded ; jsig II>I
    add rsp, 16
.L35:
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L3
    jmp .L2
.L3:
    push qword [rbp-88]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L37
    push jcid_Exception
    call f_jr_catch ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L37
    call f_jr_excTake ; jsig >I
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    cmp qword [rbp-64], 0
    jz .L38
    push qword [rbp+80]
    push 0
    call f_GDSceneSave__uset_saved ; jsig II>I
    add rsp, 16
    jmp .L39
.L38:
    push qword [rbp+80]
    push 0
    call f_GDSceneSave__uset_loaded ; jsig II>I
    add rsp, 16
.L39:
    push qword [rbp-88]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L37:
    cmp qword [g_jexc], 0
    je .L40
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L40:
    cmp qword [rbp-64], 0
    jz .L41
    push qword [rbp+80]
    push qword [rbp-16]
    call f_jm_frameIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSceneSave__uset_saveFrame ; jsig II>I
    add rsp, 16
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
    jmp .L43
.L41:
    push qword [rbp+80]
    push qword [rbp-16]
    call f_jm_frameIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDSceneSave__uset_loadFrame ; jsig II>I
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
.L43:
    push qword [rbp-8]
    cmp qword [rbp-64], 0
    jz .L45
    push qword [rbp+80]
    call f_GDSceneSave__uget_saved ; jsig I>I
    add rsp, 8
    jmp .L46
.L45:
    push qword [rbp+80]
    call f_GDSceneSave__uget_loaded ; jsig I>I
    add rsp, 8
.L46:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

; jclass GDSceneSave_Profiles extends Object
; jfield GDSceneSave_Profiles standard names
; jreflect GDSceneSave_Profiles standard:18:boolean names:18:String[]
; jprim GDSceneSave_Profiles standard
; jfref GDSceneSave_Profiles names:String[]
; jouter GDSceneSave_Profiles GDSceneSave
section .data
g_GDSceneSave_Profiles__sinit: dq 0
section .text
f_GDSceneSave_Profiles__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDSceneSave_Profiles__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDSceneSave_Profiles__sinit], 1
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
f_GDSceneSave_Profiles__initFields: ; jsig I>I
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
; jstr 13edf26cbccaba686359 1 44
f_GDSceneSave_Profiles__init_2: ; jsig III>I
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
    call f_GDSceneSave_Profiles__initFields ; jsig I>I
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
    call f_GDSceneSave_Profiles__uset_standard ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-24]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_jm_split_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_GDSceneSave_Profiles__uset_names ; jsig II>I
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
f_GDSceneSave_Profiles__new_2: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDSceneSave_Profiles__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDSceneSave_Profiles
    push jsize_GDSceneSave_Profiles
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDSceneSave_Profiles__init_2 ; jsig III>I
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
; jstr 13edf26cbccaba686359 1 44
f_GDSceneSave_Profiles__m_allows_1__pS: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
    push qword [rbp-16]
    lea rax, [jlso_13edf26cbccaba686359]
    shr rax, 3
    push rax
    call f_jm_split_1__hS ; jsig II>I
    add rsp, 16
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
    xor eax, eax
    mov [rbp-40], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
.L2:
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
    jl .L4
    jmp .L3
.L4:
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
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    inc qword [rbp-40]
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    push qword [rbp-56]
    call f_jm_trim_0 ; jsig I>I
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
    push qword [rbp-8]
    push qword [rbp-72]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L10
    call f_GDSceneSave__sget_DEFAULT ; jsig >I
    push rax
    push qword [rbp-72]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
.L10:
    push qword [rbp+24]
    call f_GDSceneSave_Profiles__uget_standard ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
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
    push 1
    call f_jr_fretp ; jsig II>I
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
    push qword [rbp-72]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    jmp .L2
    jmp .L14
.L13:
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
    mov [rbp-80], rax
    push qword [rbp+24]
    call f_GDSceneSave_Profiles__uget_names ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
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
    mov [rbp-96], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
.L17:
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    mov rax, [rbp-96]
    push rax
    push qword [rbp-88]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L19
    jmp .L18
.L19:
    push qword [rbp-88]
    push qword [rbp-96]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
    push qword [rbp-112]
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
    inc qword [rbp-96]
    push qword [rbp-8]
    push qword [rbp-72]
    push qword [rbp-112]
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L21
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L22
.L21:
    cmp qword [g_jexc], 0
    je .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L23:
.L22:
    jmp .L17
.L18:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L2
.L3:
    push qword [rbp-24]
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
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

; jclass Definition extends Object
; jfield Definition profiles types globals locals
; jreflect Definition profiles:18:HashMap types:18:HashMap globals:18:ArrayList locals:18:ArrayList
; jfref Definition profiles:HashMap types:HashMap globals:ArrayList locals:ArrayList
; jouter Definition GDSceneSave
section .data
g_Definition__sinit: dq 0
section .text
f_Definition__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_Definition__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_Definition__sinit], 1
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
f_Definition__initFields: ; jsig I>I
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
    call f_Definition__uset_profiles ; jsig II>I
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
    call f_Definition__uset_types ; jsig II>I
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
    call f_Definition__uset_globals ; jsig II>I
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
    call f_Definition__uset_locals ; jsig II>I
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
f_Definition__init_0: ; jsig I>I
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
    call f_Definition__initFields ; jsig I>I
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
f_Definition__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_Definition__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_Definition
    push jsize_Definition
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_Definition__init_0 ; jsig I>I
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
f_Definition__m_variable_2__pSZ: ; jsig III>I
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
    call f_Definition__uget_globals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hS ; jsig II>I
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
    push qword [rbp+32]
    call f_Definition__uget_locals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hS ; jsig II>I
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
f_Definition__m_anyType_4__pSOZS__xString_GDExtensionObjectList_boolean_String: ; jsig IIIII>I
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
    call f_Definition__uget_profiles ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-32]
    push qword [rbp-40]
    call f_GDSceneSave_Profiles__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_put_2__hSO__xString_GDSceneSave_Profiles ; jsig III>I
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
    push qword [rbp+48]
    call f_Definition__uget_types ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_put_2__hSO__xString_GDExtensionObjectList ; jsig III>I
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

