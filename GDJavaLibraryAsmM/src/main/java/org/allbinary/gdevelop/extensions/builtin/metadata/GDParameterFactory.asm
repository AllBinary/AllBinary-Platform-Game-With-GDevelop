; Generated Code Do Not Modify
; jpackage org.allbinary.gdevelop.extensions.builtin.metadata

; jclass GDParameterFactory extends Object
; jfield GDParameterFactory OBJECT OBJECT_PTR OBJECT_LIST OBJECT_LIST_WITHOUT_PICKING BEHAVIOR NUMBER EXPRESSION CAMERA FORCE_MULTIPLIER STRING LAYER COLOR FILE JOY_AXIS STRING_WITH_SELECTOR SCENE_NAME OBJECT_POINT_NAME OBJECT_ANIMATION_NAME VARIABLE OBJECT_VAR GLOBAL_VAR SCENE_VAR RELATIONAL_OPERATOR OPERATOR TRUE_OR_FALSE YES_OR_NO
; jreflect GDParameterFactory OBJECT:17:String OBJECT_PTR:17:String OBJECT_LIST:17:String OBJECT_LIST_WITHOUT_PICKING:17:String BEHAVIOR:17:String NUMBER:17:String EXPRESSION:17:String CAMERA:17:String FORCE_MULTIPLIER:17:String STRING:17:String LAYER:17:String COLOR:17:String FILE:17:String JOY_AXIS:17:String STRING_WITH_SELECTOR:17:String SCENE_NAME:17:String OBJECT_POINT_NAME:17:String OBJECT_ANIMATION_NAME:17:String VARIABLE:17:String OBJECT_VAR:17:String GLOBAL_VAR:17:String SCENE_VAR:17:String RELATIONAL_OPERATOR:17:String OPERATOR:17:String TRUE_OR_FALSE:17:String YES_OR_NO:17:String
; jfref GDParameterFactory OBJECT:String OBJECT_PTR:String OBJECT_LIST:String OBJECT_LIST_WITHOUT_PICKING:String BEHAVIOR:String NUMBER:String EXPRESSION:String CAMERA:String FORCE_MULTIPLIER:String STRING:String LAYER:String COLOR:String FILE:String JOY_AXIS:String STRING_WITH_SELECTOR:String SCENE_NAME:String OBJECT_POINT_NAME:String OBJECT_ANIMATION_NAME:String VARIABLE:String OBJECT_VAR:String GLOBAL_VAR:String SCENE_VAR:String RELATIONAL_OPERATOR:String OPERATOR:String TRUE_OR_FALSE:String YES_OR_NO:String
section .data
g_GDParameterFactory__sinit: dq 0
g_GDParameterFactory__sv_instance: dq 0
section .text
f_GDParameterFactory__sget_instance: ; jsig >I
    push rbp
    mov rbp, rsp
    call f_GDParameterFactory__clinit ; jsig >I
    push qword [g_GDParameterFactory__sv_instance]
    call f_jr_rd ; jsig I>I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDParameterFactory__sset_instance: ; jsig I>I
    push rbp
    mov rbp, rsp
    call f_GDParameterFactory__clinit ; jsig >I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GDParameterFactory__sv_instance]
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
f_GDParameterFactory__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDParameterFactory__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDParameterFactory__sinit], 1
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
    lea rax, [g_GDParameterFactory__sv_instance]
    push rax
    call f_GDParameterFactory__new_0 ; jsig >I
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
; jstr ac7e161c53a2ba04b58c 7 97 110 121 84 121 112 101
; jstr 905f87ef8fa060d134a4 9 111 98 106 101 99 116 80 116 114
; jstr 6eb5f8976b54c782fb82 10 111 98 106 101 99 116 76 105 115 116
; jstr b7fee0009e1bcb4f26ca 24 111 98 106 101 99 116 76 105 115 116 87 105 116 104 111 117 116 80 105 99 107 105 110 103
; jstr 69889800c91a819d02de 8 98 101 104 97 118 105 111 114
; jstr d35b931e98e0308f6f48 6 110 117 109 98 101 114
; jstr 98436d4d16620616303b 10 101 120 112 114 101 115 115 105 111 110
; jstr 14d34c8f20504ad06c55 6 99 97 109 101 114 97
; jstr ad42a6653c600aa687de 15 102 111 114 99 101 77 117 108 116 105 112 108 105 101 114
; jstr 345dde2f745febea79bd 6 115 116 114 105 110 103
; jstr 478b6bc6b0556f8fe41b 5 108 97 121 101 114
; jstr 00991e2bb79fd87e9e3b 5 99 111 108 111 114
; jstr aca5337dca3de218533e 4 102 105 108 101
; jstr 83001179dcd9db545950 7 106 111 121 97 120 105 115
; jstr 732e6e5121ab50c166f7 18 115 116 114 105 110 103 87 105 116 104 83 101 108 101 99 116 111 114
; jstr 59f043909159bfa45ce8 9 115 99 101 110 101 78 97 109 101
; jstr e52cd6e956fb1692d6dc 15 111 98 106 101 99 116 80 111 105 110 116 78 97 109 101
; jstr cc221cd4f6e212f6b7fe 19 111 98 106 101 99 116 65 110 105 109 97 116 105 111 110 78 97 109 101
; jstr 7d85d1be2c7c7ca7f22d 8 118 97 114 105 97 98 108 101
; jstr 585a262e980b9e9cf8f9 9 111 98 106 101 99 116 118 97 114
; jstr 13cbb4e57da877085b97 9 103 108 111 98 97 108 118 97 114
; jstr d53aeec4c48eb3736556 8 115 99 101 110 101 118 97 114
; jstr c3c1d0d374cf718e18a4 18 114 101 108 97 116 105 111 110 97 108 79 112 101 114 97 116 111 114
; jstr 9f30725e09cb37a8c5bf 8 111 112 101 114 97 116 111 114
; jstr 7eb6848b984e9696f383 10 116 114 117 101 111 114 102 97 108 101
; jstr b2d62002e36a93523382 7 121 101 115 111 114 110 111
f_GDParameterFactory__initFields: ; jsig I>I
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
    lea rax, [jlso_ac7e161c53a2ba04b58c]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_OBJECT ; jsig II>I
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
    lea rax, [jlso_905f87ef8fa060d134a4]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_OBJECT_PTR ; jsig II>I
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
    lea rax, [jlso_6eb5f8976b54c782fb82]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_OBJECT_LIST ; jsig II>I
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
    lea rax, [jlso_b7fee0009e1bcb4f26ca]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_OBJECT_LIST_WITHOUT_PICKING ; jsig II>I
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
    lea rax, [jlso_69889800c91a819d02de]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_BEHAVIOR ; jsig II>I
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
    lea rax, [jlso_d35b931e98e0308f6f48]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_NUMBER ; jsig II>I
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
    lea rax, [jlso_98436d4d16620616303b]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_EXPRESSION ; jsig II>I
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
    lea rax, [jlso_14d34c8f20504ad06c55]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_CAMERA ; jsig II>I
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
    lea rax, [jlso_ad42a6653c600aa687de]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_FORCE_MULTIPLIER ; jsig II>I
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
    lea rax, [jlso_345dde2f745febea79bd]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_STRING ; jsig II>I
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
    lea rax, [jlso_478b6bc6b0556f8fe41b]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_LAYER ; jsig II>I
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
    lea rax, [jlso_00991e2bb79fd87e9e3b]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_COLOR ; jsig II>I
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
    lea rax, [jlso_aca5337dca3de218533e]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_FILE ; jsig II>I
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
    lea rax, [jlso_83001179dcd9db545950]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_JOY_AXIS ; jsig II>I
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
    lea rax, [jlso_732e6e5121ab50c166f7]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_STRING_WITH_SELECTOR ; jsig II>I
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
    lea rax, [jlso_59f043909159bfa45ce8]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_SCENE_NAME ; jsig II>I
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
    push qword [rbp+16]
    lea rax, [jlso_e52cd6e956fb1692d6dc]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_OBJECT_POINT_NAME ; jsig II>I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_cc221cd4f6e212f6b7fe]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_OBJECT_ANIMATION_NAME ; jsig II>I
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
    push qword [rbp+16]
    lea rax, [jlso_7d85d1be2c7c7ca7f22d]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_VARIABLE ; jsig II>I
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
    lea rax, [jlso_585a262e980b9e9cf8f9]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_OBJECT_VAR ; jsig II>I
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
    lea rax, [jlso_13cbb4e57da877085b97]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_GLOBAL_VAR ; jsig II>I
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
    push qword [rbp+16]
    lea rax, [jlso_d53aeec4c48eb3736556]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_SCENE_VAR ; jsig II>I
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
    push qword [rbp+16]
    lea rax, [jlso_c3c1d0d374cf718e18a4]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_RELATIONAL_OPERATOR ; jsig II>I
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
    push qword [rbp+16]
    lea rax, [jlso_9f30725e09cb37a8c5bf]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_OPERATOR ; jsig II>I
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
    push qword [rbp+16]
    lea rax, [jlso_7eb6848b984e9696f383]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_TRUE_OR_FALSE ; jsig II>I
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
    push qword [rbp+16]
    lea rax, [jlso_b2d62002e36a93523382]
    shr rax, 3
    push rax
    call f_GDParameterFactory__uset_YES_OR_NO ; jsig II>I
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
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDParameterFactory__init_0: ; jsig I>I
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
    call f_GDParameterFactory__initFields ; jsig I>I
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
f_GDParameterFactory__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDParameterFactory__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDParameterFactory
    push jsize_GDParameterFactory
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDParameterFactory__init_0 ; jsig I>I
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
f_GDParameterFactory__s_getInstance_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GDParameterFactory__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GDParameterFactory__sget_instance ; jsig >I
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDParameterFactory__m_get_1__pS: ; jsig II>I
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
    call f_GDParameterFactory__uget_OBJECT ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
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
    push qword [rbp+24]
    call f_GDParameterFactory__uget_OBJECT ; jsig I>I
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
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_OBJECT_PTR ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_OBJECT_PTR ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L6
.L5:
    cmp qword [g_jexc], 0
    je .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L8
.L7:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_OBJECT_LIST ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_OBJECT_LIST ; jsig I>I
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
    jmp .L12
.L11:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_OBJECT_LIST_WITHOUT_PICKING ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_OBJECT_LIST_WITHOUT_PICKING ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L14
.L13:
    cmp qword [g_jexc], 0
    je .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L16
.L15:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_BEHAVIOR ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L17
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_BEHAVIOR ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L18
.L17:
    cmp qword [g_jexc], 0
    je .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L20
.L19:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_NUMBER ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L21
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_NUMBER ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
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
    jmp .L24
.L23:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_EXPRESSION ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L25
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_EXPRESSION ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L26
.L25:
    cmp qword [g_jexc], 0
    je .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L28
.L27:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_CAMERA ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L29
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_CAMERA ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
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
    jmp .L32
.L31:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_FORCE_MULTIPLIER ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L33
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_FORCE_MULTIPLIER ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L34
.L33:
    cmp qword [g_jexc], 0
    je .L35
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L36
.L35:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_STRING ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L37
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_STRING ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L38
.L37:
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
    push qword [rbp+24]
    call f_GDParameterFactory__uget_LAYER ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L41
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_LAYER ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L42
.L41:
    cmp qword [g_jexc], 0
    je .L43
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L44
.L43:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_COLOR ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L45
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_COLOR ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L46
.L45:
    cmp qword [g_jexc], 0
    je .L47
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L48
.L47:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_FILE ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L49
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_FILE ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L50
.L49:
    cmp qword [g_jexc], 0
    je .L51
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L52
.L51:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_JOY_AXIS ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L53
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_JOY_AXIS ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L54
.L53:
    cmp qword [g_jexc], 0
    je .L55
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L56
.L55:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_STRING_WITH_SELECTOR ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L57
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_STRING_WITH_SELECTOR ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L58
.L57:
    cmp qword [g_jexc], 0
    je .L59
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L60
.L59:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_SCENE_NAME ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L61
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_SCENE_NAME ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L62
.L61:
    cmp qword [g_jexc], 0
    je .L63
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L64
.L63:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_OBJECT_POINT_NAME ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L65
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_OBJECT_POINT_NAME ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L66
.L65:
    cmp qword [g_jexc], 0
    je .L67
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L68
.L67:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_OBJECT_ANIMATION_NAME ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L69
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_OBJECT_ANIMATION_NAME ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L70
.L69:
    cmp qword [g_jexc], 0
    je .L71
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L72
.L71:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_VARIABLE ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L73
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_VARIABLE ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L74
.L73:
    cmp qword [g_jexc], 0
    je .L75
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L76
.L75:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_OBJECT_VAR ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L77
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_OBJECT_VAR ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L78
.L77:
    cmp qword [g_jexc], 0
    je .L79
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L80
.L79:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_GLOBAL_VAR ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L81
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_GLOBAL_VAR ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L82
.L81:
    cmp qword [g_jexc], 0
    je .L83
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L84
.L83:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_SCENE_VAR ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L85
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_SCENE_VAR ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L86
.L85:
    cmp qword [g_jexc], 0
    je .L87
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L88
.L87:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_RELATIONAL_OPERATOR ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_compareTo_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L89
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParameterFactory__uget_RELATIONAL_OPERATOR ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L90
.L89:
    cmp qword [g_jexc], 0
    je .L91
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L92
.L91:
    call f_RuntimeException__new_0 ; jsig >I
    push rax
    call f_jthrow ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L93
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L93:
.L92:
.L90:
.L88:
.L86:
.L84:
.L82:
.L80:
.L78:
.L76:
.L74:
.L72:
.L70:
.L68:
.L66:
.L64:
.L62:
.L60:
.L58:
.L56:
.L54:
.L52:
.L50:
.L48:
.L46:
.L44:
.L42:
.L40:
.L38:
.L36:
.L34:
.L32:
.L30:
.L28:
.L26:
.L24:
.L22:
.L20:
.L18:
.L16:
.L14:
.L12:
.L10:
.L8:
.L6:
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
f_GDParameterFactory__m_isObject_1__pS: ; jsig II>I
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
    push rax
    push qword [rbp+24]
    call f_GDParameterFactory__uget_OBJECT ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L3
    mov rax, [rbp-16]
    push rax
    push qword [rbp+24]
    call f_GDParameterFactory__uget_OBJECT_PTR ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L3
    mov rax, [rbp-16]
    push rax
    push qword [rbp+24]
    call f_GDParameterFactory__uget_OBJECT_LIST ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L3
    mov rax, [rbp-16]
    push rax
    push qword [rbp+24]
    call f_GDParameterFactory__uget_OBJECT_LIST_WITHOUT_PICKING ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L1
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
f_GDParameterFactory__m_isBehavior_1__pS: ; jsig II>I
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
    push rax
    push qword [rbp+24]
    call f_GDParameterFactory__uget_BEHAVIOR ; jsig I>I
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
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 345dde2f745febea79bd 6 115 116 114 105 110 103
f_GDParameterFactory__m_isExpression_2__pSS: ; jsig III>I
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
    push rax
    push qword [rbp+32]
    call f_GDParameterFactory__uget_NUMBER ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDParameterFactory__uget_EXPRESSION ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L4
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDParameterFactory__uget_CAMERA ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L4
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDParameterFactory__uget_FORCE_MULTIPLIER ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L2
.L4:
    mov eax, 1
    jmp .L3
.L2:
    xor eax, eax
.L3:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L5
.L1:
    mov rax, [rbp-16]
    push rax
    lea rax, [jlso_345dde2f745febea79bd]
    shr rax, 3
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L6
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDParameterFactory__uget_STRING ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L9
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDParameterFactory__uget_LAYER ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L9
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDParameterFactory__uget_COLOR ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L9
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDParameterFactory__uget_FILE ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L9
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDParameterFactory__uget_JOY_AXIS ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L9
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDParameterFactory__uget_STRING_WITH_SELECTOR ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L9
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDParameterFactory__uget_SCENE_NAME ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L9
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDParameterFactory__uget_OBJECT_POINT_NAME ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L9
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDParameterFactory__uget_OBJECT_ANIMATION_NAME ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L7
.L9:
    mov eax, 1
    jmp .L8
.L7:
    xor eax, eax
.L8:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L10
.L6:
    push qword [rbp-8]
    mov rax, [rbp-16]
    push rax
    push qword [rbp+32]
    call f_GDParameterFactory__uget_VARIABLE ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L11
    push qword [rbp-8]
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDParameterFactory__uget_OBJECT_VAR ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L14
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDParameterFactory__uget_GLOBAL_VAR ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L14
    mov rax, [rbp-24]
    push rax
    push qword [rbp+32]
    call f_GDParameterFactory__uget_SCENE_VAR ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L12
.L14:
    mov eax, 1
    jmp .L13
.L12:
    xor eax, eax
.L13:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L11:
.L10:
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

