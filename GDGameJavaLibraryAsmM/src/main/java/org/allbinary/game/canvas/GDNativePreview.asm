; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDNativePreview extends GDPreview implements Runnable
; jfield GDNativePreview logUtil lockObject home address project edited shownEdited isShown lastShow isRunning process lastProject
; jreflect GDNativePreview logUtil:18:LogUtil lockObject:18:Any home:18:File address:18:String project:2:String edited:2:String shownEdited:2:String isShown:2:boolean lastShow:2:long isRunning:2:boolean process:2:Process lastProject:2:String
; jprim GDNativePreview isShown lastShow isRunning
; jfref GDNativePreview logUtil:LogUtil lockObject:Any home:File address:String project:String edited:String shownEdited:String process:Process lastProject:String
section .data
g_GDNativePreview__sinit: dq 0
g_GDNativePreview__sv_LOAD: dq 0
section .text
f_GDNativePreview__sget_LOAD: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    push qword [g_GDNativePreview__sv_LOAD]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDNativePreview__sset_LOAD: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDNativePreview__sv_LOAD]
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
g_GDNativePreview__sv_EDITED: dq 0
section .text
f_GDNativePreview__sget_EDITED: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    push qword [g_GDNativePreview__sv_EDITED]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDNativePreview__sset_EDITED: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDNativePreview__sv_EDITED]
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
g_GDNativePreview__sv_STOP: dq 0
section .text
f_GDNativePreview__sget_STOP: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    push qword [g_GDNativePreview__sv_STOP]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDNativePreview__sset_STOP: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDNativePreview__sv_STOP]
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
g_GDNativePreview__sv_PROTOCOL: dq 0
section .text
f_GDNativePreview__sget_PROTOCOL: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    push qword [g_GDNativePreview__sv_PROTOCOL]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDNativePreview__sset_PROTOCOL: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDNativePreview__sv_PROTOCOL]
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
g_GDNativePreview__sv_ENCODING: dq 0
section .text
f_GDNativePreview__sget_ENCODING: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    push qword [g_GDNativePreview__sv_ENCODING]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDNativePreview__sset_ENCODING: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDNativePreview__sv_ENCODING]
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
g_GDNativePreview__sv_STATUS: dq 0
section .text
f_GDNativePreview__sget_STATUS: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    push qword [g_GDNativePreview__sv_STATUS]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDNativePreview__sset_STATUS: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDNativePreview__sv_STATUS]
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
g_GDNativePreview__sv_SHOW: dq 0
section .text
f_GDNativePreview__sget_SHOW: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    push qword [g_GDNativePreview__sv_SHOW]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDNativePreview__sset_SHOW: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDNativePreview__sv_SHOW]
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
g_GDNativePreview__sv_OPEN: dq 0
section .text
f_GDNativePreview__sget_OPEN: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    push qword [g_GDNativePreview__sv_OPEN]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDNativePreview__sset_OPEN: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDNativePreview__sv_OPEN]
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
g_GDNativePreview__sv_HELD_MILLIS: dq 0
section .text
f_GDNativePreview__sget_HELD_MILLIS: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    mov rax, [g_GDNativePreview__sv_HELD_MILLIS]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDNativePreview__sset_HELD_MILLIS: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDNativePreview__sv_HELD_MILLIS], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDNativePreview__sv_TRIES: dq 0
section .text
f_GDNativePreview__sget_TRIES: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    mov rax, [g_GDNativePreview__sv_TRIES]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDNativePreview__sset_TRIES: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDNativePreview__sv_TRIES], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDNativePreview__sv_TRY_MILLIS: dq 0
section .text
f_GDNativePreview__sget_TRY_MILLIS: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    mov rax, [g_GDNativePreview__sv_TRY_MILLIS]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDNativePreview__sset_TRY_MILLIS: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDNativePreview__sv_TRY_MILLIS], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDNativePreview__sv_CONNECT_MILLIS: dq 0
section .text
f_GDNativePreview__sget_CONNECT_MILLIS: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    mov rax, [g_GDNativePreview__sv_CONNECT_MILLIS]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDNativePreview__sset_CONNECT_MILLIS: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDNativePreview__sv_CONNECT_MILLIS], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
section .data
g_GDNativePreview__sv_READ_MILLIS: dq 0
section .text
f_GDNativePreview__sget_READ_MILLIS: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    mov rax, [g_GDNativePreview__sv_READ_MILLIS]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDNativePreview__sset_READ_MILLIS: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDNativePreview__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    mov rax, [rbp+16]
    mov [g_GDNativePreview__sv_READ_MILLIS], rax
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr b8db06c36d003866cbde 13 108 111 97 100 63 112 114 111 106 101 99 116 61
; jstr 22c947ecb783523d6d56 6 38 103 97 109 101 61
; jstr b907083bd5ad1fd2061c 4 115 116 111 112
; jstr 273ef168a7df5e0409b2 12 34 112 114 111 116 111 99 111 108 34 58 51
; jstr cc216f19d82301d50718 5 85 84 70 45 56
; jstr 8e3c50b5ed0f489241dc 6 115 116 97 116 117 115
; jstr 86750bba1587e1b3ff98 4 115 104 111 119
; jstr 1c1d7a6e7ed6109b72a6 4 111 112 101 110
f_GDNativePreview__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDNativePreview__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDNativePreview__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    call f_GDPreview__clinit ; jsig >I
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
    lea rax, [g_GDNativePreview__sv_LOAD]
    push rax
    lea rax, [jlso_b8db06c36d003866cbde]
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
    lea rax, [g_GDNativePreview__sv_EDITED]
    push rax
    lea rax, [jlso_22c947ecb783523d6d56]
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
    lea rax, [g_GDNativePreview__sv_STOP]
    push rax
    lea rax, [jlso_b907083bd5ad1fd2061c]
    shr rax, 3
    push rax
    call f_jr_sset ; jsig II>I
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
    lea rax, [g_GDNativePreview__sv_PROTOCOL]
    push rax
    lea rax, [jlso_273ef168a7df5e0409b2]
    shr rax, 3
    push rax
    call f_jr_sset ; jsig II>I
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
    lea rax, [g_GDNativePreview__sv_ENCODING]
    push rax
    lea rax, [jlso_cc216f19d82301d50718]
    shr rax, 3
    push rax
    call f_jr_sset ; jsig II>I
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
    lea rax, [g_GDNativePreview__sv_STATUS]
    push rax
    lea rax, [jlso_8e3c50b5ed0f489241dc]
    shr rax, 3
    push rax
    call f_jr_sset ; jsig II>I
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
    lea rax, [g_GDNativePreview__sv_SHOW]
    push rax
    lea rax, [jlso_86750bba1587e1b3ff98]
    shr rax, 3
    push rax
    call f_jr_sset ; jsig II>I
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
    lea rax, [g_GDNativePreview__sv_OPEN]
    push rax
    lea rax, [jlso_1c1d7a6e7ed6109b72a6]
    shr rax, 3
    push rax
    call f_jr_sset ; jsig II>I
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
    mov qword [g_GDNativePreview__sv_HELD_MILLIS], 500
    mov qword [g_GDNativePreview__sv_TRIES], 100
    mov qword [g_GDNativePreview__sv_TRY_MILLIS], 200
    mov qword [g_GDNativePreview__sv_CONNECT_MILLIS], 1000
    mov qword [g_GDNativePreview__sv_READ_MILLIS], 5000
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
f_GDNativePreview__initFields: ; jsig I>I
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
    call f_GDNativePreview__uset_logUtil ; jsig II>I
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
    call f_Object__new_0 ; jsig >I
    push rax
    call f_GDNativePreview__uset_lockObject ; jsig II>I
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
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_GDNativePreview__uset_lastProject ; jsig II>I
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
; jstr f9327e035d8ff9d12b84 20 97 108 108 98 105 110 97 114 121 46 103 100 46 112 114 101 118 105 101 119
; jstr d41d8cd98f00b204e980 0
; jstr 5487a4de49fa5aefa54b 25 97 108 108 98 105 110 97 114 121 46 103 100 46 112 114 101 118 105 101 119 46 112 111 114 116
f_GDNativePreview__s_installConfigured_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDNativePreview__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    lea rax, [jlso_f9327e035d8ff9d12b84]
    shr rax, 3
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_System__s_getProperty_2__hSS ; jsig II>I
    add rsp, 16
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
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    je .L5
    push qword [rbp-16]
    call f_File__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDNativePreview__s_library_1__hO__xFile ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isFile_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L3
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
    push qword [rbp-16]
    call f_File__new_1 ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_5487a4de49fa5aefa54b]
    shr rax, 3
    push rax
    push 8097
    call f_Integer__s_getInteger_2__hSI ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_intValue_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDNativePreview__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_GDPreview__s_install_1__hO__xGDNativePreview ; jsig I>I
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
    call f_GDPreview__s_getInstance_0 ; jsig >I
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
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
; jstr e65bf5440cf4ac9af768 17 104 116 116 112 58 47 47 49 50 55 46 48 46 48 46 49 58
; jstr 885bf69dc0168f362443 1 47
f_GDNativePreview__init_2: ; jsig III>I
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
    call f_GDPreview__init_0 ; jsig I>I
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
    call f_GDNativePreview__initFields ; jsig I>I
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
    call f_jm_getAbsoluteFile_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDNativePreview__uset_home ; jsig II>I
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
    lea rax, [jlso_e65bf5440cf4ac9af768]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_885bf69dc0168f362443]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_GDNativePreview__uset_address ; jsig II>I
    add rsp, 16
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
f_GDNativePreview__new_2: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDNativePreview__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDNativePreview
    push jsize_GDNativePreview
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDNativePreview__init_2 ; jsig III>I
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
; jstr c331627192740533089c 3 108 105 98
; jstr 2053c45fb1bee5716be7 11 112 114 101 118 105 101 119 46 106 97 114
f_GDNativePreview__s_library_1__pO: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDNativePreview__clinit ; jsig >I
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
    lea rax, [jlso_c331627192740533089c]
    shr rax, 3
    push rax
    call f_File__new_2 ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_2053c45fb1bee5716be7]
    shr rax, 3
    push rax
    call f_File__new_2 ; jsig II>I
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
f_GDNativePreview__m_load_1__pS: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
    push qword [rbp+24]
    call f_GDNativePreview__uget_lockObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_unnull ; jsig I>I
    add rsp, 8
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
    push qword [rbp-32]
    call f_jr_lock ; jsig I>I
    add rsp, 8
    push qword [rbp+24]
    push qword [rbp-16]
    call f_GDNativePreview__uset_project ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push 0
    call f_GDNativePreview__uset_edited ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    push 0
    call f_GDNativePreview__uset_shownEdited ; jsig II>I
    add rsp, 16
    push qword [rbp+24]
    call f_jm_start_0__of_org_dallbinary_dgame_dcanvas_dGDNativePreview ; jsig I>I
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
    push qword [rbp-24]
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
f_GDNativePreview__m_show_0: ; jsig I>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-16], rax
    push qword [rbp+16]
    call f_GDNativePreview__uget_lockObject ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_unnull ; jsig I>I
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
    call f_jr_lock ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp+16]
    call f_jm_isHeld_0__of_org_dallbinary_dgame_dcanvas_dGDNativePreview ; jsig I>I
    add rsp, 8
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
    push qword [rbp+16]
    push 1
    call f_GDNativePreview__uset_isShown ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    call f_jm_start_0__of_org_dallbinary_dgame_dcanvas_dGDNativePreview ; jsig I>I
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
    push qword [rbp-16]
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
f_GDNativePreview__m_show_2__pSS: ; jsig III>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    push qword [rbp+32]
    call f_GDNativePreview__uget_lockObject ; jsig I>I
    add rsp, 8
    push rax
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
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-40]
    call f_jr_lock ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp+32]
    call f_jm_isHeld_0__of_org_dallbinary_dgame_dcanvas_dGDNativePreview ; jsig I>I
    add rsp, 8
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
    cmp qword [rbp-24], 0
    jne .L5
    push qword [rbp+32]
    call f_GDNativePreview__uget_shownEdited ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    jmp .L6
.L5:
    push qword [rbp-24]
    push qword [rbp+32]
    call f_GDNativePreview__uget_shownEdited ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
.L6:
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
    jnz .L8
    push qword [rbp+32]
    push qword [rbp-16]
    call f_GDNativePreview__uset_project ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDNativePreview__uset_edited ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDNativePreview__uset_shownEdited ; jsig II>I
    add rsp, 16
.L8:
    push qword [rbp+32]
    push 1
    call f_GDNativePreview__uset_isShown ; jsig II>I
    add rsp, 16
    push qword [rbp+32]
    call f_jm_start_0__of_org_dallbinary_dgame_dcanvas_dGDNativePreview ; jsig I>I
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
f_GDNativePreview__m_isHeld_0: ; jsig I>I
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
    call f_System__s_currentTimeMillis_0 ; jsig >I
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
    mov rax, [rbp-16]
    push rax
    push qword [rbp+16]
    call f_GDNativePreview__uget_lastShow ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    push rax
    call f_GDNativePreview__sget_HELD_MILLIS ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setl al
    movzx eax, al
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
    push qword [rbp+16]
    push qword [rbp-16]
    call f_GDNativePreview__uset_lastShow ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 5eb317d0c698a40f887f 9 71 68 80 114 101 118 105 101 119
f_GDNativePreview__m_start_0: ; jsig I>I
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
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDNativePreview__uget_isRunning ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    call f_jr_lmark ; jsig >I
    mov [rbp-16], rax
    push qword [rbp+16]
    push 1
    call f_GDNativePreview__uset_isRunning ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    lea rax, [jlso_5eb317d0c698a40f887f]
    shr rax, 3
    push rax
    call f_Thread__new_2 ; jsig II>I
    add rsp, 16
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
    push qword [rbp-24]
    push 1
    call f_jm_setDaemon_1__hZ ; jsig II>I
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
    push qword [rbp-24]
    call f_jm_start_0 ; jsig I>I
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
    push qword [rbp-16]
    call f_jr_lto ; jsig I>I
    add rsp, 8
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
; jstr 55175768b9c5fdca0d9f 33 84 104 101 32 112 114 101 118 105 101 119 32 115 101 114 118 101 114 32 100 105 100 32 110 111 116 32 97 110 115 119 101 114
; jstr d972d20c69bbc75d6990 3 114 117 110
f_GDNativePreview__m_run_0: ; jsig I>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-16], rax
.L1:
    push qword [rbp-16]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L3
    jmp .L2
.L3:
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
    xor eax, eax
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    xor eax, eax
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-56], rax
    xor eax, eax
    mov [rbp-64], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    push qword [rbp+16]
    call f_GDNativePreview__uget_lockObject ; jsig I>I
    add rsp, 8
    push rax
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
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-80]
    call f_jr_lock ; jsig I>I
    add rsp, 8
    push qword [rbp-40]
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GDNativePreview__uget_project ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-56]
    lea rax, [rbp-48]
    push rax
    push qword [rbp+16]
    call f_GDNativePreview__uget_edited ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+16]
    call f_GDNativePreview__uget_isShown ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+16]
    push 0
    call f_GDNativePreview__uset_project ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_GDNativePreview__uset_edited ; jsig II>I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_GDNativePreview__uset_isShown ; jsig II>I
    add rsp, 16
    cmp qword [rbp-32], 0
    jne .L5
    cmp qword [rbp-64], 0
    jnz .L5
    push qword [rbp+16]
    push 0
    call f_GDNativePreview__uset_isRunning ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
.L6:
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
    push qword [rbp+16]
    call f_jm_connect_0__of_org_dallbinary_dgame_dcanvas_dGDNativePreview ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L7
.L8:
    cmp qword [rbp-32], 0
    jne .L9
    cmp qword [rbp-88], 0
    jz .L9
    push qword [rbp+16]
    call f_GDNativePreview__uget_lastProject ; jsig I>I
    add rsp, 8
    jmp .L10
.L9:
    mov rax, [rbp-32]
.L10:
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    cmp qword [rbp-96], 0
    je .L12
    push qword [rbp-96]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    test rax, rax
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
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
    push qword [rbp+16]
    push qword [rbp-96]
    call f_GDNativePreview__uset_lastProject ; jsig II>I
    add rsp, 16
    push qword [rbp-96]
    call f_File__new_1 ; jsig I>I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L7
.L14:
    call f_GDNativePreview__sget_LOAD ; jsig >I
    push rax
    push qword [rbp-112]
    call f_jm_getAbsoluteFile_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getParent_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDNativePreview__sget_ENCODING ; jsig >I
    push rax
    call f_URLEncoder__s_encode_2__hSS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_concat ; jsig II>I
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
    jz .L15
    jmp .L7
.L15:
    cmp qword [rbp-48], 0
    je .L16
    push qword [rbp-128]
    lea rax, [rbp-120]
    push rax
    push qword [rbp-120]
    call f_GDNativePreview__sget_EDITED ; jsig >I
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+16]
    push qword [rbp-48]
    call f_jm_write_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDNativePreview ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_getPath_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDNativePreview__sget_ENCODING ; jsig >I
    push rax
    call f_URLEncoder__s_encode_2__hSS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L7
.L17:
.L16:
    push qword [rbp+16]
    push qword [rbp-120]
    call f_jm_request_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDNativePreview ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L7
.L18:
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L19
.L11:
    cmp qword [g_jexc], 0
    je .L20
    jmp .L7
.L20:
.L19:
    push qword [rbp-8]
    cmp qword [rbp-64], 0
    jz .L22
    push qword [rbp+16]
    call f_GDNativePreview__sget_SHOW ; jsig >I
    push rax
    call f_jm_request_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDNativePreview ; jsig II>I
    add rsp, 16
    push rax
    call f_GDNativePreview__sget_OPEN ; jsig >I
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L22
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
    push qword [rbp+16]
    call f_jm_open_0__of_org_dallbinary_dgame_dcanvas_dGDNativePreview ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L24
    jmp .L7
.L24:
    jmp .L25
.L21:
    cmp qword [g_jexc], 0
    je .L26
    jmp .L7
.L26:
.L25:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L7
    jmp .L6
.L7:
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L27
    push jcid_Exception
    call f_jr_catch ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L27
    call f_jr_excTake ; jsig >I
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+16]
    call f_GDNativePreview__uget_logUtil ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_55175768b9c5fdca0d9f]
    shr rax, 3
    push rax
    push qword [rbp+16]
    lea rax, [jlso_d972d20c69bbc75d6990]
    shr rax, 3
    push rax
    push qword [rbp-80]
    call f_jm_put_4__hSOSO ; jsig IIIII>I
    add rsp, 40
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
    push qword [rbp-72]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L27:
    cmp qword [g_jexc], 0
    je .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L29:
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L1
.L2:
    push qword [rbp-16]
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
; jstr 4ba0cd0d0a17aa79cb53 4 119 111 114 107
; jstr e61baf01c24c3e7e825d 6 101 100 105 116 101 100
; jstr 80b2c13c5ec2118aa829 9 103 97 109 101 46 106 115 111 110
f_GDNativePreview__m_write_1__pS: ; jsig II>I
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
    push qword [rbp+24]
    call f_GDNativePreview__uget_home ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_4ba0cd0d0a17aa79cb53]
    shr rax, 3
    push rax
    call f_File__new_2 ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_e61baf01c24c3e7e825d]
    shr rax, 3
    push rax
    call f_File__new_2 ; jsig II>I
    add rsp, 16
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
    call f_jm_mkdirs_0 ; jsig I>I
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
    push qword [rbp-24]
    lea rax, [jlso_80b2c13c5ec2118aa829]
    shr rax, 3
    push rax
    call f_File__new_2 ; jsig II>I
    add rsp, 16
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
    push qword [rbp-32]
    call f_FileOutputStream__new_1 ; jsig I>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
.L5:
.L7:
    push qword [rbp-40]
    push qword [rbp-16]
    call f_GDNativePreview__sget_ENCODING ; jsig >I
    push rax
    call f_jm_getBytes_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_write_1__hA ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L9
    jmp .L8
.L9:
    jmp .L8
    jmp .L7
.L8:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L6
    jmp .L5
.L6:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    call f_jr_excTake ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-40]
    call f_jm_close_0 ; jsig I>I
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
    push qword [rbp-56]
    call f_jr_excSet ; jsig I>I
    add rsp, 8
    push qword [rbp-48]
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
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 87396217f52fb4d16593 25 97 108 108 98 105 110 97 114 121 46 103 100 46 112 114 101 118 105 101 119 46 106 97 118 97
; jstr 71987e857368f71eeb8e 9 106 97 118 97 46 104 111 109 101
; jstr 883599c922cb5bcb58fe 3 98 105 110
; jstr 2019a092cb3e0a068b1c 4 106 97 118 97
; jstr bec8b3d6dce4e880fa8d 9 45 88 109 120 50 53 48 48 109
; jstr 57c5a09822d08472e903 31 45 68 97 108 108 98 105 110 97 114 121 46 112 114 101 118 105 101 119 46 112 97 114 101 110 116 61 116 114 117 101
; jstr 05ff36fd99cefb184c98 17 45 68 106 97 118 97 46 105 111 46 116 109 112 100 105 114 61
; jstr 4ba0cd0d0a17aa79cb53 4 119 111 114 107
; jstr 18c8ad8879f23940274c 4 45 106 97 114
; jstr d41d8cd98f00b204e980 0
; jstr 7c2ad3da23029d888009 9 116 101 109 112 108 97 116 101 115
; jstr 39ae115bbc13a72821e0 18 71 68 84 111 111 108 74 97 118 97 76 105 98 114 97 114 121 77
; jstr 9faf1dc39bf3f289f86c 15 71 68 80 114 101 118 105 101 119 79 117 116 112 117 116
f_GDNativePreview__m_connect_0: ; jsig I>I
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
    push qword [rbp-8]
    push qword [rbp+16]
    call f_jm_isAnswering_0__of_org_dallbinary_dgame_dcanvas_dGDNativePreview ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDNativePreview__sget_STATUS ; jsig >I
    push rax
    call f_jm_request_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDNativePreview ; jsig II>I
    add rsp, 16
    push rax
    call f_GDNativePreview__sget_PROTOCOL ; jsig >I
    push rax
    call f_jm_indexOf_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    setge al
    movzx eax, al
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
    push qword [rbp+16]
    call f_GDNativePreview__sget_STOP ; jsig >I
    push rax
    call f_jm_request_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDNativePreview ; jsig II>I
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
    xor eax, eax
    mov [rbp-16], rax
    mov rax, 1
    mov [rbp-24], rax
.L6:
    cmp qword [rbp-24], 0
    jnz .L8
    mov rax, [rbp-16]
    add rax, 1
    movsxd rax, eax
    mov [rbp-16], rax
.L8:
    mov qword [rbp-24], 0
    push qword [rbp-8]
    mov rax, [rbp-16]
    push rax
    call f_GDNativePreview__sget_TRIES ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L10
    push qword [rbp+16]
    call f_jm_isAnswering_0__of_org_dallbinary_dgame_dcanvas_dGDNativePreview ; jsig I>I
    add rsp, 8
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
    jmp .L7
.L9:
    call f_GDNativePreview__sget_TRY_MILLIS ; jsig >I
    push rax
    call f_Thread__s_sleep_1__hI ; jsig I>I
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
    jmp .L6
.L7:
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
    jmp .L14
.L1:
    cmp qword [g_jexc], 0
    je .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L15:
.L14:
    lea rax, [jlso_87396217f52fb4d16593]
    shr rax, 3
    push rax
    lea rax, [jlso_71987e857368f71eeb8e]
    shr rax, 3
    push rax
    call f_System__s_getProperty_1__hS ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_883599c922cb5bcb58fe]
    shr rax, 3
    push rax
    call f_File__new_2 ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_2019a092cb3e0a068b1c]
    shr rax, 3
    push rax
    call f_File__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_getPath_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_System__s_getProperty_2__hSS ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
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
    push 8
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
    push 0
    mov rax, [rbp-16]
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-24]
    push 1
    lea rax, [jlso_bec8b3d6dce4e880fa8d]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-24]
    push 2
    lea rax, [jlso_57c5a09822d08472e903]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-24]
    push 3
    lea rax, [jlso_05ff36fd99cefb184c98]
    shr rax, 3
    push rax
    push qword [rbp+16]
    call f_GDNativePreview__uget_home ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_4ba0cd0d0a17aa79cb53]
    shr rax, 3
    push rax
    call f_File__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_getPath_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-24]
    push 4
    lea rax, [jlso_18c8ad8879f23940274c]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-24]
    push 5
    push qword [rbp+16]
    call f_GDNativePreview__uget_home ; jsig I>I
    add rsp, 8
    push rax
    call f_GDNativePreview__s_library_1__hO ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getPath_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-24]
    push 6
    push qword [rbp+16]
    call f_GDNativePreview__uget_address ; jsig I>I
    add rsp, 8
    push rax
    call f_URL__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getPort_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-24]
    push 7
    push qword [rbp+16]
    call f_GDNativePreview__uget_home ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getPath_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-24]
    push rax
    call f_ProcessBuilder__new_1 ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    push qword [rbp-24]
    push qword [rbp+16]
    call f_GDNativePreview__uget_home ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_7c2ad3da23029d888009]
    shr rax, 3
    push rax
    call f_File__new_2 ; jsig II>I
    add rsp, 16
    push rax
    lea rax, [jlso_39ae115bbc13a72821e0]
    shr rax, 3
    push rax
    call f_File__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_directory_1__hO__xFile ; jsig II>I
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
    push qword [rbp-24]
    push 1
    call f_jm_redirectErrorStream_1__hZ ; jsig II>I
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
    push qword [rbp+16]
    push qword [rbp-24]
    call f_jm_start_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDNativePreview__uset_process ; jsig II>I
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
    push qword [rbp+16]
    call f_GDNativePreview__uget_process ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getInputStream_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDNativePreview_Output__new_1 ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_9faf1dc39bf3f289f86c]
    shr rax, 3
    push rax
    call f_Thread__new_2 ; jsig II>I
    add rsp, 16
    mov [rbp-32], rax
    push qword [rbp-32]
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
    push qword [rbp-32]
    push 1
    call f_jm_setDaemon_1__hZ ; jsig II>I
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
    push qword [rbp-32]
    call f_jm_start_0 ; jsig I>I
    add rsp, 8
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
    xor eax, eax
    mov [rbp-40], rax
    mov rax, 1
    mov [rbp-48], rax
.L24:
    cmp qword [rbp-48], 0
    jnz .L26
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
.L26:
    mov qword [rbp-48], 0
    push qword [rbp-8]
    mov rax, [rbp-40]
    push rax
    call f_GDNativePreview__sget_TRIES ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L27
    jmp .L25
.L27:
    call f_GDNativePreview__sget_TRY_MILLIS ; jsig >I
    push rax
    call f_Thread__s_sleep_1__hI ; jsig I>I
    add rsp, 8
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
    push qword [rbp+16]
    call f_jm_isAnswering_0__of_org_dallbinary_dgame_dcanvas_dGDNativePreview ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L29
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L30
.L29:
    cmp qword [g_jexc], 0
    je .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L31:
.L30:
    jmp .L24
.L25:
    cmp qword [g_jexc], 0
    je .L32
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L32:
    push qword [rbp+16]
    call f_GDNativePreview__uget_process ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_destroy_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp+16]
    call f_GDNativePreview__uget_address ; jsig I>I
    add rsp, 8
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
    jz .L34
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
f_GDNativePreview__m_isAnswering_0: ; jsig I>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-16], rax
.L1:
    push qword [rbp+16]
    call f_GDNativePreview__sget_STATUS ; jsig >I
    push rax
    call f_jm_request_1__hS__xString__of_org_dallbinary_dgame_dcanvas_dGDNativePreview ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    mov rax, 1
    mov [rbp-24], rax
    cmp qword [g_jexc], 0
    je .L4
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    jmp .L2
.L4:
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L5
    push jcid_IOException
    call f_jr_catch ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L5
    call f_jr_excTake ; jsig >I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    xor eax, eax
    mov [rbp-32], rax
    cmp qword [g_jexc], 0
    je .L6
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L5:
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
; jstr 124a942da517db4ec092 8 112 114 101 118 105 101 119 47
; jstr 9286618fe0b2c104a3fb 1 32
f_GDNativePreview__m_request_1__pS: ; jsig II>I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    xor eax, eax
    mov [rbp-32], rax
    push 0
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp+24]
    call f_GDNativePreview__uget_address ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_124a942da517db4ec092]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_URL__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_openConnection_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jcast_HttpURLConnection ; jsig I>I
    add rsp, 8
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
    push qword [rbp-48]
    call f_GDNativePreview__sget_CONNECT_MILLIS ; jsig >I
    push rax
    call f_jm_setConnectTimeout_1__hI ; jsig II>I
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
    push qword [rbp-48]
    call f_GDNativePreview__sget_READ_MILLIS ; jsig >I
    push rax
    call f_jm_setReadTimeout_1__hI ; jsig II>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    xor eax, eax
    mov [rbp-64], rax
.L4:
.L6:
    call f_jr_lmark ; jsig >I
    mov [rbp-72], rax
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jm_getResponseCode_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_HttpURLConnection__sget_HTTP_OK ; jsig >I
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp-16]
    lea rax, [jlso_9286618fe0b2c104a3fb]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-48]
    call f_jm_getResponseCode_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_strOfLong ; jsig I>I
    add rsp, 8
    push rax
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
    jmp .L7
.L9:
    jmp .L10
.L8:
    cmp qword [g_jexc], 0
    je .L11
    jmp .L7
.L11:
.L10:
    call f_StringBuilder__new_0 ; jsig >I
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L7
.L12:
    push qword [rbp-48]
    call f_jm_getInputStream_0 ; jsig I>I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L7
.L13:
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
.L14:
.L16:
    push qword [rbp-88]
    call f_jm_read_0 ; jsig I>I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L17
.L18:
.L19:
    cmp qword [rbp-104], -1
    jne .L21
    jmp .L20
.L21:
    push qword [rbp-80]
    mov rax, [rbp-104]
    movzx eax, ax
    push rax
    call f_jr_strOfChar ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_append_1 ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L22
    jmp .L17
.L22:
    lea rax, [rbp-104]
    push rax
    push qword [rbp-88]
    call f_jm_read_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jasg ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L23
    jmp .L17
.L23:
    jmp .L19
.L20:
    jmp .L17
    jmp .L16
.L17:
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L15
    jmp .L14
.L15:
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    call f_jr_excTake ; jsig >I
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-88]
    call f_jm_close_0 ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L24
    jmp .L7
.L24:
    push qword [rbp-104]
    call f_jr_excSet ; jsig I>I
    add rsp, 8
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L25
    jmp .L7
.L25:
    push qword [rbp-40]
    lea rax, [rbp-32]
    push rax
    push qword [rbp-80]
    call f_jm_toString_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L26
    jmp .L7
.L26:
    mov qword [rbp-64], 3
    jmp .L5
    jmp .L7
    jmp .L6
.L7:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L5
    jmp .L4
.L5:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    call f_jr_excTake ; jsig >I
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-48]
    call f_jm_disconnect_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp-72]
    call f_jr_excSet ; jsig I>I
    add rsp, 8
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L28:
    cmp qword [rbp-64], 3
    jne .L29
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
.L29:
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
; jstr 9ca960a7ebf9165bd54f 4 116 114 117 101
; jstr 8e6668aa00ac5be9fd6f 34 97 108 108 98 105 110 97 114 121 46 116 101 115 116 46 98 108 111 99 107 69 120 116 101 114 110 97 108 76 97 117 110 99 104
; jstr 12e26ffd6b703d11aaad 8 66 108 111 99 107 101 100 32
; jstr 1c1d7a6e7ed6109b72a6 4 111 112 101 110
; jstr 71d31dcc00f7cd14ef64 7 111 115 46 110 97 109 101
; jstr d41d8cd98f00b204e980 0
; jstr a3d3d73a07b3a9d6bcf1 7 119 105 110 100 111 119 115
; jstr 825392425adf26fa78ff 8 114 117 110 100 108 108 51 50
; jstr 6f357bb83e1bcfdd0b73 27 117 114 108 46 100 108 108 44 70 105 108 101 80 114 111 116 111 99 111 108 72 97 110 100 108 101 114
; jstr b228e8f3255a0b97b672 3 109 97 99
; jstr 3bc3c0478e944e58d5ee 8 120 100 103 45 111 112 101 110
f_GDNativePreview__m_open_0: ; jsig I>I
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
    push qword [rbp-8]
    lea rax, [jlso_9ca960a7ebf9165bd54f]
    shr rax, 3
    push rax
    lea rax, [jlso_8e6668aa00ac5be9fd6f]
    shr rax, 3
    push rax
    call f_System__s_getProperty_1__hS ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+16]
    call f_GDNativePreview__uget_logUtil ; jsig I>I
    add rsp, 8
    push rax
    lea rax, [jlso_12e26ffd6b703d11aaad]
    shr rax, 3
    push rax
    push qword [rbp+16]
    call f_GDNativePreview__uget_address ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+16]
    lea rax, [jlso_1c1d7a6e7ed6109b72a6]
    shr rax, 3
    push rax
    call f_jm_putF_3__hSOS ; jsig IIII>I
    add rsp, 32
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
    lea rax, [jlso_71d31dcc00f7cd14ef64]
    shr rax, 3
    push rax
    lea rax, [jlso_d41d8cd98f00b204e980]
    shr rax, 3
    push rax
    call f_System__s_getProperty_2__hSS ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_toLowerCase_0 ; jsig I>I
    add rsp, 8
    mov [rbp-16], rax
    push qword [rbp-16]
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
    xor eax, eax
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-8]
    push qword [rbp-16]
    lea rax, [jlso_a3d3d73a07b3a9d6bcf1]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp-32]
    lea rax, [rbp-24]
    push rax
    push 3
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
    push 0
    lea rax, [jlso_825392425adf26fa78ff]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-40]
    push 1
    lea rax, [jlso_6f357bb83e1bcfdd0b73]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-40]
    push 2
    push qword [rbp+16]
    call f_GDNativePreview__uget_address ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-40]
    push rax
    call f_jr_lset ; jsig III>I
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
    jmp .L8
.L6:
    cmp qword [g_jexc], 0
    je .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L10
.L9:
    push qword [rbp-8]
    push qword [rbp-16]
    lea rax, [jlso_b228e8f3255a0b97b672]
    shr rax, 3
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    push qword [rbp-32]
    lea rax, [rbp-24]
    push rax
    push 2
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
    push 0
    lea rax, [jlso_1c1d7a6e7ed6109b72a6]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-40]
    push 1
    push qword [rbp+16]
    call f_GDNativePreview__uget_address ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-40]
    push rax
    call f_jr_lset ; jsig III>I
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
    jmp .L13
.L11:
    cmp qword [g_jexc], 0
    je .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L15
.L14:
    push qword [rbp-32]
    lea rax, [rbp-24]
    push rax
    push 2
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
    push 0
    lea rax, [jlso_3bc3c0478e944e58d5ee]
    shr rax, 3
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    push qword [rbp-40]
    push 1
    push qword [rbp+16]
    call f_GDNativePreview__uget_address ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III>I
    add rsp, 24
    mov rax, [rbp-40]
    push rax
    call f_jr_lset ; jsig III>I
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
.L15:
.L13:
.L10:
.L8:
    push qword [rbp-24]
    call f_ProcessBuilder__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_start_0 ; jsig I>I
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

; jclass GDNativePreview_Output extends Object implements Runnable
; jfield GDNativePreview_Output input
; jreflect GDNativePreview_Output input:18:InputStream
; jfref GDNativePreview_Output input:InputStream
; jouter GDNativePreview_Output GDNativePreview
section .data
g_GDNativePreview_Output__sinit: dq 0
section .text
f_GDNativePreview_Output__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDNativePreview_Output__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDNativePreview_Output__sinit], 1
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
f_GDNativePreview_Output__initFields: ; jsig I>I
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
f_GDNativePreview_Output__init_1: ; jsig II>I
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
    push qword [rbp+24]
    call f_GDNativePreview_Output__initFields ; jsig I>I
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
    push qword [rbp-16]
    call f_GDNativePreview_Output__uset_input ; jsig II>I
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
f_GDNativePreview_Output__new_1: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDNativePreview_Output__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDNativePreview_Output
    push jsize_GDNativePreview_Output
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GDNativePreview_Output__init_1 ; jsig II>I
    add rsp, 16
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
f_GDNativePreview_Output__m_run_0: ; jsig I>I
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
    push 4096
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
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
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
.L2:
.L4:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDNativePreview_Output__uget_input ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_read_1__hA__xbyteA ; jsig II>I
    add rsp, 16
    test rax, rax
    setge al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L6
    jmp .L5
.L6:
    call f_Thread__s_yield_0 ; jsig >I
    jmp .L4
.L5:
    cmp qword [g_jexc], 0
    je .L7
    jmp .L3
.L7:
    jmp .L3
    jmp .L2
.L3:
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L8
    push jcid_IOException
    call f_jr_catch ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
    call f_jr_excTake ; jsig >I
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L8:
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

