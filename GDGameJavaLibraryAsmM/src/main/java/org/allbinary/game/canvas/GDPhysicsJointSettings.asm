; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GDPhysicsJointSettings extends Object
section .data
g_GDPhysicsJointSettings__sinit: dq 0
section .text
f_GDPhysicsJointSettings__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDPhysicsJointSettings__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDPhysicsJointSettings__sinit], 1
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
f_GDPhysicsJointSettings__initFields: ; jsig I>I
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
f_GDPhysicsJointSettings__init_0: ; jsig I>I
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
    call f_GDPhysicsJointSettings__initFields ; jsig I>I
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
f_GDPhysicsJointSettings__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDPhysicsJointSettings__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDPhysicsJointSettings
    push jsize_GDPhysicsJointSettings
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDPhysicsJointSettings__init_0 ; jsig I>I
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
f_GDPhysicsJointSettings__s_axisAngle_1__pO: ; jsig I>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDPhysicsJointSettings__clinit ; jsig >I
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
    call f_jgetf_y ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp-16]
    call f_jgetf_x ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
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
f_GDPhysicsJointSettings__s_id_2__pOO: ; jsig II>I
    push rbp
    mov rbp, rsp
    sub rsp, 64
    call f_GDPhysicsJointSettings__clinit ; jsig >I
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
    push qword [rbp-16]
    call f_jm_keySet_0 ; jsig I>I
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
    call f_jm_iterator_0 ; jsig I>I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    mov [rbp-56], rax
.L3:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jm_hasNext_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L5
    jmp .L4
.L5:
    push qword [rbp-48]
    call f_jm_next_0 ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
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
    mov rax, [rbp-24]
    push rax
    push qword [rbp-16]
    push qword [rbp-64]
    call f_jm_get_1__hO__xInteger ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jr_unbox ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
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
    jmp .L3
.L4:
    push qword [rbp-32]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L10:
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
; jstr 88fddc5d4cc9adedf7c3 25 68 105 115 116 97 110 99 101 74 111 105 110 116 68 97 109 112 105 110 103 82 97 116 105 111
; jstr 4a9687924010d45e3a70 22 68 105 115 116 97 110 99 101 74 111 105 110 116 70 114 101 113 117 101 110 99 121
; jstr 05ad6b42b3de676a5ce4 19 68 105 115 116 97 110 99 101 74 111 105 110 116 76 101 110 103 116 104
; jstr 6370c96afcee2eafb596 27 82 101 118 111 108 117 116 101 74 111 105 110 116 82 101 102 101 114 101 110 99 101 65 110 103 108 101
; jstr 3f32b29bab0ad27addb2 18 82 101 118 111 108 117 116 101 74 111 105 110 116 65 110 103 108 101
; jstr 46136695aeafe382169c 18 82 101 118 111 108 117 116 101 74 111 105 110 116 83 112 101 101 100
; jstr 7f9b01c671bdd1e865b1 21 82 101 118 111 108 117 116 101 74 111 105 110 116 77 105 110 65 110 103 108 101
; jstr cf974a2e1738ce8dc71d 21 82 101 118 111 108 117 116 101 74 111 105 110 116 77 97 120 65 110 103 108 101
; jstr b3af222f181467d3aae3 27 82 101 118 111 108 117 116 101 74 111 105 110 116 77 97 120 77 111 116 111 114 84 111 114 113 117 101
; jstr 4c594e227f65af18b536 24 82 101 118 111 108 117 116 101 74 111 105 110 116 77 111 116 111 114 84 111 114 113 117 101
; jstr 1be5fcd6d7eabf907d6c 23 82 101 118 111 108 117 116 101 74 111 105 110 116 77 111 116 111 114 83 112 101 101 100
; jstr 3b77b8ca5b85f389daf8 25 82 101 118 111 108 117 116 101 74 111 105 110 116 77 111 116 111 114 69 110 97 98 108 101 100
; jstr eecda823fcba45f1282e 26 82 101 118 111 108 117 116 101 74 111 105 110 116 76 105 109 105 116 115 69 110 97 98 108 101 100
; jstr d605d55b63167dbe1ed1 23 80 114 105 115 109 97 116 105 99 74 111 105 110 116 65 120 105 115 65 110 103 108 101
; jstr 09572219a2f3c179dcd4 19 80 114 105 115 109 97 116 105 99 74 111 105 110 116 83 112 101 101 100
; jstr 35814fb30170030c38e7 25 80 114 105 115 109 97 116 105 99 74 111 105 110 116 84 114 97 110 115 108 97 116 105 111 110
; jstr 13b372e6b3da41583482 28 80 114 105 115 109 97 116 105 99 74 111 105 110 116 82 101 102 101 114 101 110 99 101 65 110 103 108 101
; jstr f0ec12ccd8e96796e56e 28 80 114 105 115 109 97 116 105 99 74 111 105 110 116 77 105 110 84 114 97 110 115 108 97 116 105 111 110
; jstr db7eea5352ee9fec2db9 28 80 114 105 115 109 97 116 105 99 74 111 105 110 116 77 97 120 84 114 97 110 115 108 97 116 105 111 110
; jstr 017ab358b2e886ab6043 24 80 114 105 115 109 97 116 105 99 74 111 105 110 116 77 111 116 111 114 70 111 114 99 101
; jstr dcbf3ff464b3aa308e79 24 80 114 105 115 109 97 116 105 99 74 111 105 110 116 77 111 116 111 114 83 112 101 101 100
; jstr b845b9a513bcafeb58f6 27 80 114 105 115 109 97 116 105 99 74 111 105 110 116 77 97 120 77 111 116 111 114 70 111 114 99 101
; jstr 69409c25d5d8962a2c18 26 80 114 105 115 109 97 116 105 99 74 111 105 110 116 77 111 116 111 114 69 110 97 98 108 101 100
; jstr 7aafe71113f02a63fc53 27 80 114 105 115 109 97 116 105 99 74 111 105 110 116 76 105 109 105 116 115 69 110 97 98 108 101 100
; jstr 1af02e725070c3cc3b5f 22 80 117 108 108 101 121 74 111 105 110 116 70 105 114 115 116 76 101 110 103 116 104
; jstr 9da826c5560083dc3454 23 80 117 108 108 101 121 74 111 105 110 116 83 101 99 111 110 100 76 101 110 103 116 104
; jstr 06d1f134b851d48b99a8 29 80 117 108 108 101 121 74 111 105 110 116 70 105 114 115 116 71 114 111 117 110 100 65 110 99 104 111 114 88
; jstr e6bdb7953f6ecb36d68f 29 80 117 108 108 101 121 74 111 105 110 116 70 105 114 115 116 71 114 111 117 110 100 65 110 99 104 111 114 89
; jstr 597caeb5f8cfbf36cf64 30 80 117 108 108 101 121 74 111 105 110 116 83 101 99 111 110 100 71 114 111 117 110 100 65 110 99 104 111 114 88
; jstr d85932d2314a50bd0525 30 80 117 108 108 101 121 74 111 105 110 116 83 101 99 111 110 100 71 114 111 117 110 100 65 110 99 104 111 114 89
; jstr 46cf8178c9252fb87a49 16 80 117 108 108 101 121 74 111 105 110 116 82 97 116 105 111
; jstr e51488d3d5b09df427c1 14 71 101 97 114 74 111 105 110 116 82 97 116 105 111
; jstr 3fb738e337b9edfd91d5 19 71 101 97 114 74 111 105 110 116 70 105 114 115 116 74 111 105 110 116
; jstr 5dd462227472e481f093 20 71 101 97 114 74 111 105 110 116 83 101 99 111 110 100 74 111 105 110 116
; jstr 3a5b9e57d3bfd4274b52 17 77 111 117 115 101 74 111 105 110 116 84 97 114 103 101 116 88
; jstr 898cdf5c628ae2337623 17 77 111 117 115 101 74 111 105 110 116 84 97 114 103 101 116 89
; jstr 0b053f3af236dbd95c66 18 77 111 117 115 101 74 111 105 110 116 77 97 120 70 111 114 99 101
; jstr edd98efd11f9ba50b983 19 77 111 117 115 101 74 111 105 110 116 70 114 101 113 117 101 110 99 121
; jstr 1fb7b7dce12b37533487 22 77 111 117 115 101 74 111 105 110 116 68 97 109 112 105 110 103 82 97 116 105 111
; jstr 63eca63916866abab147 19 87 104 101 101 108 74 111 105 110 116 65 120 105 115 65 110 103 108 101
; jstr 6adea18e1043d7498da8 21 87 104 101 101 108 74 111 105 110 116 84 114 97 110 115 108 97 116 105 111 110
; jstr 2c44cb88729d8347d8e1 15 87 104 101 101 108 74 111 105 110 116 83 112 101 101 100
; jstr e421d38e0b85b86c5769 24 87 104 101 101 108 74 111 105 110 116 77 97 120 77 111 116 111 114 84 111 114 113 117 101
; jstr 6212d4705564a775be22 21 87 104 101 101 108 74 111 105 110 116 77 111 116 111 114 84 111 114 113 117 101
; jstr 7172451f6ea3663cd5f9 20 87 104 101 101 108 74 111 105 110 116 77 111 116 111 114 83 112 101 101 100
; jstr 1a80d2d3b4971ee8901c 19 87 104 101 101 108 74 111 105 110 116 70 114 101 113 117 101 110 99 121
; jstr b03de9d7f56b7e6f829f 22 87 104 101 101 108 74 111 105 110 116 68 97 109 112 105 110 103 82 97 116 105 111
; jstr 06eb1b991fc0c73bcdb1 22 87 104 101 101 108 74 111 105 110 116 77 111 116 111 114 69 110 97 98 108 101 100
; jstr 1a32808a73c016216110 21 70 114 105 99 116 105 111 110 74 111 105 110 116 77 97 120 70 111 114 99 101
; jstr 6a5993ac7c7883d8ae00 22 70 114 105 99 116 105 111 110 74 111 105 110 116 77 97 120 84 111 114 113 117 101
; jstr ff73019974f05e2f5773 18 82 111 112 101 74 111 105 110 116 77 97 120 76 101 110 103 116 104
; jstr d8e3905254a2e196a110 23 87 101 108 100 74 111 105 110 116 82 101 102 101 114 101 110 99 101 65 110 103 108 101
; jstr 2e4902f87d96330c2630 18 87 101 108 100 74 111 105 110 116 70 114 101 113 117 101 110 99 121
; jstr a60898370a9a3445a994 21 87 101 108 100 74 111 105 110 116 68 97 109 112 105 110 103 82 97 116 105 111
f_GDPhysicsJointSettings__s_read_5__pOOSDD: ; jsig IIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 64
    call f_GDPhysicsJointSettings__clinit ; jsig >I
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
    push qword [rbp-24]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_DistanceJoint
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-24]
    call f_jcast_DistanceJoint ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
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
    push qword [rbp-8]
    lea rax, [jlso_88fddc5d4cc9adedf7c3]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getDampingRatio_0 ; jsig I>I
    add rsp, 8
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
    lea rax, [jlso_4a9687924010d45e3a70]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getFrequency_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L7
.L6:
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
    lea rax, [jlso_05ad6b42b3de676a5ce4]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getLength_0 ; jsig I>I
    add rsp, 8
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
    call f_jr_fretp ; jsig II>I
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
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-24]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_RevoluteJoint
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L12
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-24]
    call f_jcast_RevoluteJoint ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    lea rax, [jlso_6370c96afcee2eafb596]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getReferenceAngle_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_toDegrees_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L15
.L14:
    cmp qword [g_jexc], 0
    je .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L16:
.L15:
    push qword [rbp-8]
    lea rax, [jlso_3f32b29bab0ad27addb2]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L17
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getJointAngle_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_toDegrees_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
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
.L19:
.L18:
    push qword [rbp-8]
    lea rax, [jlso_46136695aeafe382169c]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L20
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getJointSpeed_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_toDegrees_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L21
.L20:
    cmp qword [g_jexc], 0
    je .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L22:
.L21:
    push qword [rbp-8]
    lea rax, [jlso_7f9b01c671bdd1e865b1]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L23
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getLowerLimit_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_toDegrees_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L24
.L23:
    cmp qword [g_jexc], 0
    je .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L25:
.L24:
    push qword [rbp-8]
    lea rax, [jlso_cf974a2e1738ce8dc71d]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L26
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getUpperLimit_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_toDegrees_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L27
.L26:
    cmp qword [g_jexc], 0
    je .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L28:
.L27:
    push qword [rbp-8]
    lea rax, [jlso_b3af222f181467d3aae3]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L29
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getMaxMotorTorque_0 ; jsig I>I
    add rsp, 8
    push rax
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
    push qword [rbp-8]
    lea rax, [jlso_4c594e227f65af18b536]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L32
    push qword [rbp-8]
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jm_getMotorTorque_1__hD ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L33
.L32:
    cmp qword [g_jexc], 0
    je .L34
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L34:
.L33:
    push qword [rbp-8]
    lea rax, [jlso_1be5fcd6d7eabf907d6c]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L35
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getMotorSpeed_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_toDegrees_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L36
.L35:
    cmp qword [g_jexc], 0
    je .L37
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L37:
.L36:
    push qword [rbp-8]
    lea rax, [jlso_3b77b8ca5b85f389daf8]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L38
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_isMotorEnabled_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L39
    mov rax, 1
    jmp .L40
.L39:
    xor eax, eax
.L40:
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L41
.L38:
    cmp qword [g_jexc], 0
    je .L42
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L42:
.L41:
    push qword [rbp-8]
    lea rax, [jlso_eecda823fcba45f1282e]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L43
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_isLimitEnabled_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L44
    mov rax, 1
    jmp .L45
.L44:
    xor eax, eax
.L45:
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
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
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp-24]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_PrismaticJoint
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L48
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-24]
    call f_jcast_PrismaticJoint ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L49
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L49:
    push qword [rbp-8]
    lea rax, [jlso_d605d55b63167dbe1ed1]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L50
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getLocalAxisA_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPhysicsJointSettings__s_axisAngle_1__hU ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L51
.L50:
    cmp qword [g_jexc], 0
    je .L52
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L52:
.L51:
    push qword [rbp-8]
    lea rax, [jlso_09572219a2f3c179dcd4]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L53
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getJointSpeed_0 ; jsig I>I
    add rsp, 8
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
    call f_jr_fretp ; jsig II>I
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
.L55:
.L54:
    push qword [rbp-8]
    lea rax, [jlso_35814fb30170030c38e7]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L56
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getJointTranslation_0 ; jsig I>I
    add rsp, 8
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L57
.L56:
    cmp qword [g_jexc], 0
    je .L58
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L58:
.L57:
    push qword [rbp-8]
    lea rax, [jlso_13b372e6b3da41583482]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L59
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getReferenceAngle_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_toDegrees_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L60
.L59:
    cmp qword [g_jexc], 0
    je .L61
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L61:
.L60:
    push qword [rbp-8]
    lea rax, [jlso_f0ec12ccd8e96796e56e]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L62
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getLowerLimit_0 ; jsig I>I
    add rsp, 8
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L63
.L62:
    cmp qword [g_jexc], 0
    je .L64
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L64:
.L63:
    push qword [rbp-8]
    lea rax, [jlso_db7eea5352ee9fec2db9]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L65
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getUpperLimit_0 ; jsig I>I
    add rsp, 8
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
    call f_jr_fretp ; jsig II>I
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
.L67:
.L66:
    push qword [rbp-8]
    lea rax, [jlso_017ab358b2e886ab6043]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L68
    push qword [rbp-8]
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jm_getMotorForce_1__hD ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L69
.L68:
    cmp qword [g_jexc], 0
    je .L70
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L70:
.L69:
    push qword [rbp-8]
    lea rax, [jlso_dcbf3ff464b3aa308e79]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L71
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getMotorSpeed_0 ; jsig I>I
    add rsp, 8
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L72
.L71:
    cmp qword [g_jexc], 0
    je .L73
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L73:
.L72:
    push qword [rbp-8]
    lea rax, [jlso_b845b9a513bcafeb58f6]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L74
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getMaxMotorForce_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L75
.L74:
    cmp qword [g_jexc], 0
    je .L76
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L76:
.L75:
    push qword [rbp-8]
    lea rax, [jlso_69409c25d5d8962a2c18]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L77
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_isMotorEnabled_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L78
    mov rax, 1
    jmp .L79
.L78:
    xor eax, eax
.L79:
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L80
.L77:
    cmp qword [g_jexc], 0
    je .L81
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L81:
.L80:
    push qword [rbp-8]
    lea rax, [jlso_7aafe71113f02a63fc53]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L82
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_isLimitEnabled_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L83
    mov rax, 1
    jmp .L84
.L83:
    xor eax, eax
.L84:
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L85
.L82:
    cmp qword [g_jexc], 0
    je .L86
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L86:
.L85:
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L48:
    push qword [rbp-24]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_PulleyJoint
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L87
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-24]
    call f_jcast_PulleyJoint ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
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
    push qword [rbp-8]
    lea rax, [jlso_1af02e725070c3cc3b5f]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L89
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getLengthA_0 ; jsig I>I
    add rsp, 8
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
    call f_jr_fretp ; jsig II>I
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
.L91:
.L90:
    push qword [rbp-8]
    lea rax, [jlso_9da826c5560083dc3454]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L92
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getLengthB_0 ; jsig I>I
    add rsp, 8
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L93
.L92:
    cmp qword [g_jexc], 0
    je .L94
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L94:
.L93:
    push qword [rbp-8]
    lea rax, [jlso_06d1f134b851d48b99a8]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L95
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getGroundAnchorA_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_x ; jsig I>I
    add rsp, 8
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L96
.L95:
    cmp qword [g_jexc], 0
    je .L97
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L97:
.L96:
    push qword [rbp-8]
    lea rax, [jlso_e6bdb7953f6ecb36d68f]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L98
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getGroundAnchorA_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_y ; jsig I>I
    add rsp, 8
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L99
.L98:
    cmp qword [g_jexc], 0
    je .L100
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L100:
.L99:
    push qword [rbp-8]
    lea rax, [jlso_597caeb5f8cfbf36cf64]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L101
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getGroundAnchorB_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_x ; jsig I>I
    add rsp, 8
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L102
.L101:
    cmp qword [g_jexc], 0
    je .L103
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L103:
.L102:
    push qword [rbp-8]
    lea rax, [jlso_d85932d2314a50bd0525]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L104
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getGroundAnchorB_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_y ; jsig I>I
    add rsp, 8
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L105
.L104:
    cmp qword [g_jexc], 0
    je .L106
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L106:
.L105:
    push qword [rbp-8]
    lea rax, [jlso_46cf8178c9252fb87a49]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L107
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getRatio_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L108
.L107:
    cmp qword [g_jexc], 0
    je .L109
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L109:
.L108:
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L87:
    push qword [rbp-24]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GearJoint
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L110
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-24]
    call f_jcast_GearJoint ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L111
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L111:
    push qword [rbp-8]
    lea rax, [jlso_e51488d3d5b09df427c1]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L112
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getRatio_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L113
.L112:
    cmp qword [g_jexc], 0
    je .L114
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L114:
.L113:
    push qword [rbp-8]
    lea rax, [jlso_3fb738e337b9edfd91d5]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L115
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp-64]
    call f_jm_getJoint1_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPhysicsJointSettings__s_id_2__hOU ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L116
.L115:
    cmp qword [g_jexc], 0
    je .L117
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L117:
.L116:
    push qword [rbp-8]
    lea rax, [jlso_5dd462227472e481f093]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L118
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp-64]
    call f_jm_getJoint2_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPhysicsJointSettings__s_id_2__hOU ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L119
.L118:
    cmp qword [g_jexc], 0
    je .L120
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L120:
.L119:
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L110:
    push qword [rbp-24]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_MouseJoint
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L121
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-24]
    call f_jcast_MouseJoint ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L122
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L122:
    push qword [rbp-8]
    lea rax, [jlso_3a5b9e57d3bfd4274b52]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L123
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getTarget_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_x ; jsig I>I
    add rsp, 8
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L124
.L123:
    cmp qword [g_jexc], 0
    je .L125
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L125:
.L124:
    push qword [rbp-8]
    lea rax, [jlso_898cdf5c628ae2337623]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L126
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getTarget_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jgetf_y ; jsig I>I
    add rsp, 8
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L127
.L126:
    cmp qword [g_jexc], 0
    je .L128
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L128:
.L127:
    push qword [rbp-8]
    lea rax, [jlso_0b053f3af236dbd95c66]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L129
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getMaxForce_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L130
.L129:
    cmp qword [g_jexc], 0
    je .L131
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L131:
.L130:
    push qword [rbp-8]
    lea rax, [jlso_edd98efd11f9ba50b983]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L132
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getFrequency_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L133
.L132:
    cmp qword [g_jexc], 0
    je .L134
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L134:
.L133:
    push qword [rbp-8]
    lea rax, [jlso_1fb7b7dce12b37533487]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L135
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getDampingRatio_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L136
.L135:
    cmp qword [g_jexc], 0
    je .L137
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L137:
.L136:
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L121:
    push qword [rbp-24]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_WheelJoint
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L138
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-24]
    call f_jcast_WheelJoint ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L139
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L139:
    push qword [rbp-8]
    lea rax, [jlso_63eca63916866abab147]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L140
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getLocalAxisA_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDPhysicsJointSettings__s_axisAngle_1__hU ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L141
.L140:
    cmp qword [g_jexc], 0
    je .L142
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L142:
.L141:
    push qword [rbp-8]
    lea rax, [jlso_6adea18e1043d7498da8]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L143
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getJointTranslation_0 ; jsig I>I
    add rsp, 8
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L144
.L143:
    cmp qword [g_jexc], 0
    je .L145
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L145:
.L144:
    push qword [rbp-8]
    lea rax, [jlso_2c44cb88729d8347d8e1]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L146
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getJointSpeed_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_toDegrees_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L147
.L146:
    cmp qword [g_jexc], 0
    je .L148
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L148:
.L147:
    push qword [rbp-8]
    lea rax, [jlso_e421d38e0b85b86c5769]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L149
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getMaxMotorTorque_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L150
.L149:
    cmp qword [g_jexc], 0
    je .L151
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L151:
.L150:
    push qword [rbp-8]
    lea rax, [jlso_6212d4705564a775be22]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L152
    push qword [rbp-8]
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jm_getMotorTorque_1__hD ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L153
.L152:
    cmp qword [g_jexc], 0
    je .L154
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L154:
.L153:
    push qword [rbp-8]
    lea rax, [jlso_7172451f6ea3663cd5f9]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L155
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getMotorSpeed_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_toDegrees_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L156
.L155:
    cmp qword [g_jexc], 0
    je .L157
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L157:
.L156:
    push qword [rbp-8]
    lea rax, [jlso_1a80d2d3b4971ee8901c]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L158
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getSpringFrequencyHz_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L159
.L158:
    cmp qword [g_jexc], 0
    je .L160
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L160:
.L159:
    push qword [rbp-8]
    lea rax, [jlso_b03de9d7f56b7e6f829f]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L161
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getSpringDampingRatio_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L162
.L161:
    cmp qword [g_jexc], 0
    je .L163
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L163:
.L162:
    push qword [rbp-8]
    lea rax, [jlso_06eb1b991fc0c73bcdb1]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L164
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_isMotorEnabled_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L165
    mov rax, 1
    jmp .L166
.L165:
    xor eax, eax
.L166:
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L167
.L164:
    cmp qword [g_jexc], 0
    je .L168
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L168:
.L167:
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L138:
    push qword [rbp-24]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_FrictionJoint
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L169
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-24]
    call f_jcast_FrictionJoint ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L170
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L170:
    push qword [rbp-8]
    lea rax, [jlso_1a32808a73c016216110]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L171
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getMaxForce_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L172
.L171:
    cmp qword [g_jexc], 0
    je .L173
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L173:
.L172:
    push qword [rbp-8]
    lea rax, [jlso_6a5993ac7c7883d8ae00]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L174
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getMaxTorque_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L175
.L174:
    cmp qword [g_jexc], 0
    je .L176
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L176:
.L175:
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L169:
    push qword [rbp-24]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_RopeJoint
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L177
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-24]
    call f_jcast_RopeJoint ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L178
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L178:
    push qword [rbp-8]
    lea rax, [jlso_ff73019974f05e2f5773]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L179
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getMaxLength_0 ; jsig I>I
    add rsp, 8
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
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L180
.L179:
    cmp qword [g_jexc], 0
    je .L181
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L181:
.L180:
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L177:
    push qword [rbp-24]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_WeldJoint
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L182
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-24]
    call f_jcast_WeldJoint ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L183
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L183:
    push qword [rbp-8]
    lea rax, [jlso_d8e3905254a2e196a110]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L184
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getReferenceAngle_0 ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_toDegrees_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L185
.L184:
    cmp qword [g_jexc], 0
    je .L186
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L186:
.L185:
    push qword [rbp-8]
    lea rax, [jlso_2e4902f87d96330c2630]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L187
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getFrequency_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L188
.L187:
    cmp qword [g_jexc], 0
    je .L189
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L189:
.L188:
    push qword [rbp-8]
    lea rax, [jlso_a60898370a9a3445a994]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L190
    push qword [rbp-8]
    push qword [rbp-64]
    call f_jm_getDampingRatio_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L191
.L190:
    cmp qword [g_jexc], 0
    je .L192
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L192:
.L191:
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L182:
    push qword [rbp-8]
    xor eax, eax
    cvtsi2sd xmm0, rax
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
; jstr 05ad6b42b3de676a5ce4 19 68 105 115 116 97 110 99 101 74 111 105 110 116 76 101 110 103 116 104
; jstr 4a9687924010d45e3a70 22 68 105 115 116 97 110 99 101 74 111 105 110 116 70 114 101 113 117 101 110 99 121
; jstr 88fddc5d4cc9adedf7c3 25 68 105 115 116 97 110 99 101 74 111 105 110 116 68 97 109 112 105 110 103 82 97 116 105 111
; jstr b3af222f181467d3aae3 27 82 101 118 111 108 117 116 101 74 111 105 110 116 77 97 120 77 111 116 111 114 84 111 114 113 117 101
; jstr 1be5fcd6d7eabf907d6c 23 82 101 118 111 108 117 116 101 74 111 105 110 116 77 111 116 111 114 83 112 101 101 100
; jstr b845b9a513bcafeb58f6 27 80 114 105 115 109 97 116 105 99 74 111 105 110 116 77 97 120 77 111 116 111 114 70 111 114 99 101
; jstr dcbf3ff464b3aa308e79 24 80 114 105 115 109 97 116 105 99 74 111 105 110 116 77 111 116 111 114 83 112 101 101 100
; jstr edd98efd11f9ba50b983 19 77 111 117 115 101 74 111 105 110 116 70 114 101 113 117 101 110 99 121
; jstr 1fb7b7dce12b37533487 22 77 111 117 115 101 74 111 105 110 116 68 97 109 112 105 110 103 82 97 116 105 111
; jstr 0b053f3af236dbd95c66 18 77 111 117 115 101 74 111 105 110 116 77 97 120 70 111 114 99 101
; jstr 1a80d2d3b4971ee8901c 19 87 104 101 101 108 74 111 105 110 116 70 114 101 113 117 101 110 99 121
; jstr b03de9d7f56b7e6f829f 22 87 104 101 101 108 74 111 105 110 116 68 97 109 112 105 110 103 82 97 116 105 111
; jstr e421d38e0b85b86c5769 24 87 104 101 101 108 74 111 105 110 116 77 97 120 77 111 116 111 114 84 111 114 113 117 101
; jstr 7172451f6ea3663cd5f9 20 87 104 101 101 108 74 111 105 110 116 77 111 116 111 114 83 112 101 101 100
; jstr 2e4902f87d96330c2630 18 87 101 108 100 74 111 105 110 116 70 114 101 113 117 101 110 99 121
; jstr a60898370a9a3445a994 21 87 101 108 100 74 111 105 110 116 68 97 109 112 105 110 103 82 97 116 105 111
; jstr 6a5993ac7c7883d8ae00 22 70 114 105 99 116 105 111 110 74 111 105 110 116 77 97 120 84 111 114 113 117 101
; jstr 1a32808a73c016216110 21 70 114 105 99 116 105 111 110 74 111 105 110 116 77 97 120 70 111 114 99 101
; jstr e51488d3d5b09df427c1 14 71 101 97 114 74 111 105 110 116 82 97 116 105 111
; jstr ff73019974f05e2f5773 18 82 111 112 101 74 111 105 110 116 77 97 120 76 101 110 103 116 104
f_GDPhysicsJointSettings__s_update_4__pOSDD: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 64
    call f_GDPhysicsJointSettings__clinit ; jsig >I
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
    push qword [rbp-32]
    call f_Double__s_isNaN_1__hD ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L4
    push qword [rbp-32]
    call f_Double__s_isInfinite_1__hD ; jsig I>I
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
    mov rax, [rbp-32]
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-48], rax
    push qword [rbp-16]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_DistanceJoint
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-16]
    call f_jcast_DistanceJoint ; jsig I>I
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
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_05ad6b42b3de676a5ce4]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L10
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L10
    mov eax, 1
    jmp .L11
.L10:
    xor eax, eax
.L11:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L9
    push qword [rbp-64]
    mov rax, [rbp-48]
    mov rcx, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jm_setLength_1__hD ; jsig II>I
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
    jmp .L13
.L9:
    cmp qword [g_jexc], 0
    je .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L15
.L14:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_4a9687924010d45e3a70]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L17
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L17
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
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jm_setFrequency_1__hD ; jsig II>I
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
    jmp .L20
.L16:
    cmp qword [g_jexc], 0
    je .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L22
.L21:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_88fddc5d4cc9adedf7c3]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L24
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L24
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
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jm_setDampingRatio_1__hD ; jsig II>I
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
    jmp .L27
.L23:
    cmp qword [g_jexc], 0
    je .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L28:
.L27:
.L22:
.L20:
.L15:
.L13:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L29
.L7:
    push qword [rbp-16]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_RevoluteJoint
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L30
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-16]
    call f_jcast_RevoluteJoint ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L31:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_b3af222f181467d3aae3]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L33
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L33
    mov eax, 1
    jmp .L34
.L33:
    xor eax, eax
.L34:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L32
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jm_setMaxMotorTorque_1__hD ; jsig II>I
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
    jmp .L36
.L32:
    cmp qword [g_jexc], 0
    je .L37
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L38
.L37:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_1be5fcd6d7eabf907d6c]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L39
    push qword [rbp-64]
    push qword [rbp-32]
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jm_setMotorSpeed_1__hD ; jsig II>I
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
    jmp .L41
.L39:
    cmp qword [g_jexc], 0
    je .L42
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L42:
.L41:
.L38:
.L36:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L43
.L30:
    push qword [rbp-16]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_PrismaticJoint
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L44
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-16]
    call f_jcast_PrismaticJoint ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_b845b9a513bcafeb58f6]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L47
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L47
    mov eax, 1
    jmp .L48
.L47:
    xor eax, eax
.L48:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L46
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jm_setMaxMotorForce_1__hD ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L49
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L49:
    jmp .L50
.L46:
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
    push qword [rbp-24]
    lea rax, [jlso_dcbf3ff464b3aa308e79]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L53
    push qword [rbp-64]
    mov rax, [rbp-48]
    mov rcx, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jm_setMotorSpeed_1__hD ; jsig II>I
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
    jmp .L55
.L53:
    cmp qword [g_jexc], 0
    je .L56
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L56:
.L55:
.L52:
.L50:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L57
.L44:
    push qword [rbp-16]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_MouseJoint
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L58
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-16]
    call f_jcast_MouseJoint ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_edd98efd11f9ba50b983]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L61
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L61
    mov eax, 1
    jmp .L62
.L61:
    xor eax, eax
.L62:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L60
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jm_setFrequency_1__hD ; jsig II>I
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
    jmp .L64
.L60:
    cmp qword [g_jexc], 0
    je .L65
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L66
.L65:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_1fb7b7dce12b37533487]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L68
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L68
    mov eax, 1
    jmp .L69
.L68:
    xor eax, eax
.L69:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L67
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jm_setDampingRatio_1__hD ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L70
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L70:
    jmp .L71
.L67:
    cmp qword [g_jexc], 0
    je .L72
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L73
.L72:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_0b053f3af236dbd95c66]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L75
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L75
    mov eax, 1
    jmp .L76
.L75:
    xor eax, eax
.L76:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L74
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jm_setMaxForce_1__hD ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L77
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L77:
    jmp .L78
.L74:
    cmp qword [g_jexc], 0
    je .L79
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L79:
.L78:
.L73:
.L71:
.L66:
.L64:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L80
.L58:
    push qword [rbp-16]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_WheelJoint
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L81
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-16]
    call f_jcast_WheelJoint ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_1a80d2d3b4971ee8901c]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L84
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L84
    mov eax, 1
    jmp .L85
.L84:
    xor eax, eax
.L85:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L83
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jm_setSpringFrequencyHz_1__hD ; jsig II>I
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
    jmp .L87
.L83:
    cmp qword [g_jexc], 0
    je .L88
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L89
.L88:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_b03de9d7f56b7e6f829f]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L91
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L91
    mov eax, 1
    jmp .L92
.L91:
    xor eax, eax
.L92:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L90
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jm_setSpringDampingRatio_1__hD ; jsig II>I
    add rsp, 16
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
    jmp .L94
.L90:
    cmp qword [g_jexc], 0
    je .L95
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L96
.L95:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_e421d38e0b85b86c5769]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L98
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L98
    mov eax, 1
    jmp .L99
.L98:
    xor eax, eax
.L99:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L97
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jm_setMaxMotorTorque_1__hD ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L100
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L100:
    jmp .L101
.L97:
    cmp qword [g_jexc], 0
    je .L102
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L103
.L102:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_7172451f6ea3663cd5f9]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L104
    push qword [rbp-64]
    push qword [rbp-32]
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jm_setMotorSpeed_1__hD ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L105
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L105:
    jmp .L106
.L104:
    cmp qword [g_jexc], 0
    je .L107
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L107:
.L106:
.L103:
.L101:
.L96:
.L94:
.L89:
.L87:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L108
.L81:
    push qword [rbp-16]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_WeldJoint
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L109
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-16]
    call f_jcast_WeldJoint ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L110
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L110:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_2e4902f87d96330c2630]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L112
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L112
    mov eax, 1
    jmp .L113
.L112:
    xor eax, eax
.L113:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L111
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jm_setFrequency_1__hD ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L114
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L114:
    jmp .L115
.L111:
    cmp qword [g_jexc], 0
    je .L116
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L117
.L116:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_a60898370a9a3445a994]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L119
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L119
    mov eax, 1
    jmp .L120
.L119:
    xor eax, eax
.L120:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L118
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jm_setDampingRatio_1__hD ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L121
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L121:
    jmp .L122
.L118:
    cmp qword [g_jexc], 0
    je .L123
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L123:
.L122:
.L117:
.L115:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L124
.L109:
    push qword [rbp-16]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_FrictionJoint
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L125
    call f_jr_lmark ; jsig >I
    mov [rbp-56], rax
    push qword [rbp-16]
    call f_jcast_FrictionJoint ; jsig I>I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I>I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L126
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L126:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_6a5993ac7c7883d8ae00]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L128
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L128
    mov eax, 1
    jmp .L129
.L128:
    xor eax, eax
.L129:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L127
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jm_setMaxTorque_1__hD ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L130
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L130:
    jmp .L131
.L127:
    cmp qword [g_jexc], 0
    je .L132
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L133
.L132:
    push qword [rbp-8]
    push qword [rbp-24]
    lea rax, [jlso_1a32808a73c016216110]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L135
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L135
    mov eax, 1
    jmp .L136
.L135:
    xor eax, eax
.L136:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L134
    push qword [rbp-64]
    push qword [rbp-48]
    call f_jm_setMaxForce_1__hD ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L137
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L137:
    jmp .L138
.L134:
    cmp qword [g_jexc], 0
    je .L139
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L139:
.L138:
.L133:
.L131:
    push qword [rbp-56]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L140
.L125:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_GearJoint
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L142
    push qword [rbp-24]
    lea rax, [jlso_e51488d3d5b09df427c1]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L142
    mov eax, 1
    jmp .L143
.L142:
    xor eax, eax
.L143:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L141
    push qword [rbp-16]
    call f_jcast_GearJoint ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_setRatio_1__hD ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L144
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L144:
    jmp .L145
.L141:
    cmp qword [g_jexc], 0
    je .L146
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L147
.L146:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jclass ; jsig I>I
    add rsp, 8
    push rax
    push jcid_RopeJoint
    call f_jisa ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L149
    push qword [rbp-24]
    lea rax, [jlso_ff73019974f05e2f5773]
    shr rax, 3
    push rax
    call f_jm_equals_1__hS ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L149
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-48]
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jbe .L149
    mov eax, 1
    jmp .L150
.L149:
    xor eax, eax
.L150:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L148
    push qword [rbp-16]
    call f_jcast_RopeJoint ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-48]
    mov rcx, [rbp-40]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jm_setMaxLength_1__hD ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L151
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L151:
    jmp .L152
.L148:
    cmp qword [g_jexc], 0
    je .L153
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L153:
.L152:
.L147:
.L145:
.L140:
.L124:
.L108:
.L80:
.L57:
.L43:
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

