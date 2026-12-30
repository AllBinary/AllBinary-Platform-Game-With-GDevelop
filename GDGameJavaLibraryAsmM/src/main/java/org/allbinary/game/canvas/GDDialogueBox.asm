; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDDialogueBox extends Object
; jfield GDDialogueBox lines ids labels starts ends initialSpeed openOnAdd anywhere initialPause escape initialPortrait closeAtEnd controls widthMode spacing style bounds current focused speed revealed priorScale open pause portrait pendingClose layoutDirty picked inputFrame openedFrame pickedFrame advancedFrame typedFrame finishedFrame
; jreflect GDDialogueBox lines:18:ArrayList ids:18:ArrayList labels:18:ArrayList starts:18:ArrayList ends:18:ArrayList initialSpeed:18:double openOnAdd:18:boolean anywhere:18:boolean initialPause:18:boolean escape:18:boolean initialPortrait:18:boolean closeAtEnd:18:boolean controls:18:boolean widthMode:18:String spacing:18:int style:18:int[] bounds:2:int[] current:2:int focused:2:int speed:2:double revealed:2:double priorScale:2:double open:2:boolean pause:2:boolean portrait:2:boolean pendingClose:2:boolean layoutDirty:2:boolean picked:2:String inputFrame:2:long openedFrame:2:long pickedFrame:2:long advancedFrame:2:long typedFrame:2:long finishedFrame:2:long
; jprim GDDialogueBox initialSpeed openOnAdd anywhere initialPause escape initialPortrait closeAtEnd controls spacing current focused speed revealed priorScale open pause portrait pendingClose layoutDirty inputFrame openedFrame pickedFrame advancedFrame typedFrame finishedFrame
; jfref GDDialogueBox lines:ArrayList ids:ArrayList labels:ArrayList starts:ArrayList ends:ArrayList widthMode:String style:int[] bounds:int[] picked:String
section .data
g_GDDialogueBox__sinit: dq 0
g_GDDialogueBox__sv_EMPTY: dq 0
section .text
f_GDDialogueBox__sget_EMPTY: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    push qword [g_GDDialogueBox__sv_EMPTY]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDialogueBox__sset_EMPTY: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDDialogueBox__sv_EMPTY]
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
g_GDDialogueBox__sv_WIDTH: dq 0
section .text
f_GDDialogueBox__sget_WIDTH: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    mov rax, [g_GDDialogueBox__sv_WIDTH]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDialogueBox__sset_WIDTH: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDDialogueBox__sv_WIDTH], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDDialogueBox__sv_HEIGHT: dq 0
section .text
f_GDDialogueBox__sget_HEIGHT: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    mov rax, [g_GDDialogueBox__sv_HEIGHT]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDialogueBox__sset_HEIGHT: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDDialogueBox__sv_HEIGHT], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDDialogueBox__sv_BODY_LEFT: dq 0
section .text
f_GDDialogueBox__sget_BODY_LEFT: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    mov rax, [g_GDDialogueBox__sv_BODY_LEFT]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDialogueBox__sset_BODY_LEFT: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDDialogueBox__sv_BODY_LEFT], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDDialogueBox__sv_BODY_TOP: dq 0
section .text
f_GDDialogueBox__sget_BODY_TOP: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    mov rax, [g_GDDialogueBox__sv_BODY_TOP]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDialogueBox__sset_BODY_TOP: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDDialogueBox__sv_BODY_TOP], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDDialogueBox__sv_BODY_WIDTH: dq 0
section .text
f_GDDialogueBox__sget_BODY_WIDTH: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    mov rax, [g_GDDialogueBox__sv_BODY_WIDTH]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDialogueBox__sset_BODY_WIDTH: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDDialogueBox__sv_BODY_WIDTH], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDDialogueBox__sv_FULL_LEFT: dq 0
section .text
f_GDDialogueBox__sget_FULL_LEFT: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    mov rax, [g_GDDialogueBox__sv_FULL_LEFT]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDialogueBox__sset_FULL_LEFT: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDDialogueBox__sv_FULL_LEFT], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDDialogueBox__sv_BUTTON_WIDTH: dq 0
section .text
f_GDDialogueBox__sget_BUTTON_WIDTH: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    mov rax, [g_GDDialogueBox__sv_BUTTON_WIDTH]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDialogueBox__sset_BUTTON_WIDTH: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDDialogueBox__sv_BUTTON_WIDTH], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDDialogueBox__sv_BUTTON_HEIGHT: dq 0
section .text
f_GDDialogueBox__sget_BUTTON_HEIGHT: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    mov rax, [g_GDDialogueBox__sv_BUTTON_HEIGHT]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDialogueBox__sset_BUTTON_HEIGHT: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDDialogueBox__sv_BUTTON_HEIGHT], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDDialogueBox__sv_SIDE_MARGIN: dq 0
section .text
f_GDDialogueBox__sget_SIDE_MARGIN: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    mov rax, [g_GDDialogueBox__sv_SIDE_MARGIN]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDialogueBox__sset_SIDE_MARGIN: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDDialogueBox__sv_SIDE_MARGIN], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDDialogueBox__sv_MINIMUM_WIDTH: dq 0
section .text
f_GDDialogueBox__sget_MINIMUM_WIDTH: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    mov rax, [g_GDDialogueBox__sv_MINIMUM_WIDTH]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDialogueBox__sset_MINIMUM_WIDTH: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDDialogueBox__sv_MINIMUM_WIDTH], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDDialogueBox__sv_GAP: dq 0
section .text
f_GDDialogueBox__sget_GAP: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    mov rax, [g_GDDialogueBox__sv_GAP]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDialogueBox__sset_GAP: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDDialogueBox__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDDialogueBox__sv_GAP], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr d41d8cd98f00b204e980 0
f_GDDialogueBox__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDDialogueBox__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDDialogueBox__sinit], 1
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
    lea rax, [g_GDDialogueBox__sv_EMPTY]
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push 0
    push 0
    push 0
    push 0
    push 0
    push 0
    push 0
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    push 0
    push 0
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__new_11 ; jsig IIIIIIIIIII>I
    add rsp, 88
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
    mov qword [g_GDDialogueBox__sv_WIDTH], 0
    mov qword [g_GDDialogueBox__sv_HEIGHT], 1
    mov qword [g_GDDialogueBox__sv_BODY_LEFT], 2
    mov qword [g_GDDialogueBox__sv_BODY_TOP], 3
    mov qword [g_GDDialogueBox__sv_BODY_WIDTH], 4
    mov qword [g_GDDialogueBox__sv_FULL_LEFT], 5
    mov qword [g_GDDialogueBox__sv_BUTTON_WIDTH], 6
    mov qword [g_GDDialogueBox__sv_BUTTON_HEIGHT], 7
    mov qword [g_GDDialogueBox__sv_SIDE_MARGIN], 8
    mov qword [g_GDDialogueBox__sv_MINIMUM_WIDTH], 9
    mov qword [g_GDDialogueBox__sv_GAP], 10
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
f_GDDialogueBox__initFields: ; jsig I>I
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
    call f_GDDialogueBox__uset_lines ; jsig II>I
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
    call f_GDDialogueBox__uset_ids ; jsig II>I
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
    call f_GDDialogueBox__uset_labels ; jsig II>I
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
    call f_GDDialogueBox__uset_starts ; jsig II>I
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
    call f_ArrayList__new_0 ; jsig >I
    push rax
    call f_GDDialogueBox__uset_ends ; jsig II>I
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
    call f_GDDialogueBox__uset_bounds ; jsig II>I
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
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDDialogueBox__uset_priorScale ; jsig II>I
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
    call f_GDDialogueBox__uset_picked ; jsig II>I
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
    push -1
    call f_GDDialogueBox__uset_inputFrame ; jsig II>I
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
    push -1
    call f_GDDialogueBox__uset_openedFrame ; jsig II>I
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
    push qword [rbp+16]
    push -1
    call f_GDDialogueBox__uset_pickedFrame ; jsig II>I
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
    push qword [rbp+16]
    push -1
    call f_GDDialogueBox__uset_advancedFrame ; jsig II>I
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
    push qword [rbp+16]
    push -1
    call f_GDDialogueBox__uset_typedFrame ; jsig II>I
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
    push qword [rbp+16]
    push -1
    call f_GDDialogueBox__uset_finishedFrame ; jsig II>I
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
f_GDDialogueBox__init_11: ; jsig IIIIIIIIIIII>I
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
    mov rax, [rbp+96]
    mov [rbp-16], rax
    mov rax, [rbp+88]
    mov [rbp-24], rax
    mov rax, [rbp+80]
    mov [rbp-32], rax
    mov rax, [rbp+72]
    mov [rbp-40], rax
    mov rax, [rbp+64]
    mov [rbp-48], rax
    mov rax, [rbp+56]
    mov [rbp-56], rax
    mov rax, [rbp+48]
    mov [rbp-64], rax
    mov rax, [rbp+40]
    mov [rbp-72], rax
    mov rax, [rbp+32]
    mov [rbp-80], rax
    mov rax, [rbp+24]
    mov [rbp-88], rax
    mov rax, [rbp+16]
    mov [rbp-96], rax
    push qword [rbp+104]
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
    push qword [rbp+104]
    call f_GDDialogueBox__initFields ; jsig I>I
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
    push qword [rbp+104]
    push qword [rbp-16]
    call f_GDDialogueBox__uset_initialSpeed ; jsig II>I
    add rsp, 16
    push qword [rbp+104]
    push qword [rbp-24]
    call f_GDDialogueBox__uset_openOnAdd ; jsig II>I
    add rsp, 16
    push qword [rbp+104]
    push qword [rbp-32]
    call f_GDDialogueBox__uset_anywhere ; jsig II>I
    add rsp, 16
    push qword [rbp+104]
    push qword [rbp-40]
    call f_GDDialogueBox__uset_initialPause ; jsig II>I
    add rsp, 16
    push qword [rbp+104]
    push qword [rbp-48]
    call f_GDDialogueBox__uset_escape ; jsig II>I
    add rsp, 16
    push qword [rbp+104]
    push qword [rbp-56]
    call f_GDDialogueBox__uset_initialPortrait ; jsig II>I
    add rsp, 16
    push qword [rbp+104]
    push qword [rbp-64]
    call f_GDDialogueBox__uset_closeAtEnd ; jsig II>I
    add rsp, 16
    push qword [rbp+104]
    push qword [rbp-72]
    call f_GDDialogueBox__uset_controls ; jsig II>I
    add rsp, 16
    push qword [rbp+104]
    push qword [rbp-80]
    call f_GDDialogueBox__uset_widthMode ; jsig II>I
    add rsp, 16
    push qword [rbp+104]
    push qword [rbp-88]
    call f_GDDialogueBox__uset_spacing ; jsig II>I
    add rsp, 16
    push qword [rbp+104]
    push qword [rbp-96]
    call f_GDDialogueBox__uset_style ; jsig II>I
    add rsp, 16
    push qword [rbp+104]
    call f_jm_reset_0 ; jsig I>I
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
f_GDDialogueBox__new_11: ; jsig IIIIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDDialogueBox__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDDialogueBox
    push jsize_GDDialogueBox
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+96]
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
    call f_GDDialogueBox__init_11 ; jsig IIIIIIIIIIII>I
    add rsp, 96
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
; jstr d41d8cd98f00b204e980 0
f_GDDialogueBox__m_reset_0: ; jsig I>I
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
    push 0
    call f_GDDialogueBox__uset_open ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDDialogueBox__uget_initialPause ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__uset_pause ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDDialogueBox__uget_initialPortrait ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__uset_portrait ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDDialogueBox__uget_initialSpeed ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__uset_speed ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+16]
    push -1
    call f_GDDialogueBox__uset_inputFrame ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push -1
    call f_GDDialogueBox__uset_openedFrame ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push -1
    call f_GDDialogueBox__uset_pickedFrame ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push -1
    call f_GDDialogueBox__uset_finishedFrame ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push -1
    call f_GDDialogueBox__uset_advancedFrame ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push -1
    call f_GDDialogueBox__uset_typedFrame ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDDialogueBox__uset_picked ; jsig II>I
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
f_GDDialogueBox__m_clear_0: ; jsig I>I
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
    call f_GDDialogueBox__uget_lines ; jsig I>I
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
    call f_GDDialogueBox__uget_ids ; jsig I>I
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
    push qword [rbp+16]
    call f_GDDialogueBox__uget_labels ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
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
    push qword [rbp+16]
    push 0
    call f_GDDialogueBox__uset_current ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_GDDialogueBox__uset_focused ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDDialogueBox__uset_revealed ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push 1
    call f_GDDialogueBox__uset_layoutDirty ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__uset_bounds ; jsig II>I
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
f_GDDialogueBox__m_setPause_2__pOZ__xGDInstructionState_boolean: ; jsig III>I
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
    call f_GDDialogueBox__uget_open ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp+32]
    call f_GDDialogueBox__uget_pause ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-24]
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
    cmp qword [rbp-24], 0
    jz .L4
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jgetf_timeScale__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__uset_priorScale ; jsig II>I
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
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    jmp .L7
.L4:
    push qword [rbp-16]
    push qword [rbp+32]
    call f_GDDialogueBox__uget_priorScale ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_timeScale__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig II>I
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
.L7:
.L1:
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDDialogueBox__uset_pause ; jsig II>I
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
f_GDDialogueBox__m_setPortrait_1__pZ: ; jsig II>I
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
    call f_GDDialogueBox__uset_portrait ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push 1
    call f_GDDialogueBox__uset_layoutDirty ; jsig II>I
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
f_GDDialogueBox__m_setSpeed_1__pD: ; jsig II>I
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
    call f_GDDialogueBox__uset_speed ; jsig II>I
    add rsp, 16
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-16]
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L1
    push qword [rbp+24]
    call f_jm_skip_0 ; jsig I>I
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
f_GDDialogueBox__m_open_1__pO__xGDInstructionState: ; jsig II>I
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
    call f_GDDialogueBox__uget_open ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L2
    push qword [rbp+24]
    call f_GDDialogueBox__uget_pause ; jsig I>I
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
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jgetf_timeScale__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__uset_priorScale ; jsig II>I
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
.L1:
    push qword [rbp+24]
    push 1
    call f_GDDialogueBox__uset_open ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_frameIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__uset_openedFrame ; jsig II>I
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDDialogueBox__uget_openedFrame ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__uset_inputFrame ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+24]
    push 0
    call f_GDDialogueBox__uset_pendingClose ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push 0
    call f_GDDialogueBox__uset_current ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    call f_jm_loadLine_0__of_org_dallbinary_dgame_dcanvas_dGDDialogueBox ; jsig I>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDialogueBox__m_close_1__pO__xGDInstructionState: ; jsig II>I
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
    call f_GDDialogueBox__uget_open ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp+24]
    call f_GDDialogueBox__uget_pause ; jsig I>I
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
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDDialogueBox__uget_priorScale ; jsig I>I
    add rsp, 8
    push rax
    call f_jsetf_timeScale__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig II>I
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
.L1:
    push qword [rbp+24]
    push 0
    call f_GDDialogueBox__uset_open ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push 0
    call f_GDDialogueBox__uset_pendingClose ; jsig II>I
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
f_GDDialogueBox__m_addLine_5__pOSSSZ__xGDInstructionState_String_String_String_boolean: ; jsig IIIIII>I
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
    cmp qword [rbp-48], 0
    jz .L1
    push qword [rbp+56]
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
.L1:
    push qword [rbp+56]
    call f_GDDialogueBox__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    call f_GDDialogueBox_Line__new_3 ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_add_1__hO__xGDDialogueBox_Line ; jsig II>I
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
    push qword [rbp+56]
    push 0
    call f_GDDialogueBox__uset_pendingClose ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push qword [rbp+56]
    call f_GDDialogueBox__uget_open ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L5
    push qword [rbp+56]
    call f_GDDialogueBox__uget_openOnAdd ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L7
    cmp qword [rbp-48], 0
    jz .L5
.L7:
    mov eax, 1
    jmp .L6
.L5:
    xor eax, eax
.L6:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp+56]
    push qword [rbp-16]
    call f_jm_open_1__hO__xGDInstructionState ; jsig II>I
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
.L4:
    push qword [rbp-8]
    push qword [rbp+56]
    call f_GDDialogueBox__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    cmp rax, 1
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp+56]
    call f_jm_loadLine_0__of_org_dallbinary_dgame_dcanvas_dGDDialogueBox ; jsig I>I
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
f_GDDialogueBox__m_addChoice_2__pSS: ; jsig III>I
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
    call f_GDDialogueBox__uget_ids ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hS ; jsig II>I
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
    push qword [rbp+32]
    call f_GDDialogueBox__uget_labels ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-24]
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
    push qword [rbp+32]
    push 1
    call f_GDDialogueBox__uset_layoutDirty ; jsig II>I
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
f_GDDialogueBox__m_loadLine_0: ; jsig I>I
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
    call f_GDDialogueBox__uset_focused ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDDialogueBox__uset_revealed ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push 1
    call f_GDDialogueBox__uset_layoutDirty ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDDialogueBox__uget_speed ; jsig I>I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jb .L2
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
    push qword [rbp+16]
    call f_jm_skip_0 ; jsig I>I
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
f_GDDialogueBox__m_skip_0: ; jsig I>I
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
    call f_GDDialogueBox__uget_current ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDDialogueBox__uget_lines ; jsig I>I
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
    jz .L1
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDDialogueBox__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDDialogueBox__uget_current ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_body__of_org_dallbinary_dgame_dcanvas_dGDDialogueBox_iLine ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_GDDialogueBox__uset_revealed ; jsig II>I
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
f_GDDialogueBox__m_typing_0: ; jsig I>I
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
    call f_GDDialogueBox__uget_open ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp+16]
    call f_GDDialogueBox__uget_current ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDDialogueBox__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L1
    push qword [rbp+16]
    call f_GDDialogueBox__uget_revealed ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDDialogueBox__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDDialogueBox__uget_current ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_body__of_org_dallbinary_dgame_dcanvas_dGDDialogueBox_iLine ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm1, rax
    movq xmm0, rcx
    ucomisd xmm0, xmm1
    jbe .L1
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
f_GDDialogueBox__m_waiting_0: ; jsig I>I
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
    call f_GDDialogueBox__uget_open ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp+16]
    call f_jm_typing_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L1
    push qword [rbp+16]
    call f_GDDialogueBox__uget_current ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp+16]
    call f_GDDialogueBox__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L1
    push qword [rbp+16]
    call f_GDDialogueBox__uget_ids ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L1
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
f_GDDialogueBox__m_isOpen_0: ; jsig I>I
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
    call f_GDDialogueBox__uget_open ; jsig I>I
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
f_GDDialogueBox__m_finished_1__pL: ; jsig II>I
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
    call f_GDDialogueBox__uget_finishedFrame ; jsig I>I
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
f_GDDialogueBox__m_advanced_1__pL: ; jsig II>I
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
    call f_GDDialogueBox__uget_advancedFrame ; jsig I>I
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
f_GDDialogueBox__m_typed_1__pL: ; jsig II>I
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
    call f_GDDialogueBox__uget_typedFrame ; jsig I>I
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
f_GDDialogueBox__m_chose_1__pL: ; jsig II>I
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
    call f_GDDialogueBox__uget_pickedFrame ; jsig I>I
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
; jstr d41d8cd98f00b204e980 0
f_GDDialogueBox__m_picked_1__pL: ; jsig II>I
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
    call f_jm_chose_1__hL__xlong ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+24]
    call f_GDDialogueBox__uget_picked ; jsig I>I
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
; jstr d41d8cd98f00b204e980 0
f_GDDialogueBox__m_focusedChoice_0: ; jsig I>I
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
    call f_jm_waiting_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp+16]
    call f_GDDialogueBox__uget_ids ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDDialogueBox__uget_focused ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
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
; jstr d41d8cd98f00b204e980 0
f_GDDialogueBox__m_speaker_0: ; jsig I>I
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
    call f_GDDialogueBox__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    jmp .L2
.L1:
    push qword [rbp+16]
    call f_GDDialogueBox__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDDialogueBox__uget_current ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_speaker__of_org_dallbinary_dgame_dcanvas_dGDDialogueBox_iLine ; jsig I>I
    add rsp, 8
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
; jstr d41d8cd98f00b204e980 0
f_GDDialogueBox__m_portrait_0: ; jsig I>I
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
    call f_GDDialogueBox__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    jmp .L2
.L1:
    push qword [rbp+16]
    call f_GDDialogueBox__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDDialogueBox__uget_current ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_portrait__of_org_dallbinary_dgame_dcanvas_dGDDialogueBox_iLine ; jsig I>I
    add rsp, 8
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
f_GDDialogueBox__m_lineIndex_0: ; jsig I>I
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
    call f_GDDialogueBox__uget_current ; jsig I>I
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
f_GDDialogueBox__m_lineCount_0: ; jsig I>I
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
    call f_GDDialogueBox__uget_lines ; jsig I>I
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
f_GDDialogueBox__m_advance_1__pO__xGDInstructionState: ; jsig II>I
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
    call f_GDDialogueBox__uget_open ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp+24]
    call f_GDDialogueBox__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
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
    push qword [rbp+24]
    call f_jm_typing_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    push qword [rbp+24]
    call f_jm_skip_0 ; jsig I>I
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
    jmp .L9
.L7:
    cmp qword [g_jexc], 0
    je .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L11
.L10:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_jm_waiting_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDDialogueBox__uget_ids ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDDialogueBox__uget_focused ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_GDDialogueBox__uset_picked ; jsig II>I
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
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_frameIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__uset_pickedFrame ; jsig II>I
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
    push qword [rbp+24]
    call f_jm_clear_0 ; jsig I>I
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDDialogueBox__uget_closeAtEnd ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__uset_pendingClose ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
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
    push qword [rbp+24]
    call f_GDDialogueBox__uget_current ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp+24]
    call f_GDDialogueBox__uget_lines ; jsig I>I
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
    jz .L19
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDDialogueBox__uget_current ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    call f_GDDialogueBox__uset_current ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_frameIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__uset_advancedFrame ; jsig II>I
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
    push qword [rbp+24]
    call f_jm_loadLine_0__of_org_dallbinary_dgame_dcanvas_dGDDialogueBox ; jsig I>I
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
    jmp .L22
.L19:
    cmp qword [g_jexc], 0
    je .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L24
.L23:
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_frameIndex_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__uset_finishedFrame ; jsig II>I
    add rsp, 16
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
    push qword [rbp+24]
    call f_jm_clear_0 ; jsig I>I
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDDialogueBox__uget_closeAtEnd ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L27
    push qword [rbp+24]
    push qword [rbp-16]
    call f_jm_close_1__hO__xGDInstructionState ; jsig II>I
    add rsp, 16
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
.L27:
.L24:
.L22:
.L18:
.L16:
.L11:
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
; jstr 0dfbd70cabbc29508306 6 69 115 99 97 112 101
; jstr eefc319184bd4fce570e 2 85 112
; jstr b5d7817e114182faa7b2 1 119
; jstr c675e6b15e5c5d21a871 4 68 111 119 110
; jstr 3ec2a809ce5ffc324b96 1 115
; jstr 86e6ced8edcc390af9a2 5 83 112 97 99 101
; jstr 83e8d9416fbf007aa22e 6 82 101 116 117 114 110
f_GDDialogueBox__m_input_2__pOO__xGDInstructionState_GDGameLayer: ; jsig III>I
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
    call f_GDDialogueBox__uget_open ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp+32]
    call f_GDDialogueBox__uget_inputFrame ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-32]
    jne .L3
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+32]
    push qword [rbp-32]
    call f_GDDialogueBox__uset_inputFrame ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDDialogueBox__uget_pendingClose ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_close_1__hO__xGDInstructionState ; jsig II>I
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_jm_typing_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp+32]
    call f_GDDialogueBox__uget_revealed ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDDialogueBox__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDDialogueBox__uget_current ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jgetf_body__of_org_dallbinary_dgame_dcanvas_dGDDialogueBox_iLine ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+32]
    call f_GDDialogueBox__uget_revealed ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDDialogueBox__uget_speed ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jgetf_dialogueDelta__of_org_dallbinary_dgame_dcanvas_dGDInstructionState ; jsig I>I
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
    push rax
    call f_jr_dmin ; jsig II>I
    add rsp, 16
    push rax
    call f_GDDialogueBox__uset_revealed ; jsig II>I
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
    push qword [rbp+32]
    call f_GDDialogueBox__uget_revealed ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-40]
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp+32]
    push qword [rbp-32]
    call f_GDDialogueBox__uset_typedFrame ; jsig II>I
    add rsp, 16
.L10:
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDDialogueBox__uget_controls ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L16
    push qword [rbp-24]
    call f_jm_isVisible_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L16
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_gdLayerName__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_layerVisible_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    mov rax, [rbp-32]
    push rax
    push qword [rbp+32]
    call f_GDDialogueBox__uget_openedFrame ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    cmp rax, 2
    jge .L14
.L16:
    mov eax, 1
    jmp .L15
.L14:
    xor eax, eax
.L15:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L17
.L13:
    cmp qword [g_jexc], 0
    je .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
.L17:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDDialogueBox__uget_escape ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L20
    push qword [rbp-16]
    lea rax, [jlso_0dfbd70cabbc29508306]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L20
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
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_close_1__hO__xGDInstructionState ; jsig II>I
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L23
.L19:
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
    call f_jm_waiting_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L25
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDDialogueBox__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 2
    push rax
    mov rax, 4
    push rax
    push qword [rbp+32]
    call f_GDDialogueBox__uget_ids ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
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
    jz .L26
    push qword [rbp+32]
    push qword [rbp-24]
    call f_jm_getYP_0 ; jsig I>I
    add rsp, 8
    push rax
    push 0
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_choiceBounds_2__hIA__xint_intA__of_org_dallbinary_dgame_dcanvas_dGDDialogueBox ; jsig III>I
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
    jmp .L28
.L26:
    cmp qword [g_jexc], 0
    je .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L29:
.L28:
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp+32]
    call f_GDDialogueBox__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_titleHit_2__hOA ; jsig III>I
    add rsp, 24
    mov [rbp-40], rax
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
    cmp qword [rbp-40], 0
    jl .L31
    push qword [rbp+32]
    push qword [rbp-40]
    call f_GDDialogueBox__uset_focused ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_advance_1__hO__xGDInstructionState ; jsig II>I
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L31:
    push qword [rbp-8]
    push qword [rbp-16]
    lea rax, [jlso_eefc319184bd4fce570e]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L36
    push qword [rbp-16]
    lea rax, [jlso_b5d7817e114182faa7b2]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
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
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDDialogueBox__uget_focused ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDDialogueBox__uget_ids ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    sub rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    call f_GDDialogueBox__uget_ids ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jirem ; jsig II>I
    add rsp, 16
    push rax
    call f_GDDialogueBox__uset_focused ; jsig II>I
    add rsp, 16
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
    jmp .L38
.L33:
    cmp qword [g_jexc], 0
    je .L39
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L40
.L39:
    push qword [rbp-8]
    push qword [rbp-16]
    lea rax, [jlso_c675e6b15e5c5d21a871]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L44
    push qword [rbp-16]
    lea rax, [jlso_3ec2a809ce5ffc324b96]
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
    push qword [rbp+32]
    call f_GDDialogueBox__uget_focused ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    call f_GDDialogueBox__uget_ids ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jirem ; jsig II>I
    add rsp, 16
    push rax
    call f_GDDialogueBox__uset_focused ; jsig II>I
    add rsp, 16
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
.L40:
.L38:
    jmp .L48
.L25:
    cmp qword [g_jexc], 0
    je .L49
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L50
.L49:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDDialogueBox__uget_anywhere ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L52
    push qword [rbp-16]
    call f_jm_hasDialogueClick_0 ; jsig I>I
    add rsp, 8
    jmp .L53
.L52:
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_clicked_1__hO__xGDGameLayer ; jsig II>I
    add rsp, 16
.L53:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L51
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_advance_1__hO__xGDInstructionState ; jsig II>I
    add rsp, 16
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L55
.L51:
    cmp qword [g_jexc], 0
    je .L56
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L56:
.L55:
.L50:
.L48:
    push qword [rbp-8]
    push qword [rbp-16]
    lea rax, [jlso_86e6ced8edcc390af9a2]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L60
    push qword [rbp-16]
    lea rax, [jlso_83e8d9416fbf007aa22e]
    shr rax, 3
    push rax
    call f_jm_justPressed_1__hS__xString ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L58
.L60:
    mov eax, 1
    jmp .L59
.L58:
    xor eax, eax
.L59:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L57
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_advance_1__hO__xGDInstructionState ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L61
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L61:
    jmp .L62
.L57:
    cmp qword [g_jexc], 0
    je .L63
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L63:
.L62:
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
; jstr 6fdb7fe6e0562bf5d0a0 6 70 105 116 32 116 111
; jstr 4e5ee5b5a3caeb4d9444 17 70 105 116 32 116 111 32 101 97 99 104 32 108 97 98 101 108
f_GDDialogueBox__m_choiceBounds_2__pIA__xint_intA: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 136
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
    call f_GDDialogueBox__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_WIDTH ; jsig >I
    push rax
    call f_jr_aget ; jsig II>I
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
    push qword [rbp+32]
    call f_GDDialogueBox__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_HEIGHT ; jsig >I
    push rax
    call f_jr_aget ; jsig II>I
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
    push qword [rbp+32]
    call f_GDDialogueBox__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_SIDE_MARGIN ; jsig >I
    push rax
    call f_jr_aget ; jsig II>I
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
    call f_GDDialogueBox__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_BUTTON_HEIGHT ; jsig >I
    push rax
    call f_jr_aget ; jsig II>I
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
    call f_GDDialogueBox__uget_ids ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-56]
    push rax
    push qword [rbp+32]
    call f_GDDialogueBox__uget_spacing ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    call f_GDDialogueBox__uget_spacing ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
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
    call f_GDDialogueBox__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_GAP ; jsig >I
    push rax
    call f_jr_aget ; jsig II>I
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
    mov rax, [rbp-64]
    add rax, [rbp-72]
    movsxd rax, eax
    add rax, 8
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-16]
    cmp rax, rcx
    jl .L7
    xor eax, eax
    sub rax, [rbp-64]
    movsxd rax, eax
    sub rax, [rbp-72]
    movsxd rax, eax
    jmp .L8
.L7:
    mov rax, [rbp-40]
    add rax, [rbp-72]
    movsxd rax, eax
.L8:
    mov [rbp-80], rax
    mov rax, 2
    push rax
    mov rax, 4
    push rax
    push qword [rbp+32]
    call f_GDDialogueBox__uget_ids ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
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
    push qword [rbp-88]
    push 0
    push qword [rbp-32]
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    push qword [rbp-88]
    push 1
    push qword [rbp-40]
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
    xor eax, eax
    mov [rbp-96], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
    mov rax, [rbp-24]
    mov [rbp-112], rax
    push qword [rbp-112]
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
    xor eax, eax
    mov [rbp-120], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-128], rax
.L13:
    push qword [rbp-128]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    mov rax, [rbp-120]
    push rax
    push qword [rbp-112]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L15
    jmp .L14
.L15:
    push qword [rbp-112]
    push qword [rbp-120]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-136], rax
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
    inc qword [rbp-120]
    push qword [rbp-96]
    push qword [rbp-136]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
    jmp .L13
.L14:
    push qword [rbp-104]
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
    xor eax, eax
    mov [rbp-104], rax
    mov rax, 1
    mov [rbp-112], rax
.L18:
    cmp qword [rbp-112], 0
    jnz .L20
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    mov [rbp-104], rax
.L20:
    mov qword [rbp-112], 0
    push qword [rbp-8]
    mov rax, [rbp-104]
    push rax
    push qword [rbp+32]
    call f_GDDialogueBox__uget_ids ; jsig I>I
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
    jnz .L21
    jmp .L19
.L21:
    push qword [rbp+32]
    call f_GDDialogueBox__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_BUTTON_WIDTH ; jsig >I
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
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
    mov rax, [rbp-104]
    push rax
    push qword [rbp-24]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L24
    push qword [rbp+32]
    call f_GDDialogueBox__uget_widthMode ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_6fdb7fe6e0562bf5d0a0]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L24
    mov eax, 1
    jmp .L25
.L24:
    xor eax, eax
.L25:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L23
    push qword [rbp+32]
    call f_GDDialogueBox__uget_widthMode ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_4e5ee5b5a3caeb4d9444]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L26
    push qword [rbp-24]
    push qword [rbp-104]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    jmp .L27
.L26:
    mov rax, [rbp-96]
.L27:
    mov [rbp-128], rax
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
    lea rax, [rbp-120]
    push rax
    mov rax, 2
    imul rax, [rbp-48]
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-32]
    sub rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+32]
    call f_GDDialogueBox__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_MINIMUM_WIDTH ; jsig >I
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-128]
    add rax, [rbp-56]
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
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
    jz .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L29:
    jmp .L30
.L23:
    cmp qword [g_jexc], 0
    je .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L31:
.L30:
    mov rax, [rbp-104]
    imul rax, rax, 4
    movsxd rax, eax
    mov rcx, rax
    mov rax, 2
    add rax, rcx
    movsxd rax, eax
    mov [rbp-128], rax
    push qword [rbp-88]
    push qword [rbp-128]
    mov rax, [rbp-32]
    sub rax, [rbp-48]
    movsxd rax, eax
    sub rax, [rbp-120]
    movsxd rax, eax
    push rax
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
    push qword [rbp-88]
    mov rax, [rbp-128]
    add rax, 1
    movsxd rax, eax
    push rax
    mov rax, [rbp-80]
    push rax
    mov rax, [rbp-104]
    push rax
    mov rax, [rbp-56]
    push rax
    push qword [rbp+32]
    call f_GDDialogueBox__uget_spacing ; jsig I>I
    add rsp, 8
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
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    push qword [rbp-88]
    mov rax, [rbp-128]
    add rax, 2
    movsxd rax, eax
    push rax
    push qword [rbp-120]
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    push qword [rbp-88]
    mov rax, [rbp-128]
    add rax, 3
    movsxd rax, eax
    push rax
    push qword [rbp-56]
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    jmp .L18
.L19:
    cmp qword [g_jexc], 0
    je .L36
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L36:
    push qword [rbp+32]
    push qword [rbp-88]
    call f_GDDialogueBox__uset_bounds ; jsig II>I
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
f_GDDialogueBox__m_layoutBodyText_3__pSOI__xString_Font_int: ; jsig IIII>I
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
    push qword [rbp+40]
    call f_GDDialogueBox__uget_starts ; jsig I>I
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
    push qword [rbp+40]
    call f_GDDialogueBox__uget_ends ; jsig I>I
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
    xor eax, eax
    mov [rbp-40], rax
.L3:
    push qword [rbp-8]
    mov rax, [rbp-40]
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
    jnz .L5
    jmp .L4
.L5:
    mov rax, [rbp-40]
    mov [rbp-48], rax
    mov rax, -1
    mov [rbp-56], rax
.L6:
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp-16]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L9
    push qword [rbp-16]
    push qword [rbp-48]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    cmp rax, 10
    je .L9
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
    push qword [rbp-8]
    mov rax, [rbp-48]
    cmp rax, [rbp-40]
    jle .L12
    push qword [rbp-24]
    push qword [rbp-16]
    push qword [rbp-40]
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_stringWidth_1__hS__xString ; jsig II>I
    add rsp, 16
    cmp rax, [rbp-32]
    jle .L12
    mov eax, 1
    jmp .L13
.L12:
    xor eax, eax
.L13:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    jmp .L7
    jmp .L14
.L11:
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
    push qword [rbp-16]
    push qword [rbp-48]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    cmp rax, 32
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    mov rax, [rbp-48]
    mov [rbp-56], rax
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
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    mov [rbp-48], rax
    jmp .L6
.L7:
    cmp qword [g_jexc], 0
    je .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp-16]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L21
    push qword [rbp-16]
    push qword [rbp-48]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    cmp rax, 10
    je .L21
    mov rax, [rbp-56]
    cmp rax, [rbp-40]
    jle .L21
    mov eax, 1
    jmp .L22
.L21:
    xor eax, eax
.L22:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L20
    mov rax, [rbp-56]
    mov [rbp-48], rax
    jmp .L23
.L20:
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L24:
.L23:
    push qword [rbp+40]
    call f_GDDialogueBox__uget_starts ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hO__xINT ; jsig II>I
    add rsp, 16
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
    push qword [rbp+40]
    call f_GDDialogueBox__uget_ends ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hO__xINT ; jsig II>I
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
    mov rax, [rbp-48]
    mov [rbp-40], rax
.L27:
    push qword [rbp-8]
    mov rax, [rbp-40]
    push rax
    push qword [rbp-16]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L30
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    cmp rax, 32
    jne .L30
    mov eax, 1
    jmp .L31
.L30:
    xor eax, eax
.L31:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L29
    jmp .L28
.L29:
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
    jmp .L27
.L28:
    cmp qword [g_jexc], 0
    je .L32
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L32:
    push qword [rbp-8]
    mov rax, [rbp-40]
    push rax
    push qword [rbp-16]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L34
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    cmp rax, 10
    jne .L34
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
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
    jmp .L36
.L33:
    cmp qword [g_jexc], 0
    je .L37
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L37:
.L36:
    jmp .L3
.L4:
    cmp qword [g_jexc], 0
    je .L38
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L38:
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
; jstr 60f0933a262c16b7b738 1 62
f_GDDialogueBox__m_paint_5__pOIIII__xGraphics_int_int_int_int: ; jsig IIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 224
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
    push qword [rbp-8]
    push qword [rbp+56]
    call f_GDDialogueBox__uget_open ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp+56]
    call f_GDDialogueBox__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L4
    cmp qword [rbp-40], 0
    jle .L4
    cmp qword [rbp-48], 0
    jg .L2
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
    push qword [rbp+56]
    call f_GDDialogueBox__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+56]
    call f_GDDialogueBox__uget_current ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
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
    push qword [rbp-16]
    call f_jm_getFont_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp-16]
    call f_jm_getColor_0 ; jsig I>I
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
    mov rax, [rbp-40]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+56]
    call f_GDDialogueBox__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_WIDTH ; jsig >I
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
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
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    mov rax, [rbp-48]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+56]
    call f_GDDialogueBox__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_HEIGHT ; jsig >I
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-88], rax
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
    push qword [rbp+56]
    call f_GDDialogueBox__uget_portrait ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-56]
    call f_jgetf_portrait__of_org_dallbinary_dgame_dcanvas_dGDDialogueBox_iLine ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L12
    push qword [rbp+56]
    call f_GDDialogueBox__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_FULL_LEFT ; jsig >I
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+56]
    call f_GDDialogueBox__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_BODY_LEFT ; jsig >I
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L12
    mov eax, 1
    jmp .L13
.L12:
    xor eax, eax
.L13:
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
    cmp qword [rbp-96], 0
    jz .L15
    push qword [rbp+56]
    call f_GDDialogueBox__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_BODY_LEFT ; jsig >I
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    jmp .L16
.L15:
    push qword [rbp+56]
    call f_GDDialogueBox__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_FULL_LEFT ; jsig >I
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
.L16:
    mov [rbp-104], rax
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
    push 1
    push qword [rbp+56]
    call f_GDDialogueBox__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_BODY_WIDTH ; jsig >I
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+56]
    call f_GDDialogueBox__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_BODY_LEFT ; jsig >I
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    sub rax, [rbp-104]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-80]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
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
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
    mov rax, [rbp-32]
    push rax
    push qword [rbp+56]
    call f_GDDialogueBox__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_BODY_TOP ; jsig >I
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-88]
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
    push qword [rbp+56]
    call f_GDDialogueBox__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_WIDTH ; jsig >I
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cmp rax, 800
    jle .L20
    mov rax, 2712657
    jmp .L21
.L20:
    mov rax, 2384257
.L21:
    mov [rbp-128], rax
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
    call f_jr_lmark ; jsig >I
    mov [rbp-136], rax
    xor eax, eax
    mov [rbp-144], rax
.L23:
.L25:
    call f_jr_lmark ; jsig >I
    mov [rbp-152], rax
    call f_Font__sget_FACE_SYSTEM ; jsig >I
    push rax
    call f_Font__sget_STYLE_PLAIN ; jsig >I
    push rax
    push 10
    push qword [rbp-48]
    push 11
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_Font__s_getFont_3__hIII__xint_int_int ; jsig III>I
    add rsp, 24
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L27
    jmp .L26
.L27:
    call f_Font__sget_FACE_SYSTEM ; jsig >I
    push rax
    call f_Font__sget_STYLE_BOLD ; jsig >I
    push rax
    push 10
    push qword [rbp-48]
    push 11
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_Font__s_getFont_3__hIII__xint_int_int ; jsig III>I
    add rsp, 24
    mov [rbp-168], rax
    push qword [rbp-168]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L28
    jmp .L26
.L28:
    push qword [rbp-8]
    push qword [rbp+56]
    call f_GDDialogueBox__uget_layoutDirty ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L29
    call f_jr_lmark ; jsig >I
    mov [rbp-176], rax
    push qword [rbp+56]
    push qword [rbp-56]
    call f_jgetf_body__of_org_dallbinary_dgame_dcanvas_dGDDialogueBox_iLine ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-112]
    call f_jm_layoutBodyText_3__hSOI__xString_Font_int__of_org_dallbinary_dgame_dcanvas_dGDDialogueBox ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L30
    jmp .L26
.L30:
    push qword [rbp+56]
    call f_GDDialogueBox__uget_labels ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L31
    jmp .L26
.L31:
    xor eax, eax
    mov [rbp-192], rax
    mov rax, 1
    mov [rbp-200], rax
.L32:
    cmp qword [rbp-200], 0
    jnz .L34
    mov rax, [rbp-192]
    add rax, 1
    movsxd rax, eax
    mov [rbp-192], rax
.L34:
    mov qword [rbp-200], 0
    push qword [rbp-8]
    mov rax, [rbp-192]
    push rax
    push qword [rbp-184]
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
    jnz .L35
    jmp .L33
.L35:
    push qword [rbp-184]
    push qword [rbp-192]
    push qword [rbp-168]
    push qword [rbp+56]
    call f_GDDialogueBox__uget_labels ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-192]
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_stringWidth_1__hS__xString ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-80]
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
    call f_jr_aset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L36
    jmp .L26
.L36:
    jmp .L32
.L33:
    cmp qword [g_jexc], 0
    je .L37
    jmp .L26
.L37:
    push qword [rbp+56]
    mov rax, [rbp-32]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_choiceBounds_2__hIA__xint_intA__of_org_dallbinary_dgame_dcanvas_dGDDialogueBox ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L38
    jmp .L26
.L38:
    push qword [rbp+56]
    push 0
    call f_GDDialogueBox__uset_layoutDirty ; jsig II>I
    add rsp, 16
    push qword [rbp-176]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L29:
    push qword [rbp-16]
    push qword [rbp-24]
    mov rax, [rbp-32]
    push rax
    push qword [rbp-48]
    push 8
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-40]
    mov rax, [rbp-48]
    imul rax, rax, 7
    movsxd rax, eax
    push rax
    push 8
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-128]
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L39
    jmp .L26
.L39:
    push qword [rbp-16]
    mov rax, [rbp-24]
    add rax, 4
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp-48]
    push 8
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    add rax, 4
    movsxd rax, eax
    push rax
    mov rax, [rbp-40]
    sub rax, 8
    movsxd rax, eax
    push rax
    mov rax, [rbp-48]
    imul rax, rax, 7
    movsxd rax, eax
    push rax
    push 8
    call f_jidiv ; jsig II>I
    add rsp, 16
    sub rax, 8
    movsxd rax, eax
    push rax
    push 1450808
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L40
    jmp .L26
.L40:
    push qword [rbp-16]
    push qword [rbp-168]
    call f_jm_setFont_1__hO__xFont ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L41
    jmp .L26
.L41:
    push qword [rbp-8]
    push qword [rbp-56]
    call f_jgetf_speaker__of_org_dallbinary_dgame_dcanvas_dGDDialogueBox_iLine ; jsig I>I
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
    jz .L42
    mov rax, [rbp-40]
    imul rax, rax, 4
    movsxd rax, eax
    push rax
    push 5
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-40]
    push 4
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-168]
    push qword [rbp-56]
    call f_jgetf_speaker__of_org_dallbinary_dgame_dcanvas_dGDDialogueBox_iLine ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_stringWidth_1__hS__xString ; jsig II>I
    add rsp, 16
    add rax, 40
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-176], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L43
    jmp .L26
.L43:
    push qword [rbp-16]
    mov rax, [rbp-24]
    push rax
    push qword [rbp-40]
    push 16
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    push qword [rbp-176]
    push qword [rbp-48]
    push 4
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-128]
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L44
    jmp .L26
.L44:
    push qword [rbp-16]
    push qword [rbp-56]
    call f_jgetf_speaker__of_org_dallbinary_dgame_dcanvas_dGDDialogueBox_iLine ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp-40]
    push 16
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-176]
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
    push qword [rbp-48]
    push 8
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
    jz .L45
    jmp .L26
.L45:
    jmp .L46
.L42:
    cmp qword [g_jexc], 0
    je .L47
    jmp .L26
.L47:
.L46:
    cmp qword [rbp-96], 0
    jz .L48
    mov rax, [rbp-24]
    push rax
    push qword [rbp+56]
    call f_GDDialogueBox__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_FULL_LEFT ; jsig >I
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-80]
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
    mov [rbp-176], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L49
    jmp .L26
.L49:
    mov rax, [rbp-104]
    push rax
    push qword [rbp+56]
    call f_GDDialogueBox__uget_style ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueBox__sget_FULL_LEFT ; jsig >I
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-80]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    sub rax, 14
    movsxd rax, eax
    mov [rbp-184], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L50
    jmp .L26
.L50:
    push qword [rbp-16]
    push qword [rbp-176]
    push qword [rbp-120]
    push qword [rbp-184]
    push qword [rbp-184]
    push qword [rbp-128]
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L51
    jmp .L26
.L51:
    push qword [rbp-16]
    push qword [rbp-56]
    call f_jgetf_portrait__of_org_dallbinary_dgame_dcanvas_dGDDialogueBox_iLine ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-176]
    push rax
    push qword [rbp-184]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-120]
    push rax
    push qword [rbp-184]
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
    jz .L52
    jmp .L26
.L52:
.L48:
    push qword [rbp-16]
    push qword [rbp-160]
    call f_jm_setFont_1__hO__xFont ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L53
    jmp .L26
.L53:
    xor eax, eax
    mov [rbp-176], rax
    mov rax, 1
    mov [rbp-184], rax
.L54:
    cmp qword [rbp-184], 0
    jnz .L56
    mov rax, [rbp-176]
    add rax, 1
    movsxd rax, eax
    mov [rbp-176], rax
.L56:
    mov qword [rbp-184], 0
    push qword [rbp-8]
    mov rax, [rbp-176]
    push rax
    push qword [rbp+56]
    call f_GDDialogueBox__uget_starts ; jsig I>I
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
    jnz .L57
    jmp .L55
.L57:
    push qword [rbp+56]
    call f_GDDialogueBox__uget_starts ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-176]
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    mov [rbp-192], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L58
    jmp .L26
.L58:
    push qword [rbp+56]
    call f_GDDialogueBox__uget_ends ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-176]
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+56]
    call f_GDDialogueBox__uget_revealed ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-200], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L59
    jmp .L26
.L59:
    mov rax, [rbp-200]
    cmp rax, [rbp-192]
    jg .L60
    jmp .L54
.L60:
    push qword [rbp-16]
    push qword [rbp-56]
    call f_jgetf_body__of_org_dallbinary_dgame_dcanvas_dGDDialogueBox_iLine ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-192]
    push qword [rbp-200]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    mov rax, [rbp-24]
    push rax
    mov rax, [rbp-104]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-80]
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
    mov rax, [rbp-120]
    push rax
    mov rax, [rbp-176]
    push rax
    push qword [rbp-160]
    call f_jm_getHeight_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-160]
    call f_jm_getHeight_0 ; jsig I>I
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
    push 16777215
    call f_GDSettingsDialog__s_text_5__hOSIII__xGraphics_String_int_int_int ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L61
    jmp .L26
.L61:
    jmp .L54
.L55:
    cmp qword [g_jexc], 0
    je .L62
    jmp .L26
.L62:
    push qword [rbp-8]
    push qword [rbp+56]
    call f_jm_waiting_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L63
    push qword [rbp-16]
    push qword [rbp-168]
    call f_jm_setFont_1__hO__xFont ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L64
    jmp .L26
.L64:
    xor eax, eax
    mov [rbp-176], rax
    mov rax, 1
    mov [rbp-184], rax
.L65:
    cmp qword [rbp-184], 0
    jnz .L67
    mov rax, [rbp-176]
    add rax, 1
    movsxd rax, eax
    mov [rbp-176], rax
.L67:
    mov qword [rbp-184], 0
    push qword [rbp-8]
    mov rax, [rbp-176]
    push rax
    push qword [rbp+56]
    call f_GDDialogueBox__uget_ids ; jsig I>I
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
    jnz .L68
    jmp .L66
.L68:
    mov rax, 4
    imul rax, [rbp-176]
    movsxd rax, eax
    mov rcx, rax
    mov rax, 2
    add rax, rcx
    movsxd rax, eax
    mov [rbp-192], rax
    mov rax, [rbp-24]
    push rax
    push qword [rbp+56]
    call f_GDDialogueBox__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-192]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-80]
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
    mov [rbp-200], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L69
    jmp .L26
.L69:
    mov rax, [rbp-32]
    push rax
    push qword [rbp+56]
    call f_GDDialogueBox__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-192]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-88]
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
    mov [rbp-208], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L70
    jmp .L26
.L70:
    push qword [rbp+56]
    call f_GDDialogueBox__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-192]
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-80]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-216], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L71
    jmp .L26
.L71:
    push qword [rbp+56]
    call f_GDDialogueBox__uget_bounds ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-192]
    add rax, 3
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-224], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L72
    jmp .L26
.L72:
    push qword [rbp-16]
    push qword [rbp-200]
    push qword [rbp-208]
    push qword [rbp-216]
    push qword [rbp-224]
    mov rax, [rbp-176]
    push rax
    push qword [rbp+56]
    call f_GDDialogueBox__uget_focused ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L73
    mov rax, 9198374
    jmp .L74
.L73:
    mov rax, [rbp-128]
.L74:
    push rax
    call f_GDSettingsDialog__s_box_6__hOIIIII__xGraphics_int_int_int_int_int ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L75
    jmp .L26
.L75:
    push qword [rbp-16]
    push qword [rbp+56]
    call f_GDDialogueBox__uget_labels ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-176]
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-200]
    push rax
    push qword [rbp-216]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-208]
    push rax
    push qword [rbp-224]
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
    jz .L76
    jmp .L26
.L76:
    jmp .L65
.L66:
    cmp qword [g_jexc], 0
    je .L77
    jmp .L26
.L77:
    jmp .L78
.L63:
    cmp qword [g_jexc], 0
    je .L79
    jmp .L26
    jmp .L80
.L79:
    push qword [rbp-8]
    push qword [rbp+56]
    call f_jm_typing_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L81
    push qword [rbp-16]
    lea rax, [jlso_60f0933a262c16b7b738]
    shr rax, 3
    push rax
    mov rax, [rbp-24]
    add rax, [rbp-40]
    movsxd rax, eax
    sub rax, 46
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    add rax, [rbp-48]
    movsxd rax, eax
    sub rax, 34
    movsxd rax, eax
    push rax
    push 16768132
    call f_GDSettingsDialog__s_text_5__hOSIII__xGraphics_String_int_int_int ; jsig IIIII>I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L82
    jmp .L26
.L82:
    jmp .L83
.L81:
    cmp qword [g_jexc], 0
    je .L84
    jmp .L26
.L84:
.L83:
.L80:
.L78:
    push qword [rbp-152]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L26
    jmp .L25
.L26:
    push qword [rbp-136]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L24
    jmp .L23
.L24:
    push qword [rbp-136]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    call f_jr_excTake ; jsig >I
    mov [rbp-152], rax
    push qword [rbp-152]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-16]
    push qword [rbp-64]
    call f_jm_setFont_1__hO__xFont ; jsig II>I
    add rsp, 16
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
    push qword [rbp-16]
    push qword [rbp-72]
    call f_jm_setColor_1__hI__xint ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L86
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L86:
    push qword [rbp-152]
    call f_jr_excSet ; jsig I>I
    add rsp, 8
    push qword [rbp-136]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L87
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L87:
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

; jclass GDDialogueBox_Line extends Object
; jfield GDDialogueBox_Line speaker body portrait
; jreflect GDDialogueBox_Line speaker:18:String body:18:String portrait:18:String
; jfref GDDialogueBox_Line speaker:String body:String portrait:String
; jouter GDDialogueBox_Line GDDialogueBox
section .data
g_GDDialogueBox_Line__sinit: dq 0
section .text
f_GDDialogueBox_Line__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDDialogueBox_Line__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDDialogueBox_Line__sinit], 1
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
f_GDDialogueBox_Line__initFields: ; jsig I>I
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
f_GDDialogueBox_Line__init_3: ; jsig IIII>I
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
    call f_GDDialogueBox_Line__initFields ; jsig I>I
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
    call f_GDDialogueBox_Line__uset_speaker ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-24]
    call f_GDDialogueBox_Line__uset_body ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-32]
    call f_GDDialogueBox_Line__uset_portrait ; jsig II>I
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
f_GDDialogueBox_Line__new_3: ; jsig III>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDDialogueBox_Line__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDDialogueBox_Line
    push jsize_GDDialogueBox_Line
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDDialogueBox_Line__init_3 ; jsig IIII>I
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

