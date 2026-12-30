;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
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
; jpackage org.allbinary.game.layer

; jclass GDGameLayerFactory extends Object
; jfield GDGameLayerFactory logUtil behaviorList groupInterface animationInterfaceFactoryInterfaceArray proceduralAnimationInterfaceFactoryInterfaceArray layerInfo rectangleArrayOfArrays animationBehaviorFactory gameLayerList gameLayerDestroyedList resetAnimationBehavior
; jreflect GDGameLayerFactory logUtil:20:LogUtil behaviorList:20:BasicArrayList groupInterface:20:Group[] animationInterfaceFactoryInterfaceArray:20:AnimationInterfaceFactoryInterface[] proceduralAnimationInterfaceFactoryInterfaceArray:20:BasicAnimationInterfaceFactoryInterface[] layerInfo:20:Rectangle rectangleArrayOfArrays:20:Rectangle[][] animationBehaviorFactory:20:GDAnimationBehaviorBaseFactory gameLayerList:20:BasicArrayList gameLayerDestroyedList:20:BasicArrayList resetAnimationBehavior:20:boolean
; jprim GDGameLayerFactory resetAnimationBehavior
; jfref GDGameLayerFactory logUtil:LogUtil behaviorList:BasicArrayList groupInterface:Group[] animationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] proceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] layerInfo:Rectangle rectangleArrayOfArrays:Rectangle[][] animationBehaviorFactory:GDAnimationBehaviorBaseFactory gameLayerList:BasicArrayList gameLayerDestroyedList:BasicArrayList
section .data
g_GDGameLayerFactory__sinit: dq 0
section .text
f_GDGameLayerFactory__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDGameLayerFactory__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDGameLayerFactory__sinit], 1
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
f_GDGameLayerFactory__initFields: ; jsig I>I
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
    call f_LogUtil__s_getInstance_0 ; jsig >I
    push rax
    call f_GDGameLayerFactory__uset_logUtil ; jsig II>I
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
f_GDGameLayerFactory__init_10: ; jsig IIIIIIIIIII>I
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
    push qword [rbp+96]
    call f_GDGameLayerFactory__initFields ; jsig I>I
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
    push qword [rbp+96]
    push qword [rbp-32]
    call f_GDGameLayerFactory__uset_groupInterface ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-40]
    call f_GDGameLayerFactory__uset_behaviorList ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-48]
    call f_GDGameLayerFactory__uset_animationInterfaceFactoryInterfaceArray ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-56]
    call f_GDGameLayerFactory__uset_proceduralAnimationInterfaceFactoryInterfaceArray ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-64]
    call f_GDGameLayerFactory__uset_layerInfo ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-72]
    call f_GDGameLayerFactory__uset_rectangleArrayOfArrays ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-80]
    call f_GDGameLayerFactory__uset_animationBehaviorFactory ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-16]
    call f_GDGameLayerFactory__uset_gameLayerList ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-24]
    call f_GDGameLayerFactory__uset_gameLayerDestroyedList ; jsig II>I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-88]
    call f_GDGameLayerFactory__uset_resetAnimationBehavior ; jsig II>I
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
f_GDGameLayerFactory__new_10: ; jsig IIIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDGameLayerFactory__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDGameLayerFactory
    push jsize_GDGameLayerFactory
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+88]
    push qword [rbp+80]
    push qword [rbp+72]
    push qword [rbp+64]
    push qword [rbp+56]
    push qword [rbp+48]
    push qword [rbp+40]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDGameLayerFactory__init_10 ; jsig IIIIIIIIIII>I
    add rsp, 88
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
; jstr 75cbd78fea77b3af18b4 5 101 109 112 116 121
; jstr c7479cc9114f137e273b 16 32 71 68 79 98 106 101 99 116 32 110 97 109 101 58 32
; jstr 8fb9dd60997045f7a940 47 32 97 110 105 109 97 116 105 111 110 73 110 116 101 114 102 97 99 101 70 97 99 116 111 114 121 73 110 116 101 114 102 97 99 101 65 114 114 97 121 32 115 105 122 101 58 32
; jstr 60e1ae497bf08cec1f22 45 32 97 110 105 109 97 116 105 111 110 73 110 116 101 114 102 97 99 101 70 97 99 116 111 114 121 73 110 116 101 114 102 97 99 101 65 114 114 97 121 91 48 93 58 32
; jstr 5063fe67fa58a8c706bd 6 99 114 101 97 116 101
f_GDGameLayerFactory__m_create_6__pISODDO__xint_String_GDObject_float_float_GDConditionWithGroupActions: ; jsig IIIIIII>I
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
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jgetf_name__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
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
    mov [rbp-64], rax
    push qword [rbp+64]
    call f_GDGameLayerFactory__uget_animationInterfaceFactoryInterfaceArray ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    test rax, rax
    jle .L2
    push qword [rbp+64]
    call f_GDGameLayerFactory__uget_animationInterfaceFactoryInterfaceArray ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    jmp .L3
.L2:
    lea rax, [jlso_75cbd78fea77b3af18b4]
    shr rax, 3
.L3:
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp+64]
    call f_GDGameLayerFactory__uget_logUtil ; jsig I>I
    add rsp, 8
    push rax
    call f_StringMaker__new_0 ; jsig >I
    push rax
    push qword [rbp-24]
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_c7479cc9114f137e273b]
    shr rax, 3
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    call f_jgetf_name__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_8fb9dd60997045f7a940]
    shr rax, 3
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+64]
    call f_GDGameLayerFactory__uget_animationInterfaceFactoryInterfaceArray ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_appendint_1__hI ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_60e1ae497bf08cec1f22]
    shr rax, 3
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-72]
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    lea rax, [jlso_5063fe67fa58a8c706bd]
    shr rax, 3
    push rax
    call f_Exception__new_0 ; jsig >I
    push rax
    call f_jm_put_4__hSOSO ; jsig IIIII>I
    add rsp, 40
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
    call f_PointFactory__s_getInstance_0 ; jsig >I
    push rax
    call f_jgetf_ZERO_ZERO ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDGameLayerFactory__uget_layerInfo ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDGameLayerFactory__uget_layerInfo ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getHeight_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III>I
    add rsp, 24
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
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    call f_jm_updateScale_2__hDD__xfloat_float ; jsig III>I
    add rsp, 24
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
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig >I
    push rax
    push 0
    call f_jm_getInstance_1__hI ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+64]
    call f_GDGameLayerFactory__uget_gameLayerList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDGameLayerFactory__uget_gameLayerDestroyedList ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDGameLayerFactory__uget_behaviorList ; jsig I>I
    add rsp, 8
    push rax
    push 9600
    push 9600
    call f_VelocityProperties__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_RemoteInfo__sget_REMOTE_INFO ; jsig >I
    push rax
    push qword [rbp+64]
    call f_GDGameLayerFactory__uget_groupInterface ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push qword [rbp+64]
    call f_GDGameLayerFactory__uget_animationInterfaceFactoryInterfaceArray ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDGameLayerFactory__uget_proceduralAnimationInterfaceFactoryInterfaceArray ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp+64]
    call f_GDGameLayerFactory__uget_rectangleArrayOfArrays ; jsig I>I
    add rsp, 8
    push rax
    call f_ViewPosition__s_getInstanceD_0 ; jsig >I
    push rax
    push qword [rbp-32]
    push qword [rbp+64]
    call f_GDGameLayerFactory__uget_animationBehaviorFactory ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_create_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDGameLayerFactory__uget_resetAnimationBehavior ; jsig I>I
    add rsp, 8
    push rax
    call f_GDGameLayer__new_16 ; jsig IIIIIIIIIIIIIIII>I
    add rsp, 128
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp-8]
    push qword [rbp-72]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

