; Generated Code Do Not Modify
; jpackage org.allbinary.game.layer.form

; jinterface GDGameLayerItemStateListener
; jabstract GDGameLayerItemStateListener itemStateChanged_1
section .data
g_GDGameLayerItemStateListener__sinit: dq 0
section .text
f_GDGameLayerItemStateListener__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDGameLayerItemStateListener__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDGameLayerItemStateListener__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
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

