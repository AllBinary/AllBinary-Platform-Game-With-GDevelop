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
; jpackage org.allbinary.input.motion.button

; jclass GDGameNeededWithSensorTouchButtonsBuilder extends BaseTouchInput
; jfield GDGameNeededWithSensorTouchButtonsBuilder logUtil
; jreflect GDGameNeededWithSensorTouchButtonsBuilder logUtil:20:LogUtil
; jfref GDGameNeededWithSensorTouchButtonsBuilder logUtil:LogUtil
section .data
g_GDGameNeededWithSensorTouchButtonsBuilder__sinit: dq 0
section .text
f_GDGameNeededWithSensorTouchButtonsBuilder__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDGameNeededWithSensorTouchButtonsBuilder__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDGameNeededWithSensorTouchButtonsBuilder__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    call f_BaseTouchInput__clinit ; jsig >I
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
f_GDGameNeededWithSensorTouchButtonsBuilder__initFields: ; jsig I>I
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
    call f_GDGameNeededWithSensorTouchButtonsBuilder__uset_logUtil ; jsig II>I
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
f_GDGameNeededWithSensorTouchButtonsBuilder__init_0: ; jsig I>I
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
    call f_BaseTouchInput__init_0 ; jsig I>I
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
    call f_GDGameNeededWithSensorTouchButtonsBuilder__initFields ; jsig I>I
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
f_GDGameNeededWithSensorTouchButtonsBuilder__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDGameNeededWithSensorTouchButtonsBuilder__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDGameNeededWithSensorTouchButtonsBuilder
    push jsize_GDGameNeededWithSensorTouchButtonsBuilder
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDGameNeededWithSensorTouchButtonsBuilder__init_0 ; jsig I>I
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
f_GDGameNeededWithSensorTouchButtonsBuilder__m_getList_0: ; jsig I>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-16], rax
.L1:
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
    push qword [rbp+16]
    call f_GDGameNeededWithSensorTouchButtonsBuilder__uget_logUtil ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameNeededWithSensorTouchButtonsBuilder__uget_commonStrings ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameNeededWithSensorTouchButtonsBuilder__uget_commonStrings ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_putF_3__hUOU ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    call f_BasicArrayListD__new_0 ; jsig >I
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    call f_TouchButtonLocationHelper__new_0 ; jsig >I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    call f_BasicTouchButtonCellPositionFactory__new_0 ; jsig >I
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    call f_CommonButtons__s_getInstance_0 ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L2
.L7:
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig >I
    push rax
    push 0
    call f_jm_getInstance_1__hI ; jsig II>I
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
    jmp .L2
.L8:
    mov rax, [rbp-64]
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    call f_BasicTouchInputFactory__s_getInstance_0 ; jsig >I
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L9
    jmp .L2
.L9:
    push qword [rbp-80]
    call f_jgetf_LEFT ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-56]
    call f_jgetf_NORMAL_BUTTON ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_BOTTOM_LEFT ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getColumnsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getRowsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_FullTouchButton__new_7 ; jsig IIIIIII>I
    add rsp, 56
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L10
    jmp .L2
.L10:
    push qword [rbp-80]
    call f_jgetf_LEFT ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-56]
    call f_jgetf_NORMAL_BUTTON ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_BOTTOM_SECOND_FROM_LEFT ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getColumnsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getRowsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_FullTouchButton__new_7 ; jsig IIIIIII>I
    add rsp, 56
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L2
.L11:
    push qword [rbp-80]
    call f_jgetf_LEFT ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-56]
    call f_jgetf_NORMAL_BUTTON ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_SECOND_FROM_BOTTOM_LEFT ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getColumnsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getRowsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_FullTouchButton__new_7 ; jsig IIIIIII>I
    add rsp, 56
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L2
.L12:
    push qword [rbp-80]
    call f_jgetf_LEFT ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-56]
    call f_jgetf_NORMAL_BUTTON ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_SECOND_FROM_BOTTOM_SECOND_FROM_LEFT ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getColumnsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getRowsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_FullTouchButton__new_7 ; jsig IIIIIII>I
    add rsp, 56
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L2
.L13:
    push qword [rbp-80]
    call f_jgetf_RIGHT ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-56]
    call f_jgetf_NORMAL_BUTTON ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_BOTTOM_RIGHT ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getColumnsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getRowsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_FullTouchButton__new_7 ; jsig IIIIIII>I
    add rsp, 56
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    push qword [rbp-80]
    call f_jgetf_RIGHT ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-56]
    call f_jgetf_NORMAL_BUTTON ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_BOTTOM_SECOND_FROM_RIGHT ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getColumnsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getRowsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_FullTouchButton__new_7 ; jsig IIIIIII>I
    add rsp, 56
    mov [rbp-128], rax
    push qword [rbp-128]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
    push qword [rbp-80]
    call f_jgetf_RIGHT ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-56]
    call f_jgetf_NORMAL_BUTTON ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_SECOND_FROM_BOTTOM_RIGHT ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getColumnsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getRowsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_FullTouchButton__new_7 ; jsig IIIIIII>I
    add rsp, 56
    mov [rbp-136], rax
    push qword [rbp-136]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L2
.L16:
    push qword [rbp-80]
    call f_jgetf_RIGHT ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-56]
    call f_jgetf_NORMAL_BUTTON ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getColumnsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getRowsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_FullTouchButton__new_7 ; jsig IIIIIII>I
    add rsp, 56
    mov [rbp-144], rax
    push qword [rbp-144]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    push qword [rbp-32]
    push qword [rbp-88]
    call f_jm_add_1__hO__xTouchButton ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L2
.L18:
    push qword [rbp-32]
    push qword [rbp-96]
    call f_jm_add_1__hO__xTouchButton ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L2
.L19:
    push qword [rbp-32]
    push qword [rbp-104]
    call f_jm_add_1__hO__xTouchButton ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L2
.L20:
    push qword [rbp-32]
    push qword [rbp-112]
    call f_jm_add_1__hO__xTouchButton ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L2
.L21:
    push qword [rbp-32]
    push qword [rbp-120]
    call f_jm_add_1__hO__xTouchButton ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L22
    jmp .L2
.L22:
    push qword [rbp-32]
    push qword [rbp-128]
    call f_jm_add_1__hO__xTouchButton ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L23
    jmp .L2
.L23:
    push qword [rbp-32]
    push qword [rbp-136]
    call f_jm_add_1__hO__xTouchButton ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L24
    jmp .L2
.L24:
    push qword [rbp-32]
    push qword [rbp-144]
    call f_jm_add_1__hO__xTouchButton ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L25
    jmp .L2
.L25:
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jgetf_THIRD_FROM_BOTTOM_RIGHT ; jsig I>I
    add rsp, 8
    push rax
    call f_CellPositionFactory__s_getInstance_0 ; jsig >I
    push rax
    call f_jgetf_NONE__of_org_dallbinary_dgraphics_dCellPositionFactory ; jsig I>I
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
    jz .L26
    call f_jr_lmark ; jsig >I
    mov [rbp-152], rax
    push qword [rbp-80]
    call f_jgetf_SPECIAL_BUTTON_FIVE ; jsig I>I
    add rsp, 8
    push rax
    call f_TouchButtonGenericActionResource__s_getInstance_0 ; jsig >I
    push rax
    push qword [rbp-56]
    call f_jgetf_NORMAL_BUTTON ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_THIRD_FROM_BOTTOM_RIGHT ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getColumnsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getRowsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_TouchButton__s_createButton_6__hUUUUUU ; jsig IIIIII>I
    add rsp, 48
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L27
    jmp .L2
.L27:
    push qword [rbp-32]
    push qword [rbp-160]
    call f_jm_add_1__hO__xTouchButton ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L28
    jmp .L2
.L28:
    push qword [rbp-152]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L29
.L26:
    cmp qword [g_jexc], 0
    je .L30
    jmp .L2
.L30:
.L29:
    push qword [rbp-80]
    call f_jgetf_SPECIAL_BUTTON_SIX ; jsig I>I
    add rsp, 8
    push rax
    call f_TouchButtonGenericActionResource__s_getInstance_0 ; jsig >I
    push rax
    push qword [rbp-56]
    call f_jgetf_NORMAL_BUTTON ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_TOP_LEFT ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getColumnsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getRowsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_TouchButton__s_createButton_6__hUUUUUU ; jsig IIIIII>I
    add rsp, 48
    mov [rbp-152], rax
    push qword [rbp-152]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L31
    jmp .L2
.L31:
    push qword [rbp-80]
    call f_jgetf_SPECIAL_BUTTON_SEVEN_TESTING_ONLY ; jsig I>I
    add rsp, 8
    push rax
    call f_TouchButtonGenericActionResource__s_getInstance_0 ; jsig >I
    push rax
    push qword [rbp-56]
    call f_jgetf_NORMAL_BUTTON ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_TOP_SECOND_FROM_LEFT ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getColumnsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_getRowsRemainderHalf_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_TouchButton__s_createButton_6__hUUUUUU ; jsig IIIIII>I
    add rsp, 48
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L32
    jmp .L2
.L32:
    push qword [rbp-32]
    push qword [rbp-152]
    call f_jm_add_1__hO__xTouchButton ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L33
    jmp .L2
.L33:
    push qword [rbp-32]
    push qword [rbp-160]
    call f_jm_add_1__hO__xTouchButton ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L34
    jmp .L2
.L34:
    mov rax, [rbp-32]
    mov [rbp-168], rax
    cmp qword [g_jexc], 0
    je .L35
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    jmp .L2
.L35:
    push qword [rbp-8]
    push qword [rbp-168]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L36
    push jcid_Exception
    call f_jr_catch ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L36
    call f_jr_excTake ; jsig >I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+16]
    call f_GDGameNeededWithSensorTouchButtonsBuilder__uget_logUtil ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameNeededWithSensorTouchButtonsBuilder__uget_commonStrings ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameNeededWithSensorTouchButtonsBuilder__uget_commonStrings ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_GET_LIST ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hUOUO ; jsig IIIII>I
    add rsp, 40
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
    call f_BasicArrayListUtil__s_getInstance_0 ; jsig >I
    push rax
    call f_jm_getImmutableInstance_0 ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    cmp qword [g_jexc], 0
    je .L38
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L38:
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
.L36:
    cmp qword [g_jexc], 0
    je .L39
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L39:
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

