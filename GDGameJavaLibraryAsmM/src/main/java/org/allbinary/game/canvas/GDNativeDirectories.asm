; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDNativeDirectories extends GDDirectories
; jfield GDNativeDirectories desktop documents
; jreflect GDNativeDirectories desktop:18:File documents:18:File
; jfref GDNativeDirectories desktop:File documents:File
section .data
g_GDNativeDirectories__sinit: dq 0
section .text
f_GDNativeDirectories__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDNativeDirectories__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDNativeDirectories__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    call f_GDDirectories__clinit ; jsig >I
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
f_GDNativeDirectories__initFields: ; jsig I>I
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
; jstr f292026d0648b3bc2923 26 97 108 108 98 105 110 97 114 121 46 103 100 46 100 105 114 101 99 116 111 114 121 82 111 111 116
; jstr d41d8cd98f00b204e980 0
f_GDNativeDirectories__s_installConfigured_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    call f_GDNativeDirectories__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    lea rax, [jlso_f292026d0648b3bc2923]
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
    call f_jm_isEmpty_0 ; jsig I>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
.L5:
    push qword [rbp-16]
    call f_File__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDNativeDirectories__new_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDDirectories__s_install_1__hO__xGDNativeDirectories ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L6
.L7:
    jmp .L6
    jmp .L5
.L6:
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L8
    push jcid_IOException
    call f_jr_catch ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L9
    push jcid_SecurityException
    call f_jr_catch ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L8
.L9:
    call f_jr_excTake ; jsig >I
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    call f_GDDirectories__new_0 ; jsig >I
    push rax
    call f_GDDirectories__s_install_1__hO__xGDDirectories ; jsig I>I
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
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
.L8:
    cmp qword [g_jexc], 0
    je .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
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
; jstr 71551345b00dfda64082 7 68 101 115 107 116 111 112
; jstr faf0121c4fab67686067 9 68 111 99 117 109 101 110 116 115
f_GDNativeDirectories__init_1: ; jsig II>I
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
    call f_GDDirectories__init_0 ; jsig I>I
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
    call f_GDNativeDirectories__initFields ; jsig I>I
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
    push qword [rbp-16]
    call f_GDNativeDirectories__s_existing_1__hO__xFile ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    push qword [rbp+24]
    push qword [rbp-24]
    lea rax, [jlso_71551345b00dfda64082]
    shr rax, 3
    push rax
    call f_File__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_GDNativeDirectories__s_existing_1__hO__xFile ; jsig I>I
    add rsp, 8
    push rax
    call f_GDNativeDirectories__uset_desktop ; jsig II>I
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
    push qword [rbp+24]
    push qword [rbp-24]
    lea rax, [jlso_faf0121c4fab67686067]
    shr rax, 3
    push rax
    call f_File__new_2 ; jsig II>I
    add rsp, 16
    push rax
    call f_GDNativeDirectories__s_existing_1__hO__xFile ; jsig I>I
    add rsp, 8
    push rax
    call f_GDNativeDirectories__uset_documents ; jsig II>I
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
f_GDNativeDirectories__new_1: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDNativeDirectories__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDNativeDirectories
    push jsize_GDNativeDirectories
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GDNativeDirectories__init_1 ; jsig II>I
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
; jstr 678ea815e1af64b67dea 41 69 120 112 101 99 116 101 100 32 97 110 32 101 120 105 115 116 105 110 103 44 32 99 97 110 111 110 105 99 97 108 32 100 105 114 101 99 116 111 114 121
f_GDNativeDirectories__s_existing_1__pO: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDNativeDirectories__clinit ; jsig >I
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
    call f_jm_isAbsolute_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-16]
    call f_jm_getParentFile_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    je .L4
    call f_AbFileSystem__s_getInstance_0 ; jsig >I
    push rax
    push qword [rbp-16]
    call f_jm_getPath_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isDirectory_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-16]
    push qword [rbp-16]
    call f_jm_getCanonicalFile_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hO ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L2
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
    lea rax, [jlso_678ea815e1af64b67dea]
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
    push qword [rbp-16]
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDNativeDirectories__m_desktopPath_0: ; jsig I>I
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
    call f_GDNativeDirectories__uget_desktop ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getPath_0 ; jsig I>I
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
f_GDNativeDirectories__m_documentsPath_0: ; jsig I>I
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
    call f_GDNativeDirectories__uget_documents ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getPath_0 ; jsig I>I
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
; jstr 270628ab0d80ee428b35 1 46
; jstr 530895603de786295371 3 99 111 110
; jstr 0a89ab162745b36c64db 3 112 114 110
; jstr 236c07223e6ed37a70b9 3 97 117 120
; jstr df254ef7be7c3a4a6713 3 110 117 108
; jstr 6f9f29c55589486d892f 3 99 111 109
; jstr 502bfa50dd3c181c1559 3 108 112 116
f_GDNativeDirectories__s_validLeaf_1__pS: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 40
    call f_GDNativeDirectories__clinit ; jsig >I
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
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    cmp rax, 255
    jg .L4
    push qword [rbp-16]
    push qword [rbp-16]
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-16]
    lea rax, [jlso_270628ab0d80ee428b35]
    shr rax, 3
    push rax
    call f_jm_endsWith_1__hS ; jsig II>I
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
    xor eax, eax
    mov [rbp-24], rax
    mov rax, 1
    mov [rbp-32], rax
.L7:
    cmp qword [rbp-32], 0
    jnz .L9
    mov rax, [rbp-24]
    add rax, 1
    movsxd rax, eax
    mov [rbp-24], rax
.L9:
    mov qword [rbp-32], 0
    push qword [rbp-8]
    mov rax, [rbp-24]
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
    jnz .L10
    jmp .L8
.L10:
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-40], rax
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
    push qword [rbp-8]
    push qword [rbp-40]
    call f_Character__s_isLetterOrDigit_1__hC ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L13
    cmp qword [rbp-40], 32
    je .L13
    cmp qword [rbp-40], 95
    je .L13
    cmp qword [rbp-40], 45
    je .L13
    cmp qword [rbp-40], 46
    je .L13
    mov eax, 1
    jmp .L14
.L13:
    xor eax, eax
.L14:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L15
.L12:
    cmp qword [g_jexc], 0
    je .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
.L15:
    jmp .L7
.L8:
    cmp qword [g_jexc], 0
    je .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L17:
    push qword [rbp-16]
    push 46
    call f_String__m_indexOfChar_1 ; jsig II>I
    add rsp, 16
    mov [rbp-24], rax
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
    cmp qword [rbp-24], 0
    jge .L19
    mov rax, [rbp-16]
    jmp .L20
.L19:
    push qword [rbp-16]
    push 0
    push qword [rbp-24]
    call f_jm_substring_2__hII ; jsig III>I
    add rsp, 24
.L20:
    push rax
    call f_jm_trim_0 ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L25
    push qword [rbp-32]
    lea rax, [jlso_530895603de786295371]
    shr rax, 3
    push rax
    call f_jm_equalsIgnoreCase_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L25
    push qword [rbp-32]
    lea rax, [jlso_0a89ab162745b36c64db]
    shr rax, 3
    push rax
    call f_jm_equalsIgnoreCase_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L25
    push qword [rbp-32]
    lea rax, [jlso_236c07223e6ed37a70b9]
    shr rax, 3
    push rax
    call f_jm_equalsIgnoreCase_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L25
    push qword [rbp-32]
    lea rax, [jlso_df254ef7be7c3a4a6713]
    shr rax, 3
    push rax
    call f_jm_equalsIgnoreCase_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L23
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
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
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
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    cmp rax, 4
    jne .L30
    push qword [rbp-32]
    push 3
    call f_jm_charAt_1__hI ; jsig II>I
    add rsp, 16
    push rax
    call f_Character__s_isDigit_1__hC ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L30
    push qword [rbp-32]
    push 1
    push 0
    lea rax, [jlso_6f9f29c55589486d892f]
    shr rax, 3
    push rax
    push 0
    push 3
    call f_jm_regionMatches_5__hZISII ; jsig IIIIII>I
    add rsp, 48
    test rax, rax
    jnz .L28
    push qword [rbp-32]
    push 1
    push 0
    lea rax, [jlso_502bfa50dd3c181c1559]
    shr rax, 3
    push rax
    push 0
    push 3
    call f_jm_regionMatches_5__hZISII ; jsig IIIIII>I
    add rsp, 48
    test rax, rax
    jnz .L28
.L30:
    mov eax, 1
    jmp .L29
.L28:
    xor eax, eax
.L29:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDNativeDirectories__m_makeDirectory_1__pS: ; jsig II>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-24], rax
.L1:
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_jm_desktopPath_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_FileSystem__s_PathDelimiter_0 ; jsig >I
    push rax
    call f_jr_strOfChar ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+24]
    call f_GDNativeDirectories__uget_desktop ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    jmp .L4
.L3:
    cmp qword [g_jexc], 0
    je .L5
    jmp .L2
    jmp .L6
.L5:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_jm_documentsPath_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_FileSystem__s_PathDelimiter_0 ; jsig >I
    push rax
    call f_jr_strOfChar ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_startsWith_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+24]
    call f_GDNativeDirectories__uget_documents ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    jmp .L8
.L7:
    cmp qword [g_jexc], 0
    je .L9
    jmp .L2
    jmp .L10
.L9:
    xor eax, eax
    mov [rbp-56], rax
    cmp qword [g_jexc], 0
    je .L11
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    jmp .L2
.L11:
    push qword [rbp-8]
    push qword [rbp-56]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
.L8:
.L6:
.L4:
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_getPath_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_length_0 ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    call f_jm_substring_1__hI ; jsig II>I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L2
.L12:
    push qword [rbp-8]
    push qword [rbp-56]
    call f_GDNativeDirectories__s_validLeaf_1__hS__xString ; jsig I>I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    xor eax, eax
    mov [rbp-64], rax
    cmp qword [g_jexc], 0
    je .L14
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    jmp .L2
.L14:
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L15
.L13:
    cmp qword [g_jexc], 0
    je .L16
    jmp .L2
.L16:
.L15:
    push qword [rbp-40]
    call f_GDNativeDirectories__s_existing_1__hO__xFile ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_File__new_2 ; jsig II>I
    add rsp, 16
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    push qword [rbp-8]
    push qword [rbp-64]
    push qword [rbp-64]
    call f_jm_getCanonicalFile_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_equals_1__hO ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L21
    call f_AbFileSystem__s_getInstance_0 ; jsig >I
    push rax
    push qword [rbp-64]
    call f_jm_getPath_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_isDirectoryOrFile_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L19
.L21:
    mov eax, 1
    jmp .L20
.L19:
    xor eax, eax
.L20:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L18
    xor eax, eax
    mov [rbp-72], rax
    cmp qword [g_jexc], 0
    je .L22
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    jmp .L2
.L22:
    push qword [rbp-8]
    push qword [rbp-72]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L23
.L18:
    cmp qword [g_jexc], 0
    je .L24
    jmp .L2
.L24:
.L23:
    push qword [rbp-64]
    call f_jm_mkdir_0 ; jsig I>I
    add rsp, 8
    mov [rbp-72], rax
    cmp qword [g_jexc], 0
    je .L25
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    jmp .L2
.L25:
    push qword [rbp-8]
    push qword [rbp-72]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-24]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L26
    push jcid_IOException
    call f_jr_catch ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L27
    push jcid_SecurityException
    call f_jr_catch ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L26
.L27:
    call f_jr_excTake ; jsig >I
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    xor eax, eax
    mov [rbp-40], rax
    cmp qword [g_jexc], 0
    je .L28
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L28:
    push qword [rbp-8]
    push qword [rbp-40]
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L26:
    cmp qword [g_jexc], 0
    je .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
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

