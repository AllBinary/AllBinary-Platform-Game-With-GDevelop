; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDDialogueTree extends Object
; jfield GDDialogueTree branches visited flags lines choices destinations enabled offsets directives commands nextDirective kind line command parameters cursor visible selected changed called waitUntil
; jreflect GDDialogueTree branches:18:HashMap visited:18:HashSet flags:18:HashMap lines:18:ArrayList choices:18:ArrayList destinations:18:ArrayList enabled:18:ArrayList offsets:18:ArrayList directives:18:ArrayList commands:18:HashMap nextDirective:2:int kind:2:String line:2:String command:2:String parameters:2:String cursor:2:int visible:2:int selected:2:int changed:2:long called:2:long waitUntil:2:long
; jprim GDDialogueTree nextDirective cursor visible selected changed called waitUntil
; jfref GDDialogueTree branches:HashMap visited:HashSet flags:HashMap lines:ArrayList choices:ArrayList destinations:ArrayList enabled:ArrayList offsets:ArrayList directives:ArrayList commands:HashMap kind:String line:String command:String parameters:String
section .data
g_GDDialogueTree__sinit: dq 0
g_GDDialogueTree__sv_RESOURCES: dq 0
section .text
f_GDDialogueTree__sget_RESOURCES: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDDialogueTree__clinit ; jsig >I
    push qword [g_GDDialogueTree__sv_RESOURCES]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDialogueTree__sset_RESOURCES: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDDialogueTree__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDDialogueTree__sv_RESOURCES]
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
g_GDDialogueTree__sv_HEX: dq 0
section .text
f_GDDialogueTree__sget_HEX: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDDialogueTree__clinit ; jsig >I
    push qword [g_GDDialogueTree__sv_HEX]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDDialogueTree__sset_HEX: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDDialogueTree__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDDialogueTree__sv_HEX]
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
; jstr d1b67c5a5ada49a35ea1 16 48 49 50 51 52 53 54 55 56 57 97 98 99 100 101 102
f_GDDialogueTree__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDDialogueTree__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDDialogueTree__sinit], 1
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
    lea rax, [g_GDDialogueTree__sv_RESOURCES]
    push rax
    call f_HashMap__new_0 ; jsig >I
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
    lea rax, [g_GDDialogueTree__sv_HEX]
    push rax
    lea rax, [jlso_d1b67c5a5ada49a35ea1]
    shr rax, 3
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
f_GDDialogueTree__initFields: ; jsig I>I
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
    call f_GDDialogueTree__uset_branches ; jsig II>I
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
    call f_HashSet__new_0 ; jsig >I
    push rax
    call f_GDDialogueTree__uset_visited ; jsig II>I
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
    call f_HashMap__new_0 ; jsig >I
    push rax
    call f_GDDialogueTree__uset_flags ; jsig II>I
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
    call f_GDDialogueTree__uset_lines ; jsig II>I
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
    call f_GDDialogueTree__uset_choices ; jsig II>I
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
    call f_ArrayList__new_0 ; jsig >I
    push rax
    call f_GDDialogueTree__uset_destinations ; jsig II>I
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
    call f_ArrayList__new_0 ; jsig >I
    push rax
    call f_GDDialogueTree__uset_enabled ; jsig II>I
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
    call f_ArrayList__new_0 ; jsig >I
    push rax
    call f_GDDialogueTree__uset_offsets ; jsig II>I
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
    call f_GDDialogueTree__uset_directives ; jsig II>I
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
    call f_HashMap__new_0 ; jsig >I
    push rax
    call f_GDDialogueTree__uset_commands ; jsig II>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDDialogueTree__uset_kind ; jsig II>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDDialogueTree__uset_line ; jsig II>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDDialogueTree__uset_command ; jsig II>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDDialogueTree__uset_parameters ; jsig II>I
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
    push qword [rbp+16]
    push -1
    call f_GDDialogueTree__uset_changed ; jsig II>I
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
    push qword [rbp+16]
    push -1
    call f_GDDialogueTree__uset_called ; jsig II>I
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
f_GDDialogueTree__init_0: ; jsig I>I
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
    call f_GDDialogueTree__initFields ; jsig I>I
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
f_GDDialogueTree__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDDialogueTree__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDDialogueTree
    push jsize_GDDialogueTree
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDDialogueTree__init_0 ; jsig I>I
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
; jstr 86486e3d4cc0db65583c 24 73 110 99 111 109 112 108 101 116 101 32 100 105 97 108 111 103 117 101 32 100 97 116 97
; jstr f2882f5351f145cf4a3c 21 73 110 118 97 108 105 100 32 100 105 97 108 111 103 117 101 32 100 97 116 97
; jstr cc216f19d82301d50718 5 85 84 70 45 56
f_GDDialogueTree__s_register_2__pSA: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 120
    call f_GDDialogueTree__clinit ; jsig >I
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
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    xor eax, eax
    mov [rbp-56], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
.L2:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    mov rax, [rbp-56]
    push rax
    push qword [rbp-48]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L4
    jmp .L3
.L4:
    push qword [rbp-48]
    push qword [rbp-56]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-72]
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
    inc qword [rbp-56]
    push qword [rbp-8]
    push qword [rbp-72]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    and rax, 1
    test rax, rax
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    lea rax, [jlso_86486e3d4cc0db65583c]
    shr rax, 3
    push rax
    call f_IOException__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I>I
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
    lea rax, [rbp-32]
    push rax
    mov rax, [rbp-32]
    push rax
    push qword [rbp-72]
    call f_jm_length_0 ; jsig I>I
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
    call f_jasg ; jsig II>I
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
    jmp .L2
.L3:
    push qword [rbp-40]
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
    push qword [rbp-32]
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    mov [rbp-48], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    mov rax, [rbp-24]
    mov [rbp-64], rax
    push qword [rbp-64]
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
    xor eax, eax
    mov [rbp-72], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
.L14:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    mov rax, [rbp-72]
    push rax
    push qword [rbp-64]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L16
    jmp .L15
.L16:
    push qword [rbp-64]
    push qword [rbp-72]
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
    jz .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
    inc qword [rbp-72]
    xor eax, eax
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L18:
    cmp qword [rbp-104], 0
    jnz .L20
    mov rax, [rbp-96]
    add rax, 2
    movsxd rax, eax
    mov [rbp-96], rax
.L20:
    mov qword [rbp-104], 0
    push qword [rbp-8]
    mov rax, [rbp-96]
    push rax
    push qword [rbp-88]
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
    jnz .L21
    jmp .L19
.L21:
    call f_GDDialogueTree__sget_HEX ; jsig >I
    push rax
    push qword [rbp-88]
    push qword [rbp-96]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-112], rax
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
    call f_GDDialogueTree__sget_HEX ; jsig >I
    push rax
    push qword [rbp-88]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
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
    cmp qword [rbp-112], 0
    jl .L25
    cmp qword [rbp-120], 0
    jge .L24
.L25:
    lea rax, [jlso_f2882f5351f145cf4a3c]
    shr rax, 3
    push rax
    call f_IOException__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I>I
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
.L24:
    push qword [rbp-40]
    lea rax, [rbp-48]
    push rax
    call f_jr_postinc ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-112]
    push 4
    call f_jishl ; jsig II>I
    add rsp, 16
    or rax, [rbp-120]
    movsx rax, al
    push rax
    call f_jr_aset ; jsig III>I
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
    jmp .L18
.L19:
    cmp qword [g_jexc], 0
    je .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L28:
    jmp .L14
.L15:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L29:
    call f_GDDialogueTree__sget_RESOURCES ; jsig >I
    push rax
    push qword [rbp-16]
    push qword [rbp-40]
    push 0
    push -1
    lea rax, [jlso_cc216f19d82301d50718]
    shr rax, 3
    push rax
    call f_jr_newStringBytes ; jsig IIII>I
    add rsp, 32
    push rax
    call f_jm_put_2__hSS ; jsig III>I
    add rsp, 24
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 1491f779b3b8fb2c3e5b 2 46 46
; jstr 42d582097bc31476ea73 1 58
; jstr 885bf69dc0168f362443 1 47
; jstr d646a899ef00959c2299 1 92
; jstr cb1678bee88b0df3db44 34 69 120 112 101 99 116 101 100 32 97 32 108 111 99 97 108 32 100 105 97 108 111 103 117 101 32 114 101 115 111 117 114 99 101
; jstr 7d20f4ef9e500fa9c9a9 22 77 105 115 115 105 110 103 32 100 105 97 108 111 103 117 101 32 102 105 108 101 32
f_GDDialogueTree__m_load_1__pS: ; jsig II>I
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
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L4
    push qword [rbp-16]
    lea rax, [jlso_1491f779b3b8fb2c3e5b]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L4
    push qword [rbp-16]
    lea rax, [jlso_42d582097bc31476ea73]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L4
    push qword [rbp-16]
    lea rax, [jlso_885bf69dc0168f362443]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L4
    push qword [rbp-16]
    lea rax, [jlso_d646a899ef00959c2299]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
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
    lea rax, [jlso_cb1678bee88b0df3db44]
    shr rax, 3
    push rax
    call f_IOException__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I>I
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
    push qword [rbp-8]
    call f_GDDialogueTree__sget_RESOURCES ; jsig >I
    push rax
    push qword [rbp-16]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    lea rax, [jlso_7d20f4ef9e500fa9c9a9]
    shr rax, 3
    push rax
    push qword [rbp-16]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_IOException__new_1 ; jsig I>I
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
.L8:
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
    call f_GDDialogueTree__sget_RESOURCES ; jsig >I
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_read_1__hS__xString ; jsig II>I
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
; jstr 18708a0f9686745f8b07 5 116 105 116 108 101
; jstr 586959784027fa2932f8 4 98 111 100 121
f_GDDialogueTree__m_read_1__pS: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_JSONArray__new_1 ; jsig I>I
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
    push qword [rbp+24]
    call f_GDDialogueTree__uget_branches ; jsig I>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDDialogueTree__uset_kind ; jsig II>I
    add rsp, 16
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    xor eax, eax
    mov [rbp-40], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    mov rax, 1
    mov [rbp-56], rax
.L3:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-56], 0
    jnz .L5
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
.L5:
    mov qword [rbp-56], 0
    push qword [rbp-8]
    mov rax, [rbp-40]
    push rax
    push qword [rbp-24]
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
    jnz .L6
    jmp .L4
.L6:
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jm_getJSONObject_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp+24]
    call f_GDDialogueTree__uget_branches ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    lea rax, [jlso_18708a0f9686745f8b07]
    shr rax, 3
    push rax
    call f_jm_getString_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    lea rax, [jlso_586959784027fa2932f8]
    shr rax, 3
    push rax
    call f_jm_getString_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_put_2__hSU ; jsig III>I
    add rsp, 24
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
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L3
.L4:
    push qword [rbp-32]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L9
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
; jstr 3dd2950afa9cdf009941 5 32 97 110 100 32
; jstr f259a272b40b6126e2ff 2 61 61
; jstr d39da613f96695e4bd08 1 36
; jstr d41d8cd98f00b204e980 0
; jstr 9ca960a7ebf9165bd54f 4 116 114 117 101
f_GDDialogueTree__m_condition_1__pS: ; jsig II>I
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
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-16]
    lea rax, [jlso_3dd2950afa9cdf009941]
    shr rax, 3
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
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
    cmp qword [rbp-32], 0
    jl .L2
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-16]
    push 0
    push qword [rbp-32]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_condition_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDDialogueTree ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp+24]
    push qword [rbp-16]
    mov rax, [rbp-32]
    add rax, 5
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_condition_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDDialogueTree ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
    mov eax, 1
    jmp .L4
.L3:
    xor eax, eax
.L4:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-16]
    lea rax, [jlso_f259a272b40b6126e2ff]
    shr rax, 3
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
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
    cmp qword [rbp-40], 0
    jge .L6
    mov rax, [rbp-16]
    jmp .L7
.L6:
    push qword [rbp-16]
    push 0
    push qword [rbp-40]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
.L7:
    push rax
    lea rax, [jlso_d39da613f96695e4bd08]
    shr rax, 3
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jm_replace_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    cmp qword [rbp-40], 0
    jl .L11
    lea rax, [jlso_9ca960a7ebf9165bd54f]
    shr rax, 3
    push rax
    push qword [rbp-16]
    mov rax, [rbp-40]
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equalsIgnoreCase_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
.L11:
    mov eax, 1
    jmp .L10
.L9:
    xor eax, eax
.L10:
    mov [rbp-56], rax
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
    push qword [rbp+24]
    call f_GDDialogueTree__uget_flags ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    push 0
    call f_Boolean__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getOrDefault_2__hSO ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-56]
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
f_GDDialogueTree__m_active_0: ; jsig I>I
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
    call f_GDDialogueTree__uget_enabled ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L3
    push qword [rbp+16]
    call f_GDDialogueTree__uget_enabled ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDDialogueTree__uget_enabled ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L1
.L3:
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
; jstr d41d8cd98f00b204e980 0
f_GDDialogueTree__m_start_2__pSL: ; jsig III>I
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
    push qword [rbp+32]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDDialogueTree__uset_kind ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDDialogueTree__uget_branches ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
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
    push qword [rbp+32]
    call f_GDDialogueTree__uget_visited ; jsig I>I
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
    push qword [rbp+32]
    call f_GDDialogueTree__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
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
    push qword [rbp+32]
    call f_GDDialogueTree__uget_enabled ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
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
    push qword [rbp+32]
    call f_GDDialogueTree__uget_choices ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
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
    push qword [rbp+32]
    call f_GDDialogueTree__uget_destinations ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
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
    push qword [rbp+32]
    push 0
    call f_GDDialogueTree__uset_cursor ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push 0
    call f_GDDialogueTree__uset_waitUntil ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDDialogueTree__uset_line ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push 0
    call f_GDDialogueTree__uset_visible ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    call f_GDDialogueTree__uget_branches ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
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
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
    xor eax, eax
    mov [rbp-48], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
.L10:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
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
    jmp .L11
.L12:
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    push qword [rbp-32]
    push 10
    push qword [rbp-48]
    call f_String__m_indexOfChar_2 ; jsig III>I
    add rsp, 24
    mov [rbp-72], rax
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
    push qword [rbp-32]
    push qword [rbp-48]
    cmp qword [rbp-72], 0
    jge .L14
    push qword [rbp-32]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    jmp .L15
.L14:
    mov rax, [rbp-72]
.L15:
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp-8]
    push qword [rbp-80]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L17
    push qword [rbp+32]
    call f_GDDialogueTree__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_add_1__hS ; jsig II>I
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
    jmp .L19
.L17:
    cmp qword [g_jexc], 0
    je .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
.L19:
    lea rax, [rbp-48]
    push rax
    cmp qword [rbp-72], 0
    jge .L21
    push qword [rbp-32]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    jmp .L22
.L21:
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
.L22:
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
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L10
.L11:
    push qword [rbp-40]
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
    push qword [rbp+32]
    push qword [rbp-24]
    call f_jm_next_1__hL__xlong ; jsig II>I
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
; jstr 84d2e78502108a79a803 2 105 102
; jstr d47e71d8c347399a4da3 4 101 108 115 101
; jstr 61ec1ac6b7622e822945 5 101 110 100 105 102
; jstr f26fca850d38662b4c82 4 32 116 111 32
; jstr 88086a3f729e44aa4a85 3 115 101 116
; jstr d39da613f96695e4bd08 1 36
; jstr 489d9a42ff4d9e11bacf 4 119 97 105 116
f_GDDialogueTree__m_command_2__pSL: ; jsig III>I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-16]
    push 32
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
    cmp qword [rbp-32], 0
    jge .L2
    mov rax, [rbp-16]
    jmp .L3
.L2:
    push qword [rbp-16]
    push 0
    push qword [rbp-32]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
.L3:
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
    cmp qword [rbp-32], 0
    jge .L5
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    jmp .L6
.L5:
    push qword [rbp-16]
    mov rax, [rbp-32]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
.L6:
    mov [rbp-48], rax
    push qword [rbp-48]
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
    lea rax, [jlso_84d2e78502108a79a803]
    shr rax, 3
    push rax
    push qword [rbp-40]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp+32]
    call f_GDDialogueTree__uget_enabled ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_jm_active_0__of_org_dallbinary_dgame_dcanvas_dGDDialogueTree ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp+32]
    push qword [rbp-48]
    call f_jm_condition_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDDialogueTree ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    mov eax, 1
    jmp .L10
.L9:
    xor eax, eax
.L10:
    push rax
    call f_Boolean__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hO ; jsig II>I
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
.L8:
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L14
.L13:
    push qword [rbp-8]
    lea rax, [jlso_d47e71d8c347399a4da3]
    shr rax, 3
    push rax
    push qword [rbp-40]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp+32]
    call f_GDDialogueTree__uget_enabled ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L16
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
    push qword [rbp+32]
    call f_GDDialogueTree__uget_enabled ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDDialogueTree__uget_enabled ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_removeAt_1 ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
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
    push qword [rbp+32]
    call f_GDDialogueTree__uget_enabled ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_jm_active_0__of_org_dallbinary_dgame_dcanvas_dGDDialogueTree ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L19
    cmp qword [rbp-56], 0
    jnz .L19
    mov eax, 1
    jmp .L20
.L19:
    xor eax, eax
.L20:
    push rax
    call f_Boolean__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hO ; jsig II>I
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
    jmp .L22
.L15:
    cmp qword [g_jexc], 0
    je .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L24
.L23:
    push qword [rbp-8]
    lea rax, [jlso_61ec1ac6b7622e822945]
    shr rax, 3
    push rax
    push qword [rbp-40]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L26
    push qword [rbp+32]
    call f_GDDialogueTree__uget_enabled ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L26
    mov eax, 1
    jmp .L27
.L26:
    xor eax, eax
.L27:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L25
    push qword [rbp+32]
    call f_GDDialogueTree__uget_enabled ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDDialogueTree__uget_enabled ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_removeAt_1 ; jsig II>I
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
    jmp .L29
.L25:
    cmp qword [g_jexc], 0
    je .L30
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L31
.L30:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_jm_active_0__of_org_dallbinary_dgame_dcanvas_dGDDialogueTree ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L32
    push qword [rbp-48]
    lea rax, [jlso_f26fca850d38662b4c82]
    shr rax, 3
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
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
    push qword [rbp-8]
    lea rax, [jlso_88086a3f729e44aa4a85]
    shr rax, 3
    push rax
    push qword [rbp-40]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L35
    cmp qword [rbp-56], 0
    jle .L35
    mov eax, 1
    jmp .L36
.L35:
    xor eax, eax
.L36:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L34
    push qword [rbp+32]
    call f_GDDialogueTree__uget_flags ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    push 0
    push qword [rbp-56]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    lea rax, [jlso_d39da613f96695e4bd08]
    shr rax, 3
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jm_replace_2__hSS ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    mov rax, [rbp-56]
    add rax, 4
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Boolean__s_valueOfString_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_put_2__hSO__xString_Boolean ; jsig III>I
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
    jmp .L38
.L34:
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
    lea rax, [jlso_489d9a42ff4d9e11bacf]
    shr rax, 3
    push rax
    push qword [rbp-40]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L41
    push qword [rbp+32]
    call f_System__s_currentTimeMillis_0 ; jsig >I
    push rax
    push qword [rbp-48]
    call f_Integer__s_parseInt_1__hS ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    push rax
    call f_GDDialogueTree__uset_waitUntil ; jsig II>I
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
    cmp qword [g_jexc], 0
    je .L44
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L45
.L44:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDDialogueTree__uget_called ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-24]
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L46
    push qword [rbp+32]
    call f_GDDialogueTree__uget_commands ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L47
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L47:
.L46:
    push qword [rbp+32]
    call f_GDDialogueTree__uget_commands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    push qword [rbp-48]
    call f_jm_put_2__hSS ; jsig III>I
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
    push qword [rbp+32]
    push qword [rbp-40]
    call f_GDDialogueTree__uset_command ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-48]
    call f_GDDialogueTree__uset_parameters ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDDialogueTree__uset_called ; jsig II>I
    add rsp, 16
.L45:
.L43:
.L40:
.L38:
    jmp .L49
.L32:
    cmp qword [g_jexc], 0
    je .L50
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L50:
.L49:
.L31:
.L29:
.L24:
.L22:
.L14:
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
; jstr d41d8cd98f00b204e980 0
; jstr 2457d16cc3e78cb12e5a 2 60 60
; jstr 82800c12b23e9c58691f 2 62 62
; jstr f9e1ef429c07f8219e6d 2 91 91
; jstr f9e065d36cffe182cdb1 2 93 93
; jstr ffb5115282332a329739 7 111 112 116 105 111 110 115
; jstr a238cf967b73e6beb560 4 116 101 120 116
f_GDDialogueTree__m_next_1__pL: ; jsig II>I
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
    push qword [rbp+24]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDDialogueTree__uset_kind ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    call f_GDDialogueTree__uget_choices ; jsig I>I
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
    push qword [rbp+24]
    call f_GDDialogueTree__uget_destinations ; jsig I>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
.L3:
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDDialogueTree__uget_cursor ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDDialogueTree__uget_lines ; jsig I>I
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
    jmp .L4
.L5:
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    push qword [rbp+24]
    call f_GDDialogueTree__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDDialogueTree__uget_cursor ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    call f_GDDialogueTree__uset_cursor ; jsig II>I
    add rsp, 16
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_get_1__hI ; jsig II>I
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
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
.L7:
    push qword [rbp-8]
    push qword [rbp-40]
    lea rax, [jlso_2457d16cc3e78cb12e5a]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp-40]
    lea rax, [jlso_82800c12b23e9c58691f]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    mov eax, 1
    jmp .L11
.L10:
    xor eax, eax
.L11:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L9
    jmp .L8
.L9:
    push qword [rbp-40]
    lea rax, [jlso_82800c12b23e9c58691f]
    shr rax, 3
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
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
    push qword [rbp+24]
    push qword [rbp-40]
    push 2
    push qword [rbp-56]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_command_2__hSL__xString_long__of_org_dallbinary_dgame_dcanvas_dGDDialogueTree ; jsig III>I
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
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp-40]
    mov rax, [rbp-56]
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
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
    jmp .L7
.L8:
    cmp qword [g_jexc], 0
    je .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_jm_active_0__of_org_dallbinary_dgame_dcanvas_dGDDialogueTree ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L19
    push qword [rbp-40]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L17
.L19:
    mov eax, 1
    jmp .L18
.L17:
    xor eax, eax
.L18:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    jmp .L3
    jmp .L20
.L16:
    cmp qword [g_jexc], 0
    je .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L21:
.L20:
    push qword [rbp-40]
    lea rax, [jlso_f9e1ef429c07f8219e6d]
    shr rax, 3
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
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
    cmp qword [rbp-56], 0
    jle .L23
    push qword [rbp+24]
    call f_GDDialogueTree__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDDialogueTree__uget_cursor ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    push qword [rbp-56]
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_add_2__hIS ; jsig III>I
    add rsp, 24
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
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp-40]
    push 0
    push qword [rbp-56]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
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
.L23:
    push qword [rbp-8]
    push qword [rbp-40]
    lea rax, [jlso_f9e1ef429c07f8219e6d]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L27
    push qword [rbp-40]
    lea rax, [jlso_f9e065d36cffe182cdb1]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L27
    mov eax, 1
    jmp .L28
.L27:
    xor eax, eax
.L28:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L26
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
.L29:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-40]
    lea rax, [jlso_f9e1ef429c07f8219e6d]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L32
    push qword [rbp-40]
    lea rax, [jlso_f9e065d36cffe182cdb1]
    shr rax, 3
    push rax
    call f_jm_contains_1__hS ; jsig II>I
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
    jnz .L31
    jmp .L30
.L31:
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    push qword [rbp-40]
    lea rax, [jlso_f9e065d36cffe182cdb1]
    shr rax, 3
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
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
    push qword [rbp-40]
    push 2
    push qword [rbp-80]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-88]
    push 124
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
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
    push qword [rbp+24]
    call f_GDDialogueTree__uget_choices ; jsig I>I
    add rsp, 8
    push rax
    cmp qword [rbp-96], 0
    jge .L37
    mov rax, [rbp-88]
    jmp .L38
.L37:
    push qword [rbp-88]
    push 0
    push qword [rbp-96]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
.L38:
    push rax
    call f_jm_add_1__hS ; jsig II>I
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
    push qword [rbp+24]
    call f_GDDialogueTree__uget_destinations ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hS ; jsig II>I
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
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp-40]
    mov rax, [rbp-80]
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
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
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L29
.L30:
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L42
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L42:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDDialogueTree__uget_cursor ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDDialogueTree__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L44
    push qword [rbp+24]
    call f_GDDialogueTree__uget_lines ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDDialogueTree__uget_cursor ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_f9e1ef429c07f8219e6d]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L44
    mov eax, 1
    jmp .L45
.L44:
    xor eax, eax
.L45:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L43
    jmp .L3
    jmp .L46
.L43:
    cmp qword [g_jexc], 0
    je .L47
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L47:
.L46:
    push qword [rbp+24]
    lea rax, [jlso_ffb5115282332a329739]
    shr rax, 3
    push rax
    call f_GDDialogueTree__uset_kind ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push 0
    call f_GDDialogueTree__uset_selected ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push qword [rbp-16]
    call f_GDDialogueTree__uset_changed ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L48
.L26:
    cmp qword [g_jexc], 0
    je .L49
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L49:
.L48:
    push qword [rbp+24]
    lea rax, [jlso_a238cf967b73e6beb560]
    shr rax, 3
    push rax
    call f_GDDialogueTree__uset_kind ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    call f_GDDialogueTree__uget_offsets ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L50
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L50:
    push qword [rbp+24]
    call f_GDDialogueTree__uget_directives ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L51
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L51:
    push qword [rbp+24]
    push 0
    call f_GDDialogueTree__uset_nextDirective ; jsig II>I
    add rsp, 16
    call f_StringBuilder__new_0 ; jsig >I
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L52
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L52:
    xor eax, eax
    mov [rbp-72], rax
.L53:
    push qword [rbp-8]
    mov rax, [rbp-72]
    push rax
    push qword [rbp-40]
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
    jnz .L55
    jmp .L54
.L55:
    push qword [rbp-40]
    lea rax, [jlso_2457d16cc3e78cb12e5a]
    shr rax, 3
    push rax
    push qword [rbp-72]
    call f_jm_indexOf_2__hSI ; jsig III>I
    add rsp, 24
    mov [rbp-80], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L56
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L56:
    cmp qword [rbp-80], 0
    jge .L57
    mov rax, -1
    jmp .L58
.L57:
    push qword [rbp-40]
    lea rax, [jlso_82800c12b23e9c58691f]
    shr rax, 3
    push rax
    mov rax, [rbp-80]
    add rax, 2
    movsxd rax, eax
    push rax
    call f_jm_indexOf_2__hSI ; jsig III>I
    add rsp, 24
.L58:
    mov [rbp-88], rax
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
    cmp qword [rbp-88], 0
    jge .L60
    push qword [rbp-64]
    push qword [rbp-40]
    push qword [rbp-72]
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_append_1__hS ; jsig II>I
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
    jmp .L54
.L60:
    push qword [rbp-64]
    push qword [rbp-40]
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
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
    push qword [rbp+24]
    call f_GDDialogueTree__uget_offsets ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Integer__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hO ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L63
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L63:
    push qword [rbp+24]
    call f_GDDialogueTree__uget_directives ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    mov rax, [rbp-80]
    add rax, 2
    movsxd rax, eax
    push rax
    push qword [rbp-88]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hS ; jsig II>I
    add rsp, 16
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
    mov rax, [rbp-88]
    add rax, 2
    movsxd rax, eax
    mov [rbp-72], rax
    jmp .L53
.L54:
    cmp qword [g_jexc], 0
    je .L65
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L65:
    push qword [rbp+24]
    push qword [rbp-64]
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueTree__uset_line ; jsig II>I
    add rsp, 16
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
    push qword [rbp+24]
    push 0
    call f_GDDialogueTree__uset_visible ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L3
.L4:
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L67
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L67:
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
f_GDDialogueTree__m_optionCount_0: ; jsig I>I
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
    call f_GDDialogueTree__uget_choices ; jsig I>I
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
; jstr d41d8cd98f00b204e980 0
f_GDDialogueTree__m_option_1__pI: ; jsig II>I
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
    cmp qword [rbp-16], 0
    jl .L1
    mov rax, [rbp-16]
    push rax
    push qword [rbp+24]
    call f_GDDialogueTree__uget_choices ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L1
    push qword [rbp+24]
    call f_GDDialogueTree__uget_choices ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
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
; jstr 4a4aed3036f682ff6915 8 76 105 110 101 84 101 120 116
; jstr c40772cafc4cf6dad5ef 15 67 108 105 112 112 101 100 76 105 110 101 84 101 120 116
; jstr 76af1b268ab226679501 16 67 111 109 109 97 110 100 80 97 114 97 109 101 116 101 114
; jstr d78bed419778121a5161 2 45 49
; jstr 9286618fe0b2c104a3fb 1 32
; jstr d41d8cd98f00b204e980 0
; jstr 825262ea127518b1ec04 19 86 101 114 116 105 99 97 108 79 112 116 105 111 110 115 76 105 115 116
f_GDDialogueTree__m_expression_2__pSS: ; jsig III>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
.L1:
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
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-40]
    lea rax, [jlso_4a4aed3036f682ff6915]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDDialogueTree__uget_line ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L5
.L4:
    push qword [rbp-40]
    lea rax, [jlso_c40772cafc4cf6dad5ef]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDDialogueTree__uget_line ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp+32]
    call f_GDDialogueTree__uget_visible ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L7
.L6:
    push qword [rbp-40]
    lea rax, [jlso_76af1b268ab226679501]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp-8]
    lea rax, [jlso_d78bed419778121a5161]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDDialogueTree__uget_command ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L10
.L9:
    cmp qword [g_jexc], 0
    je .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
.L10:
    push qword [rbp+32]
    call f_GDDialogueTree__uget_parameters ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_9286618fe0b2c104a3fb]
    shr rax, 3
    push rax
    call f_jm_split_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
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
    push qword [rbp-24]
    call f_Integer__s_parseInt_1__hS ; jsig I>I
    add rsp, 8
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
    cmp qword [rbp-64], 0
    jl .L14
    mov rax, [rbp-64]
    push rax
    push qword [rbp-48]
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L14
    push qword [rbp-48]
    push qword [rbp-64]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    jmp .L15
.L14:
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
.L15:
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L16
.L8:
    push qword [rbp-40]
    lea rax, [jlso_825262ea127518b1ec04]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L17
    call f_StringBuilder__new_0 ; jsig >I
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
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
    xor eax, eax
    mov [rbp-64], rax
    mov rax, 1
    mov [rbp-72], rax
.L19:
    cmp qword [rbp-72], 0
    jnz .L21
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    mov [rbp-64], rax
.L21:
    mov qword [rbp-72], 0
    push qword [rbp-8]
    mov rax, [rbp-64]
    push rax
    push qword [rbp+32]
    call f_GDDialogueTree__uget_choices ; jsig I>I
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
    jnz .L22
    jmp .L20
.L22:
    cmp qword [rbp-64], 0
    jle .L23
    push qword [rbp-48]
    push 10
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
    push qword [rbp-48]
    mov rax, [rbp-64]
    push rax
    push qword [rbp+32]
    call f_GDDialogueTree__uget_selected ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L25
    mov rax, [rbp-24]
    jmp .L26
.L25:
    lea rax, [jlso_9286618fe0b2c104a3fb]
    shr rax, 3
.L26:
    push rax
    call f_jm_append_1__hS ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+32]
    call f_GDDialogueTree__uget_choices ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_append_1__hS ; jsig II>I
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
    jmp .L19
.L20:
    cmp qword [g_jexc], 0
    je .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L28:
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L29
.L17:
    push qword [rbp-8]
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
.L29:
.L16:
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
f_GDDialogueTree__m_select_2__pIL: ; jsig III>I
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
    push qword [rbp+32]
    call f_GDDialogueTree__uget_choices ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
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
    cmp qword [rbp-32], 0
    jne .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jirem ; jsig II>I
    add rsp, 16
    add rax, [rbp-32]
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    call f_jirem ; jsig II>I
    add rsp, 16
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDDialogueTree__uget_selected ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-40]
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp+32]
    push qword [rbp-40]
    call f_GDDialogueTree__uset_selected ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDDialogueTree__uset_changed ; jsig II>I
    add rsp, 16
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
f_GDDialogueTree__m_runDirectives_1__pL: ; jsig II>I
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
.L1:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDDialogueTree__uget_nextDirective ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDDialogueTree__uget_offsets ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L4
    push qword [rbp+24]
    call f_GDDialogueTree__uget_offsets ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDDialogueTree__uget_nextDirective ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDDialogueTree__uget_visible ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jg .L4
    mov eax, 1
    jmp .L5
.L4:
    xor eax, eax
.L5:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L3
    jmp .L2
.L3:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDDialogueTree__uget_directives ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDDialogueTree__uget_nextDirective ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    call f_GDDialogueTree__uset_nextDirective ; jsig II>I
    add rsp, 16
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jm_command_2__hSL__xString_long__of_org_dallbinary_dgame_dcanvas_dGDDialogueTree ; jsig III>I
    add rsp, 24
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
    jmp .L1
.L2:
    cmp qword [g_jexc], 0
    je .L7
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
; jstr 903ef8ffdc191b0e7a95 9 118 97 114 105 97 98 108 101 115
; jstr 1214fc5ef9a5dc59361b 7 118 105 115 105 116 101 100
f_GDDialogueTree__m_saveState_0: ; jsig I>I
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
    call f_JSONObject__new_0 ; jsig >I
    mov [rbp-16], rax
    push qword [rbp-16]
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
    call f_JSONObject__new_0 ; jsig >I
    mov [rbp-24], rax
    push qword [rbp-24]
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
    call f_JSONObject__new_0 ; jsig >I
    mov [rbp-32], rax
    push qword [rbp-32]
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
    mov [rbp-40], rax
    push qword [rbp+16]
    call f_GDDialogueTree__uget_flags ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_keySet_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp-24]
    push qword [rbp-72]
    push qword [rbp+16]
    call f_GDDialogueTree__uget_flags ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_put_2__hSO ; jsig III>I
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
    jmp .L6
.L7:
    push qword [rbp-40]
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
    call f_jr_lmark ; jsig >I
    mov [rbp-40], rax
    push qword [rbp+16]
    call f_GDDialogueTree__uget_visited ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
.L14:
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
    jnz .L16
    jmp .L15
.L16:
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
    jz .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
    push qword [rbp-32]
    push qword [rbp-72]
    push 1
    call f_jm_put_2__hSZ ; jsig III>I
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
    jmp .L14
.L15:
    push qword [rbp-40]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
    push qword [rbp-16]
    lea rax, [jlso_903ef8ffdc191b0e7a95]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_put_2__hSO__xString_JSONObject ; jsig III>I
    add rsp, 24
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
    push qword [rbp-16]
    lea rax, [jlso_1214fc5ef9a5dc59361b]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_put_2__hSO__xString_JSONObject ; jsig III>I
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
; jstr 903ef8ffdc191b0e7a95 9 118 97 114 105 97 98 108 101 115
; jstr 1214fc5ef9a5dc59361b 7 118 105 115 105 116 101 100
f_GDDialogueTree__m_loadState_1__pS: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp-16]
    call f_JSONObject__new_1 ; jsig I>I
    add rsp, 8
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
    push qword [rbp-32]
    lea rax, [jlso_903ef8ffdc191b0e7a95]
    shr rax, 3
    push rax
    call f_jm_getJSONObject_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp-32]
    lea rax, [jlso_1214fc5ef9a5dc59361b]
    shr rax, 3
    push rax
    call f_jm_getJSONObject_1__hS ; jsig II>I
    add rsp, 16
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp+24]
    call f_GDDialogueTree__uget_flags ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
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
    push qword [rbp+24]
    call f_GDDialogueTree__uget_visited ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-40]
    call f_jm_keysAsArray_0 ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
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
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
.L11:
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
    jnz .L13
    jmp .L12
.L13:
    push qword [rbp-72]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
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
    push qword [rbp+24]
    call f_GDDialogueTree__uget_flags ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    push qword [rbp-88]
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Boolean__s_valueOfString_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_put_2__hSO__xString_Boolean ; jsig III>I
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
    jmp .L11
.L12:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-48]
    call f_jm_keysAsArray_0 ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
.L19:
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
    jnz .L21
    jmp .L20
.L21:
    push qword [rbp-72]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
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
    push qword [rbp-48]
    push qword [rbp-88]
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Boolean__s_parseBoolean_1__hS ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L23
    push qword [rbp+24]
    call f_GDDialogueTree__uget_visited ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_add_1__hS ; jsig II>I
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
    jmp .L25
.L23:
    cmp qword [g_jexc], 0
    je .L26
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L26:
.L25:
    jmp .L19
.L20:
    push qword [rbp-56]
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 60336f87b8fff558d957 10 75 101 121 80 114 101 115 115 101 100
; jstr 2619955bb6b8f9770945 11 75 101 121 82 101 108 101 97 115 101 100
; jstr a827465b1dbe478890d8 24 76 111 97 100 68 105 97 108 111 103 117 101 70 114 111 109 74 115 111 110 70 105 108 101
; jstr f7d986bfc7a902cbeb41 23 83 116 97 114 116 68 105 97 108 111 103 117 101 70 114 111 109 66 114 97 110 99 104
; jstr 29d093e8eeba87333ddc 17 73 115 68 105 97 108 111 103 117 101 82 117 110 110 105 110 103
; jstr ba21a89c91d300647504 18 73 115 68 105 97 108 111 103 117 101 76 105 110 101 84 121 112 101
; jstr df418facbd68e98e4c4e 15 73 115 67 111 109 109 97 110 100 67 97 108 108 101 100
; jstr 4ce829753e7d02b2edea 12 71 111 84 111 78 101 120 116 76 105 110 101
; jstr b9567c7ae01d3dd6ea2c 32 72 97 115 67 108 105 112 112 101 100 84 101 120 116 83 99 114 111 108 108 105 110 103 67 111 109 112 108 101 116 101 100
; jstr 13166cd53ee8e665e166 28 67 111 109 112 108 101 116 101 67 108 105 112 112 101 100 84 101 120 116 83 99 114 111 108 108 105 110 103
; jstr 08083eef954d8a5fc338 17 83 99 114 111 108 108 67 108 105 112 112 101 100 84 101 120 116
; jstr b53db985218b707453e1 20 83 101 108 101 99 116 80 114 101 118 105 111 117 115 79 112 116 105 111 110
; jstr d231884906749c9f6545 16 83 101 108 101 99 116 78 101 120 116 79 112 116 105 111 110
; jstr 61598a83af4e43b371d7 12 83 101 108 101 99 116 79 112 116 105 111 110
; jstr 2fbdff4ca006f01bdb17 19 67 111 110 102 105 114 109 83 101 108 101 99 116 79 112 116 105 111 110
; jstr 162e77d3d6a0a72cf66a 24 72 97 115 83 101 108 101 99 116 101 100 79 112 116 105 111 110 67 104 97 110 103 101 100
; jstr 5a7031ad4310fba220b2 16 87 97 115 66 114 97 110 99 104 86 105 115 105 116 101 100
; jstr 9c3d6fdc58c94ebbfbcd 18 83 101 116 66 111 111 108 101 97 110 86 97 114 105 97 98 108 101
; jstr a760d6e6adc5e9532704 35 67 111 109 112 97 114 101 68 105 97 108 111 103 117 101 83 116 97 116 101 66 111 111 108 101 97 110 86 97 114 105 97 98 108 101
; jstr 67c4269af8dcce6a640d 9 83 97 118 101 83 116 97 116 101
; jstr 7276a484995471f2c00f 9 76 111 97 100 83 116 97 116 101
; jstr b50959635b9c3b3c8336 10 67 108 101 97 114 83 116 97 116 101
f_GDDialogueTree__m_execute_3__pOSL__xGDInstruction_String_long: ; jsig IIII>I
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
    lea rax, [jlso_60336f87b8fff558d957]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_state__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 1
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_held_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L5
.L4:
    push qword [rbp-48]
    lea rax, [jlso_2619955bb6b8f9770945]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jgetf_state__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 1
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_justReleased_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L7
.L6:
    push qword [rbp-48]
    lea rax, [jlso_a827465b1dbe478890d8]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp+40]
    push qword [rbp-16]
    push 1
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_load_1__hS__xString ; jsig II>I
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
    jmp .L2
    jmp .L10
.L8:
    push qword [rbp-48]
    lea rax, [jlso_f7d986bfc7a902cbeb41]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    push qword [rbp+40]
    push qword [rbp-16]
    push qword [rbp-16]
    push 0
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    call f_jm_start_2__hSL__xString_long ; jsig III>I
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
    jmp .L2
    jmp .L13
.L11:
    push qword [rbp-48]
    lea rax, [jlso_29d093e8eeba87333ddc]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDDialogueTree__uget_kind ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L15
.L14:
    push qword [rbp-48]
    lea rax, [jlso_ba21a89c91d300647504]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDDialogueTree__uget_kind ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-16]
    push 0
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L17
.L16:
    push qword [rbp-48]
    lea rax, [jlso_df418facbd68e98e4c4e]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L18
    push qword [rbp-16]
    push qword [rbp-16]
    push 0
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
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
    push qword [rbp+40]
    call f_GDDialogueTree__uget_called ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-32]
    jne .L23
    push qword [rbp+40]
    call f_GDDialogueTree__uget_commands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_containsKey_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L21
.L23:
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L24
.L20:
    cmp qword [g_jexc], 0
    je .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
.L24:
    push qword [rbp+40]
    push qword [rbp-56]
    call f_GDDialogueTree__uset_command ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDDialogueTree__uget_commands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_GDDialogueTree__uset_parameters ; jsig II>I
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
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L27
.L18:
    push qword [rbp-48]
    lea rax, [jlso_4ce829753e7d02b2edea]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L28
    push qword [rbp+40]
    push qword [rbp-32]
    call f_jm_next_1__hL__xlong ; jsig II>I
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
    jmp .L2
    jmp .L30
.L28:
    push qword [rbp-48]
    lea rax, [jlso_b9567c7ae01d3dd6ea2c]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L31
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDDialogueTree__uget_visible ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDDialogueTree__uget_line ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setge al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L32
.L31:
    push qword [rbp-48]
    lea rax, [jlso_13166cd53ee8e665e166]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L33
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDDialogueTree__uget_line ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDialogueTree__uset_visible ; jsig II>I
    add rsp, 16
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
    push qword [rbp+40]
    push qword [rbp-32]
    call f_jm_runDirectives_1__hL__xlong__of_org_dallbinary_dgame_dcanvas_dGDDialogueTree ; jsig II>I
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
    jmp .L2
    jmp .L36
.L33:
    push qword [rbp-48]
    lea rax, [jlso_08083eef954d8a5fc338]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L37
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDDialogueTree__uget_visible ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDDialogueTree__uget_line ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L39
    call f_System__s_currentTimeMillis_0 ; jsig >I
    push rax
    push qword [rbp+40]
    call f_GDDialogueTree__uget_waitUntil ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L39
    mov eax, 1
    jmp .L40
.L39:
    xor eax, eax
.L40:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L38
    push qword [rbp+40]
    call f_GDDialogueTree__uget_line ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDDialogueTree__uget_visible ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    call f_GDDialogueTree__uset_visible ; jsig II>I
    add rsp, 16
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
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
    push qword [rbp-8]
    cmp qword [rbp-56], 55296
    jl .L43
    cmp qword [rbp-56], 56319
    jg .L43
    push qword [rbp+40]
    call f_GDDialogueTree__uget_visible ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDDialogueTree__uget_line ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L43
    mov eax, 1
    jmp .L44
.L43:
    xor eax, eax
.L44:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L42
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDDialogueTree__uget_visible ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    call f_GDDialogueTree__uset_visible ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    jmp .L45
.L42:
    cmp qword [g_jexc], 0
    je .L46
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L46:
.L45:
    push qword [rbp+40]
    push qword [rbp-32]
    call f_jm_runDirectives_1__hL__xlong__of_org_dallbinary_dgame_dcanvas_dGDDialogueTree ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L47
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L47:
    jmp .L48
.L38:
    cmp qword [g_jexc], 0
    je .L49
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L49:
.L48:
    jmp .L2
    jmp .L50
.L37:
    push qword [rbp-48]
    lea rax, [jlso_b53db985218b707453e1]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L51
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDDialogueTree__uget_selected ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    call f_jm_select_2__hIL__xint_long__of_org_dallbinary_dgame_dcanvas_dGDDialogueTree ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L52
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L52:
    jmp .L2
    jmp .L53
.L51:
    push qword [rbp-48]
    lea rax, [jlso_d231884906749c9f6545]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L54
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDDialogueTree__uget_selected ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    push qword [rbp-32]
    call f_jm_select_2__hIL__xint_long__of_org_dallbinary_dgame_dcanvas_dGDDialogueTree ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L55
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L55:
    jmp .L2
    jmp .L56
.L54:
    push qword [rbp-48]
    lea rax, [jlso_61598a83af4e43b371d7]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L57
    push qword [rbp+40]
    push qword [rbp-16]
    push 0
    call f_jm_n_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_select_2__hIL__xint_long__of_org_dallbinary_dgame_dcanvas_dGDDialogueTree ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L58
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L58:
    jmp .L2
    jmp .L59
.L57:
    push qword [rbp-48]
    lea rax, [jlso_2fbdff4ca006f01bdb17]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L60
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDDialogueTree__uget_destinations ; jsig I>I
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
    jz .L61
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GDDialogueTree__uget_destinations ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDDialogueTree__uget_selected ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_get_1__hI ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-32]
    call f_jm_start_2__hSL__xString_long ; jsig III>I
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
    jmp .L63
.L61:
    cmp qword [g_jexc], 0
    je .L64
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L64:
.L63:
    jmp .L2
    jmp .L65
.L60:
    push qword [rbp-48]
    lea rax, [jlso_162e77d3d6a0a72cf66a]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L66
    push qword [rbp-8]
    mov rax, [rbp-32]
    push rax
    push qword [rbp+40]
    call f_GDDialogueTree__uget_changed ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L67
.L66:
    push qword [rbp-48]
    lea rax, [jlso_5a7031ad4310fba220b2]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L68
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDDialogueTree__uget_visited ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-16]
    push 0
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_contains_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L69
.L68:
    push qword [rbp-48]
    lea rax, [jlso_9c3d6fdc58c94ebbfbcd]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L70
    push qword [rbp+40]
    call f_GDDialogueTree__uget_flags ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-16]
    push 0
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push 1
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_Boolean__s_valueOfString_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_put_2__hSO__xString_Boolean ; jsig III>I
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
    jmp .L2
    jmp .L72
.L70:
    push qword [rbp-48]
    lea rax, [jlso_a760d6e6adc5e9532704]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L73
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDDialogueTree__uget_flags ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-16]
    push 0
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_text_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push 0
    call f_Boolean__s_valueOf_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getOrDefault_2__hSO ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 1
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_Boolean__s_parseBoolean_1__hS ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L74
.L73:
    push qword [rbp-48]
    lea rax, [jlso_67c4269af8dcce6a640d]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L75
    push qword [rbp-16]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-16]
    push 0
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_owner_1__hS__xString ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push 0
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+40]
    call f_jm_saveState_0__of_org_dallbinary_dgame_dcanvas_dGDDialogueTree ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_set_3__hOSS ; jsig IIII>I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L76
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L76:
    jmp .L2
    jmp .L77
.L75:
    push qword [rbp-48]
    lea rax, [jlso_7276a484995471f2c00f]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L78
    push qword [rbp-16]
    push 0
    call f_jm_p_1__hI__xint ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L79
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L79:
    push qword [rbp-16]
    push qword [rbp-56]
    call f_jm_owner_1__hS__xString ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-80], rax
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
    push qword [rbp-16]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    push qword [rbp-56]
    call f_jm_has_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L81
    push qword [rbp+40]
    push qword [rbp-16]
    call f_jgetf_variables__of_org_dallbinary_dgame_dcanvas_dGDInstructionOperands ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    push qword [rbp-56]
    call f_jm_get_2__hOS__xAny_String ; jsig III>I
    add rsp, 24
    push rax
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_loadState_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDDialogueTree ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L82
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L82:
    jmp .L83
.L81:
    cmp qword [g_jexc], 0
    je .L84
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L84:
.L83:
    jmp .L2
    jmp .L85
.L78:
    push qword [rbp-48]
    lea rax, [jlso_b50959635b9c3b3c8336]
    shr rax, 3
    push rax
    call f_jr_seq ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L86
    push qword [rbp+40]
    call f_GDDialogueTree__uget_flags ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L87
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L87:
    push qword [rbp+40]
    call f_GDDialogueTree__uget_visited ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L88
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L88:
    jmp .L2
    jmp .L89
.L86:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L89:
.L85:
.L77:
.L74:
.L72:
.L69:
.L67:
.L65:
.L59:
.L56:
.L53:
.L50:
.L36:
.L32:
.L30:
.L27:
.L17:
.L15:
.L13:
.L10:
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
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

