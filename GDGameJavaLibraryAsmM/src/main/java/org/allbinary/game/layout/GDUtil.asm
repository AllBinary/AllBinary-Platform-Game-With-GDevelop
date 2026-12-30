;
; AllBinary Open License Version 1
; Copyright (c) 2026 AllBinary
;
; By agreeing to this license you and any business entity you represent are
; legally bound to the AllBinary Open License Version 1 legal agreement.
;
; You may obtain the AllBinary Open License Version 1 legal agreement from
; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;
; Created By: Travis Berthelot
;
; Generated Code Do Not Modify
; jpackage org.allbinary.game.layout

; jclass GDUtil extends Object
; jfield GDUtil commonSeps smallIntegerSingletonFactory randomFactory gameGlobalsFactory gameTickDisplayInfoSingleton globalsGameTickTimeDelayHelper adaptResolution resizeMode resolutionWidth resolutionHeight currentSceneName fStringMaker
; jreflect GDUtil commonSeps:18:CommonSeps smallIntegerSingletonFactory:18:SmallIntegerSingletonFactory randomFactory:18:MyRandomFactory gameGlobalsFactory:18:GameGlobalsFactory gameTickDisplayInfoSingleton:18:GameTickDisplayInfoSingleton globalsGameTickTimeDelayHelper:17:GameTickTimeDelayHelper adaptResolution:2:boolean resizeMode:2:String resolutionWidth:2:int resolutionHeight:2:int currentSceneName:2:String fStringMaker:18:StringMaker
; jprim GDUtil adaptResolution resolutionWidth resolutionHeight
; jfref GDUtil commonSeps:CommonSeps smallIntegerSingletonFactory:SmallIntegerSingletonFactory randomFactory:MyRandomFactory gameGlobalsFactory:GameGlobalsFactory gameTickDisplayInfoSingleton:GameTickDisplayInfoSingleton globalsGameTickTimeDelayHelper:GameTickTimeDelayHelper resizeMode:String currentSceneName:String fStringMaker:StringMaker
section .data
g_GDUtil__sinit: dq 0
g_GDUtil__sv_instance: dq 0
section .text
f_GDUtil__sget_instance: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDUtil__clinit ; jsig >I
    push qword [g_GDUtil__sv_instance]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__sset_instance: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDUtil__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDUtil__sv_instance]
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
f_GDUtil__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDUtil__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDUtil__sinit], 1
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
    lea rax, [g_GDUtil__sv_instance]
    push rax
    call f_GDUtil__new_0 ; jsig >I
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
f_GDUtil__initFields: ; jsig I>I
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
    call f_CommonSeps__s_getInstance_0 ; jsig >I
    push rax
    call f_GDUtil__uset_commonSeps ; jsig II>I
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
    call f_SmallIntegerSingletonFactory__s_getInstance_0 ; jsig >I
    push rax
    call f_GDUtil__uset_smallIntegerSingletonFactory ; jsig II>I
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
    call f_MyRandomFactory__s_getInstance_0 ; jsig >I
    push rax
    call f_GDUtil__uset_randomFactory ; jsig II>I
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
    call f_GameGlobalsFactory__s_getInstance_0 ; jsig >I
    push rax
    call f_GDUtil__uset_gameGlobalsFactory ; jsig II>I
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
    call f_GameTickDisplayInfoSingleton__s_getInstance_0 ; jsig >I
    push rax
    call f_GDUtil__uset_gameTickDisplayInfoSingleton ; jsig II>I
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
    call f_System__s_currentTimeMillis_0 ; jsig >I
    push rax
    call f_GameTickTimeDelayHelper__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDUtil__uset_globalsGameTickTimeDelayHelper ; jsig II>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDUtil__uset_resizeMode ; jsig II>I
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
    call f_GDUtil__uset_currentSceneName ; jsig II>I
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
    call f_StringMaker__new_0 ; jsig >I
    push rax
    call f_GDUtil__uset_fStringMaker ; jsig II>I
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
f_GDUtil__init_0: ; jsig I>I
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
    call f_GDUtil__initFields ; jsig I>I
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
f_GDUtil__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDUtil__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDUtil
    push jsize_GDUtil
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDUtil__init_0 ; jsig I>I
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
f_GDUtil__s_getInstance_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GDUtil__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GDUtil__sget_instance ; jsig >I
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_TimeDelta_0: ; jsig I>I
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
    call f_GDUtil__uget_globalsGameTickTimeDelayHelper ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I>I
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
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_setAdaptResolution_3__pZII: ; jsig IIII>I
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
    jz .L2
    push qword [rbp+40]
    call f_GDUtil__uget_resolutionWidth ; jsig I>I
    add rsp, 8
    test rax, rax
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
    push qword [rbp+40]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_setResolution_2__hII__xint_int ; jsig III>I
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
.L1:
    push qword [rbp+40]
    push qword [rbp-16]
    call f_GDUtil__uset_adaptResolution ; jsig II>I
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
f_GDUtil__m_setResizeMode_1__pS: ; jsig II>I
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
    call f_GDUtil__uset_resizeMode ; jsig II>I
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
f_GDUtil__m_mouseInsideCanvas_0: ; jsig I>I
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
    push qword [rbp+16]
    call f_jm_MouseX_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp+16]
    call f_jm_MouseY_0 ; jsig I>I
    add rsp, 8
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
    cmp qword [rbp-16], 0
    jl .L3
    cmp qword [rbp-24], 0
    jl .L3
    mov rax, [rbp-16]
    push rax
    push qword [rbp+16]
    call f_jm_ScreenWidth_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L3
    mov rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GDUtil__uget_gameTickDisplayInfoSingleton ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getLastHeight_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L3
    mov eax, 1
    jmp .L4
.L3:
    xor eax, eax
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
f_GDUtil__m_setResolution_2__pII: ; jsig III>I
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
    cmp qword [rbp-16], 0
    jle .L1
    cmp qword [rbp-24], 0
    jle .L1
    push qword [rbp+32]
    push qword [rbp-16]
    call f_GDUtil__uset_resolutionWidth ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDUtil__uset_resolutionHeight ; jsig II>I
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
; jstr d41d8cd98f00b204e980 0
f_GDUtil__m_resetResolution_0: ; jsig I>I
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
    call f_GDUtil__uset_adaptResolution ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDUtil__uset_resizeMode ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_GDUtil__uset_resolutionWidth ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_GDUtil__uset_resolutionHeight ; jsig II>I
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
f_GDUtil__m_ScreenWidth_0: ; jsig I>I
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
    call f_GDUtil__uget_gameTickDisplayInfoSingleton ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getLastWidth_0 ; jsig I>I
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
f_GDUtil__m_setCurrentSceneName_1__pS: ; jsig II>I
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
    call f_GDUtil__uset_currentSceneName ; jsig II>I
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
f_GDUtil__m_CurrentSceneName_0: ; jsig I>I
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
    call f_GDUtil__uget_currentSceneName ; jsig I>I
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
; jstr 6b18efc39605a514bb40 10 97 100 97 112 116 87 105 100 116 104
; jstr a3f838ba65bb9f8c63c6 10 115 99 97 108 101 79 117 116 101 114
f_GDUtil__m_SceneWindowWidth_0: ; jsig I>I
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
    push qword [rbp+16]
    call f_GDUtil__uget_gameTickDisplayInfoSingleton ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getLastWidth_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp+16]
    call f_GDUtil__uget_gameTickDisplayInfoSingleton ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getLastHeight_0 ; jsig I>I
    add rsp, 8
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
    call f_GDUtil__uget_adaptResolution ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp+16]
    call f_GDUtil__uget_resolutionHeight ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L4
    cmp qword [rbp-16], 0
    jle .L4
    cmp qword [rbp-24], 0
    jle .L4
    lea rax, [jlso_6b18efc39605a514bb40]
    shr rax, 3
    push rax
    push qword [rbp+16]
    call f_GDUtil__uget_resizeMode ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L6
    lea rax, [jlso_a3f838ba65bb9f8c63c6]
    shr rax, 3
    push rax
    push qword [rbp+16]
    call f_GDUtil__uget_resizeMode ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    mov rax, [rbp-16]
    push rax
    push qword [rbp+16]
    call f_GDUtil__uget_resolutionHeight ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    push rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GDUtil__uget_resolutionWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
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
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDUtil__uget_resolutionHeight ; jsig I>I
    add rsp, 8
    imul rax, [rbp-16]
    push rax
    push qword [rbp-24]
    call f_jldiv ; jsig II>I
    add rsp, 16
    movsxd rax, eax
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
    push qword [rbp+16]
    call f_GDUtil__uget_resolutionWidth ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L9
    push qword [rbp+16]
    call f_GDUtil__uget_resolutionWidth ; jsig I>I
    add rsp, 8
    jmp .L10
.L9:
    mov rax, [rbp-16]
.L10:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_getWindowHeightScale_1__pI: ; jsig II>I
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
    call f_GDUtil__uget_gameTickDisplayInfoSingleton ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getLastHeight_0 ; jsig I>I
    add rsp, 8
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
    cmp qword [rbp-24], 0
    jle .L2
    mov rax, [rbp-24]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, [rbp-16]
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
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    jmp .L3
.L2:
    mov rax, 4607182418800017408 ; 1.0
.L3:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 34a23aea3a87fb5d16e5 11 97 100 97 112 116 72 101 105 103 104 116
; jstr a3f838ba65bb9f8c63c6 10 115 99 97 108 101 79 117 116 101 114
f_GDUtil__m_SceneWindowHeight_0: ; jsig I>I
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
    push qword [rbp+16]
    call f_GDUtil__uget_gameTickDisplayInfoSingleton ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getLastHeight_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp+16]
    call f_GDUtil__uget_gameTickDisplayInfoSingleton ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getLastWidth_0 ; jsig I>I
    add rsp, 8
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
    call f_GDUtil__uget_adaptResolution ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp+16]
    call f_GDUtil__uget_resolutionWidth ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L4
    cmp qword [rbp-16], 0
    jle .L4
    cmp qword [rbp-24], 0
    jle .L4
    lea rax, [jlso_34a23aea3a87fb5d16e5]
    shr rax, 3
    push rax
    push qword [rbp+16]
    call f_GDUtil__uget_resizeMode ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L6
    lea rax, [jlso_a3f838ba65bb9f8c63c6]
    shr rax, 3
    push rax
    push qword [rbp+16]
    call f_GDUtil__uget_resizeMode ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    mov rax, [rbp-16]
    push rax
    push qword [rbp+16]
    call f_GDUtil__uget_resolutionWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    push rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GDUtil__uget_resolutionHeight ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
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
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDUtil__uget_resolutionWidth ; jsig I>I
    add rsp, 8
    imul rax, [rbp-16]
    push rax
    push qword [rbp-24]
    call f_jldiv ; jsig II>I
    add rsp, 16
    movsxd rax, eax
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
    push qword [rbp+16]
    call f_GDUtil__uget_resolutionHeight ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L9
    push qword [rbp+16]
    call f_GDUtil__uget_resolutionHeight ; jsig I>I
    add rsp, 8
    jmp .L10
.L9:
    mov rax, [rbp-16]
.L10:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_createTint_1__pI: ; jsig II>I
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
    call f_BasicColorFactory__s_getInstance_0 ; jsig >I
    push rax
    mov rax, 4278190080
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-16]
    and rax, rcx
    push rax
    mov rax, [rbp-16]
    and rax, 16777215
    push rax
    call f_jm_createInstanceA_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_RandomInRange_2__pII: ; jsig III>I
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
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+32]
    mov rax, [rbp-24]
    sub rax, [rbp-16]
    movsxd rax, eax
    push rax
    call f_jr_iabs ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_Random_1__hI__xint ; jsig II>I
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
; jstr d41d8cd98f00b204e980 0
f_GDUtil__m_CameraBorderLeft_0: ; jsig I>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    push 0
    call f_jm_CameraX_2__hSI__xString_int ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+16]
    call f_jm_SceneWindowWidth_0 ; jsig I>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_CameraBorderLeft_1__pS: ; jsig II>I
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
    push 0
    call f_jm_CameraBorderLeft_2__hSI__xString_int ; jsig III>I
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
f_GDUtil__m_CameraBorderTop_1__pS: ; jsig II>I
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
    push 0
    call f_jm_CameraBorderTop_2__hSI__xString_int ; jsig III>I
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
f_GDUtil__m_CameraBorderBottom_1__pS: ; jsig II>I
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
    push 0
    call f_jm_CameraBorderBottom_2__hSI__xString_int ; jsig III>I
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
f_GDUtil__m_CameraZoom_2__pSI: ; jsig III>I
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
    call f_GDSceneGlobals__s_hasCurrent_0 ; jsig >I
    test rax, rax
    jz .L1
    call f_GDSceneGlobals__s_current_0 ; jsig >I
    push rax
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_cameraZoom_1__hS__xString ; jsig II>I
    add rsp, 16
    jmp .L2
.L1:
    mov rax, 4607182418800017408 ; 1.0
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
f_GDUtil__m_CameraBorderLeft_2__pSI: ; jsig III>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_CameraX_2__hSI__xString_int ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+32]
    call f_jm_SceneWindowWidth_0 ; jsig I>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_CameraBorderTop_2__pSI: ; jsig III>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_CameraY_2__hSI__xString_int ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+32]
    call f_jm_SceneWindowHeight_0 ; jsig I>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_CameraBorderRight_2__pSI: ; jsig III>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_CameraBorderLeft_2__hSI__xString_int ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+32]
    call f_jm_SceneWindowWidth_0 ; jsig I>I
    add rsp, 8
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
f_GDUtil__m_CameraBorderBottom_2__pSI: ; jsig III>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_CameraBorderTop_2__hSI__xString_int ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+32]
    call f_jm_SceneWindowHeight_0 ; jsig I>I
    add rsp, 8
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
; jstr d41d8cd98f00b204e980 0
f_GDUtil__m_CameraBorderTop_0: ; jsig I>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    push 0
    call f_jm_CameraY_2__hSI__xString_int ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp+16]
    call f_jm_SceneWindowHeight_0 ; jsig I>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_CameraBorderRight_0: ; jsig I>I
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
    call f_jm_CameraBorderLeft_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_jm_SceneWindowWidth_0 ; jsig I>I
    add rsp, 8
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
f_GDUtil__m_CameraBorderRight_1__pS: ; jsig II>I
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
    call f_jm_SceneWindowWidth_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp-16]
    push 0
    call f_jm_CameraX_2__hSI__xString_int ; jsig III>I
    add rsp, 24
    push rax
    push qword [rbp-24]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    add rax, [rbp-24]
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
f_GDUtil__m_CameraBorderBottom_0: ; jsig I>I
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
    call f_jm_CameraBorderTop_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_jm_SceneWindowHeight_0 ; jsig I>I
    add rsp, 8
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
f_GDUtil__m_CursorX_0: ; jsig I>I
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
    call f_jm_MouseX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_jm_CameraBorderLeft_0 ; jsig I>I
    add rsp, 8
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
f_GDUtil__m_CursorY_0: ; jsig I>I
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
    call f_jm_MouseY_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_jm_CameraBorderTop_0 ; jsig I>I
    add rsp, 8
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
f_GDUtil__m_CursorX_2__pSI: ; jsig III>I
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
    call f_jm_MouseX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_CameraBorderLeft_2__hSI__xString_int ; jsig III>I
    add rsp, 24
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
f_GDUtil__m_CursorY_2__pSI: ; jsig III>I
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
    call f_jm_MouseY_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_CameraBorderTop_2__hSI__xString_int ; jsig III>I
    add rsp, 24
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
f_GDUtil__m_Random_1__pI: ; jsig II>I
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
    call f_GDUtil__uget_randomFactory ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-16]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_getAbsoluteNextInt_1__hI ; jsig II>I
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
f_GDUtil__m_DistanceBetweenPositions_4__pDDDD: ; jsig IIIII>I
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
    mov rax, [rbp-32]
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-48], rax
    mov rax, [rbp-40]
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-56], rax
    push qword [rbp-8]
    mov rax, [rbp-48]
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-56]
    mov rcx, [rbp-56]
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
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_lerp_3__pIID: ; jsig IIII>I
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
    mov rax, [rbp-16]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-24]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-16]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-32]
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_RandomWithStep_3__pDDD: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    mov rax, [rbp-24]
    mov rcx, [rbp-16]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jae .L2
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-32]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L1
.L2:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    mov rax, [rbp-24]
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-40], rax
    push rax
    push qword [rbp-40]
    call f_Math__s_ulp_1__hD ; jsig I>I
    add rsp, 8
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
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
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
    push qword [rbp-24]
    mov rax, [rbp-16]
    push rax
    call f_Math__s_random_0 ; jsig >I
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_floor_1 ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-32]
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
    call f_jr_dmin ; jsig II>I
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
f_GDUtil__m_RandomWithStep_3__pIII: ; jsig IIII>I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    mov rax, [rbp-24]
    cmp rax, [rbp-16]
    jg .L1
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push 1
    push qword [rbp-32]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
    mov rax, [rbp-24]
    sub rax, [rbp-16]
    push rax
    push qword [rbp-40]
    call f_jldiv ; jsig II>I
    add rsp, 16
    add rax, 1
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
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    call f_Integer__sget_MAX_VALUE ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setle al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp-8]
    mov rax, [rbp-16]
    push rax
    push qword [rbp+40]
    mov rax, [rbp-48]
    movsxd rax, eax
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_Random_1__hI__xint ; jsig II>I
    add rsp, 16
    imul rax, [rbp-40]
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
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
    push qword [rbp-8]
    mov rax, [rbp-16]
    push rax
    call f_Math__s_random_0 ; jsig >I
    push rax
    mov rax, [rbp-48]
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
    imul rax, [rbp-40]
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
f_GDUtil__m_RandomFloat_1__pD: ; jsig II>I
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
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-16]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L1
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_Random_1__hD__xdouble ; jsig II>I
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
f_GDUtil__m_Random_1__pD: ; jsig II>I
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
    call f_GDUtil__uget_randomFactory ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 1000
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getAbsoluteNextInt_1__hI ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, 1000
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
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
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
f_GDUtil__m_RandomFloatInRange_2__pDD__xdouble_double: ; jsig III>I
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
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-32], rax
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, 1000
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
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_Math__s_roundFloat_1 ; jsig I>I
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
    push qword [rbp+32]
    call f_GDUtil__uget_randomFactory ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_getAbsoluteNextInt_1__hI ; jsig II>I
    add rsp, 16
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
    mov rax, [rbp-56]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-64], rax
    mov rax, [rbp-16]
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, 1000
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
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
    mov [rbp-72], rax
    push qword [rbp-8]
    push qword [rbp-72]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_RandomFloatInRange_2__pDD__xfloat_float: ; jsig III>I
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
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, 1000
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
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_Math__s_roundFloat_1 ; jsig I>I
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
    push qword [rbp+32]
    call f_GDUtil__uget_randomFactory ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getAbsoluteNextInt_1__hI ; jsig II>I
    add rsp, 16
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
    mov rax, [rbp-48]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-56], rax
    mov rax, 1000
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-64], rax
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_Variable_1__pI: ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_Variable_1__pD__xfloat: ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_Variable_1__pD__xdouble: ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_Variable_1__pS: ; jsig II>I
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
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_VariableString_1__pS: ; jsig II>I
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
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_VariableString_1__pO__xAny: ; jsig II>I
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
f_GDUtil__m_VariableString_1__pI: ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_VariableChildCount_1__pA__xStringA: ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_VariableChildCount_1__pA__xintA: ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_GlobalVariable_1__pS: ; jsig II>I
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
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_GlobalVariable_1__pD: ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_GlobalVariable_1__pL: ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_GlobalVariable_1__pI: ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_GlobalVariableString_1__pI: ; jsig II>I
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
    call f_jr_strOfLong ; jsig I>I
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
f_GDUtil__m_GlobalVariableString_1__pL: ; jsig II>I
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
    call f_jr_strOfLong ; jsig I>I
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
f_GDUtil__m_GlobalVariableString_1__pS: ; jsig II>I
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
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_GlobalVariableChildCount_1__pA__xStringA: ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_GlobalVariableChildCount_1__pA__xintA: ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_GlobalVariableChildCount_1__pA__xlongA: ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_GlobalVarToJSON_1__pS: ; jsig II>I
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
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_GlobalVarToJSON_1__pI: ; jsig II>I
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
    call f_jr_strOfLong ; jsig I>I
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
f_GDUtil__m_GlobalVarToJSON_1__pL: ; jsig II>I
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
    call f_jr_strOfLong ; jsig I>I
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
f_GDUtil__m_ToJSONType_1__pO__xGDStructure: ; jsig II>I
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
    call f_jm_getJSONType_0 ; jsig I>I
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
f_GDUtil__m_ToJSON_1__pO__xGDStructure: ; jsig II>I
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
    call f_jm_toJSONAsString_0 ; jsig I>I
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
f_GDUtil__m_ToJSON_1__pS: ; jsig II>I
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
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_ToJSON_1__pI: ; jsig II>I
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
    call f_jr_strOfLong ; jsig I>I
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
f_GDUtil__m_ToJSON_1__pL: ; jsig II>I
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
    call f_jr_strOfLong ; jsig I>I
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
f_GDUtil__m_SceneInstancesCount_1__pI: ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_MouseX_0: ; jsig I>I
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
    call f_GDUtil__uget_gameGlobalsFactory ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_point ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getX_0 ; jsig I>I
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
f_GDUtil__m_MouseY_0: ; jsig I>I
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
    call f_GDUtil__uget_gameGlobalsFactory ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_point ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getY_0 ; jsig I>I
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
f_GDUtil__m_MouseX_2__pSI: ; jsig III>I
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
    call f_GDSceneGlobals__s_hasCurrent_0 ; jsig >I
    test rax, rax
    jz .L1
    call f_GDSceneGlobals__s_current_0 ; jsig >I
    push rax
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_cameraZoom_1__hS__xString ; jsig II>I
    add rsp, 16
    jmp .L2
.L1:
    mov rax, 4607182418800017408 ; 1.0
.L2:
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
    push qword [rbp+32]
    call f_jm_MouseX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_jm_SceneWindowWidth_0 ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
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
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_CameraX_2__hSI__xString_int ; jsig III>I
    add rsp, 24
    push rax
    mov rax, [rbp-40]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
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
f_GDUtil__m_MouseY_2__pSI: ; jsig III>I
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
    call f_GDSceneGlobals__s_hasCurrent_0 ; jsig >I
    test rax, rax
    jz .L1
    call f_GDSceneGlobals__s_current_0 ; jsig >I
    push rax
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_cameraZoom_1__hS__xString ; jsig II>I
    add rsp, 16
    jmp .L2
.L1:
    mov rax, 4607182418800017408 ; 1.0
.L2:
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
    push qword [rbp+32]
    call f_jm_MouseY_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_jm_SceneWindowHeight_0 ; jsig I>I
    add rsp, 8
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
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
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_CameraY_2__hSI__xString_int ; jsig III>I
    add rsp, 24
    push rax
    mov rax, [rbp-40]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-32]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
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
; jstr d41d8cd98f00b204e980 0
f_GDUtil__m_CameraCenterX_0: ; jsig I>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    push 0
    call f_jm_CameraX_2__hSI__xString_int ; jsig III>I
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
; jstr d41d8cd98f00b204e980 0
f_GDUtil__m_CameraCenterY_0: ; jsig I>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    push 0
    call f_jm_CameraY_2__hSI__xString_int ; jsig III>I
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
f_GDUtil__m_CameraCenterX_1__pS: ; jsig II>I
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
    push 0
    call f_jm_CameraX_2__hSI__xString_int ; jsig III>I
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
f_GDUtil__m_CameraCenterY_1__pS: ; jsig II>I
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
    push 0
    call f_jm_CameraY_2__hSI__xString_int ; jsig III>I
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
f_GDUtil__m_CameraCenterX_2__pSI: ; jsig III>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_CameraX_2__hSI__xString_int ; jsig III>I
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
f_GDUtil__m_CameraCenterY_2__pSI: ; jsig III>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_CameraY_2__hSI__xString_int ; jsig III>I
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
; jstr d41d8cd98f00b204e980 0
f_GDUtil__m_CameraX_0: ; jsig I>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    push 0
    call f_jm_CameraX_2__hSI__xString_int ; jsig III>I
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
f_GDUtil__m_CameraX_2__pSI: ; jsig III>I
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
    call f_GDSceneGlobals__s_hasCurrent_0 ; jsig >I
    test rax, rax
    jz .L1
    call f_GDSceneGlobals__s_current_0 ; jsig >I
    push rax
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_cameraLeft_1__hS__xString ; jsig II>I
    add rsp, 16
    jmp .L2
.L1:
    xor eax, eax
.L2:
    push rax
    push qword [rbp+32]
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
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_CameraY_2__pSI: ; jsig III>I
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
    call f_GDSceneGlobals__s_hasCurrent_0 ; jsig >I
    test rax, rax
    jz .L1
    call f_GDSceneGlobals__s_current_0 ; jsig >I
    push rax
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_cameraTop_1__hS__xString ; jsig II>I
    add rsp, 16
    jmp .L2
.L1:
    xor eax, eax
.L2:
    push rax
    push qword [rbp+32]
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
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr d41d8cd98f00b204e980 0
f_GDUtil__m_CameraWidth_0: ; jsig I>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    push 0
    call f_jm_CameraWidth_2__hSI__xString_int ; jsig III>I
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
; jstr d41d8cd98f00b204e980 0
f_GDUtil__m_CameraHeight_0: ; jsig I>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    push 0
    call f_jm_CameraHeight_2__hSI__xString_int ; jsig III>I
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
f_GDUtil__m_CameraWidth_2__pSI: ; jsig III>I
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
    call f_jm_SceneWindowWidth_0 ; jsig I>I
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
f_GDUtil__m_CameraHeight_2__pSI: ; jsig III>I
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
    call f_jm_SceneWindowHeight_0 ; jsig I>I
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
f_GDUtil__m_TimerElapsedTime_1__pO__xTimeDelayHelper: ; jsig II>I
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
    push qword [rbp+24]
    call f_GDUtil__uget_globalsGameTickTimeDelayHelper ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_lastStartTime ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getElapsed_1__hL ; jsig II>I
    add rsp, 16
    push rax
    push 1000
    call f_jldiv ; jsig II>I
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
f_GDUtil__m_GetArgumentAsNumber_1__pI: ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_trunc_1__pD: ; jsig II>I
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
    call f_jr_d2i ; jsig I>I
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
f_GDUtil__m_floor_1__pI: ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_floor_1__pL: ; jsig II>I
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
    mov rax, [rbp-16]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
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
f_GDUtil__m_floor_1__pD__xfloat: ; jsig II>I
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
    call f_Math__s_floor_1 ; jsig I>I
    add rsp, 8
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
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
f_GDUtil__m_floor_1__pD__xdouble: ; jsig II>I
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
    call f_Math__s_floor_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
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
f_GDUtil__m_mod_2__pDD: ; jsig III>I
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
    call f_jr_fmod ; jsig DD>D
    add rsp, 16
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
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
f_GDUtil__m_mod_2__pII: ; jsig III>I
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
    call f_jirem ; jsig II>I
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
f_GDUtil__m_XFromAngleAndDistance_2__pDD: ; jsig III>I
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
    mov rax, [rbp-24]
    push rax
    push qword [rbp-16]
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_cos_1 ; jsig I>I
    add rsp, 8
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
f_GDUtil__m_YFromAngleAndDistance_2__pDD: ; jsig III>I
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
    mov rax, [rbp-24]
    push rax
    push qword [rbp-16]
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_sin_1 ; jsig I>I
    add rsp, 8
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
f_GDUtil__m_AngleDifference_2__pDD: ; jsig III>I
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
    mov rcx, [rbp-24]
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
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_AngleBetweenPositions_4__pDDDD: ; jsig IIIII>I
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
    mov rax, [rbp-40]
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-32]
    mov rcx, [rbp-16]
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
f_GDUtil__m_clamp_3__pIII: ; jsig IIII>I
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
    push qword [rbp-32]
    push qword [rbp-24]
    push qword [rbp-16]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmin ; jsig II>I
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
f_GDUtil__m_round_1__pI: ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_round_1__pL: ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_round_1__pD__xdouble: ; jsig II>I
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
    call f_Math__s_round_1 ; jsig I>I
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
f_GDUtil__m_round_1__pD__xfloat: ; jsig II>I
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
    call f_Math__s_roundFloat_1 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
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
f_GDUtil__m_abs_1__pI: ; jsig II>I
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
    call f_jr_iabs ; jsig I>I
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
f_GDUtil__m_abs_1__pD__xdouble: ; jsig II>I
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
    call f_jr_dabs ; jsig I>I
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
f_GDUtil__m_abs_1__pD__xfloat: ; jsig II>I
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
    call f_jr_dabs ; jsig I>I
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
f_GDUtil__m_log2_1__pI: ; jsig II>I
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
    mov rax, [rbp-16]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_log_1 ; jsig I>I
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
f_GDUtil__m_sqrt_1__pD: ; jsig II>I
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
    call f_Math__s_sqrt_1 ; jsig I>I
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
f_GDUtil__m_sin_1__pD: ; jsig II>I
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
    call f_Math__s_sin_1 ; jsig I>I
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
f_GDUtil__m_cos_1__pD: ; jsig II>I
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
    call f_Math__s_cos_1 ; jsig I>I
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
f_GDUtil__m_min_2__pDD: ; jsig III>I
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
    call f_jr_dmin ; jsig II>I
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
f_GDUtil__m_max_2__pDD: ; jsig III>I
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
    call f_jr_dmax ; jsig II>I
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
f_GDUtil__m_min_2__pII: ; jsig III>I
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
    call f_jr_lmin ; jsig II>I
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
f_GDUtil__m_max_2__pII: ; jsig III>I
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
f_GDUtil__m_ceil_1__pD: ; jsig II>I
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
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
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
f_GDUtil__m_ToRad_1__pD: ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 49ae69f793e196f618e8 9 116 105 109 101 115 116 97 109 112
; jstr b55192fabc42b56ceb50 4 104 111 117 114
; jstr 789f364fc0af60f10035 3 109 105 110
; jstr 8fd5f43f8339815b0ed9 3 115 101 99
; jstr abc1c761eb5d3a554e6f 4 109 100 97 121
; jstr bac0da112af89dccb101 3 109 111 110
; jstr deaa2977a2b2dcd974ef 4 121 101 97 114
; jstr 73caffe94442474ef3f3 4 119 100 97 121
; jstr 6db21b64a2dcd4674718 4 121 100 97 121
f_GDUtil__m_Time_1__pS: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    call f_Date__new_0 ; jsig >I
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
.L2:
    push qword [rbp-16]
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
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-40]
    lea rax, [jlso_49ae69f793e196f618e8]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jm_getTime_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L6
.L5:
    push qword [rbp-40]
    lea rax, [jlso_b55192fabc42b56ceb50]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jm_getHours_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L8
.L7:
    push qword [rbp-40]
    lea rax, [jlso_789f364fc0af60f10035]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jm_getMinutes_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L10
.L9:
    push qword [rbp-40]
    lea rax, [jlso_8fd5f43f8339815b0ed9]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jm_getSeconds_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L12
.L11:
    push qword [rbp-40]
    lea rax, [jlso_abc1c761eb5d3a554e6f]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jm_getDate_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L14
.L13:
    push qword [rbp-40]
    lea rax, [jlso_bac0da112af89dccb101]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L15
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jm_getMonth_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L16
.L15:
    push qword [rbp-40]
    lea rax, [jlso_deaa2977a2b2dcd974ef]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L17
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jm_getYear_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L18
.L17:
    push qword [rbp-40]
    lea rax, [jlso_73caffe94442474ef3f3]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L19
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jm_getDay_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L20
.L19:
    push qword [rbp-40]
    lea rax, [jlso_6db21b64a2dcd4674718]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L21
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jm_getTime_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_getYear_0 ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_Date__new_3 ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_getTime_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    push rax
    push 86400000
    call f_jldiv ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L22
.L21:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L22:
.L20:
.L18:
.L16:
.L14:
.L12:
.L10:
.L8:
.L6:
    jmp .L3
    jmp .L2
.L3:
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
f_GDUtil__m_TimeFromStart_0: ; jsig I>I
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
    call f_GDUtil__uget_globalsGameTickTimeDelayHelper ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getTimeFromStart_0 ; jsig I>I
    add rsp, 8
    push rax
    push 100
    call f_jldiv ; jsig II>I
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
f_GDUtil__m_NewLine_0: ; jsig I>I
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
    call f_GDUtil__uget_commonSeps ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_NEW_LINE ; jsig I>I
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
f_GDUtil__m_LastTouchId_0: ; jsig I>I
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
f_GDUtil__m_LastEndedTouchId_0: ; jsig I>I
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
f_GDUtil__m_StartedTouchCount_0: ; jsig I>I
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
    call f_GDSceneGlobals__s_current_0 ; jsig >I
    push rax
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_startedTouches_0 ; jsig I>I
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
f_GDUtil__m_StartedTouchId_1__pI: ; jsig II>I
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
    call f_GDSceneGlobals__s_current_0 ; jsig >I
    push rax
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_startedId_1__hI__xint ; jsig II>I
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
f_GDUtil__m_TouchX_1__pI: ; jsig II>I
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
    call f_GDSceneGlobals__s_current_0 ; jsig >I
    push rax
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 1
    call f_jm_touchCoordinate_2__hIZ__xint_boolean ; jsig III>I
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
f_GDUtil__m_TouchY_1__pI: ; jsig II>I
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
    call f_GDSceneGlobals__s_current_0 ; jsig >I
    push rax
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 0
    call f_jm_touchCoordinate_2__hIZ__xint_boolean ; jsig III>I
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
f_GDUtil__m_TouchX_3__pISI: ; jsig IIII>I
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
    push qword [rbp+40]
    push qword [rbp-16]
    call f_jm_TouchX_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDSceneGlobals__s_current_0 ; jsig >I
    push rax
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_cameraLeft_1__hS__xString ; jsig II>I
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
f_GDUtil__m_TouchY_3__pISI: ; jsig IIII>I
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
    push qword [rbp+40]
    push qword [rbp-16]
    call f_jm_TouchY_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_GDSceneGlobals__s_current_0 ; jsig >I
    push rax
    call f_jgetf_instructions__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_cameraTop_1__hS__xString ; jsig II>I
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
f_GDUtil__m_ToNumber_1__pS: ; jsig II>I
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
    call f_Float__s_parseFloat_1__hS ; jsig I>I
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
f_GDUtil__m_StrLength_1__pS: ; jsig II>I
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
    call f_jm_length_0 ; jsig I>I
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
f_GDUtil__m_StrFind_2__pSS: ; jsig III>I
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
    call f_jm_indexOf_1__hS ; jsig II>I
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
f_GDUtil__m_StrReplaceAll_3__pSSS: ; jsig IIII>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_replace_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_SubStr_3__pSII: ; jsig IIII>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_ToString_1__pS: ; jsig II>I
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
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDUtil__m_ToString_1__pI: ; jsig II>I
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
    call f_jm_abs_1__hI__xint ; jsig II>I
    add rsp, 16
    cmp rax, 499
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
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
    jmp .L4
.L3:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDUtil__uget_smallIntegerSingletonFactory ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getString_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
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
f_GDUtil__m_ToString_1__pL: ; jsig II>I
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
    call f_jr_strOfLong ; jsig I>I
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
f_GDUtil__m_LargeNumberToString_1__pL: ; jsig II>I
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
    call f_jr_strOfLong ; jsig I>I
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
f_GDUtil__m_LargeNumberToString_1__pD: ; jsig II>I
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
    call f_jr_d2l ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfLong ; jsig I>I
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
f_GDUtil__m_ToString_1__pD: ; jsig II>I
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
    call f_GDUtil__uget_fStringMaker ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp+24]
    call f_GDUtil__uget_fStringMaker ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_delete_2__hII ; jsig III>I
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
    push qword [rbp+24]
    call f_GDUtil__uget_fStringMaker ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_appendfloat_1__hD ; jsig II>I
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
f_GDUtil__m_ToNotString_1__pI: ; jsig II>I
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

