; Generated Code Do Not Modify
; jpackage org.allbinary.game.layer

; jclass GDParticleEmitter extends Object
; jfield GDParticleEmitter particles random count remaining credit flow autoDestroy radius angle arc force forceRange lifetime lifeRange gravityX gravityY start end additive line width height initialSize sizeChange texture textureWidth textureHeight pixels disk minSpin spinRange
; jreflect GDParticleEmitter particles:18:GDParticleEmitter_Particle[] random:18:Random count:2:int remaining:2:int credit:2:double flow:18:double autoDestroy:18:boolean radius:18:double angle:18:double arc:18:double force:18:double forceRange:18:double lifetime:18:double lifeRange:18:double gravityX:18:double gravityY:18:double start:18:int[] end:18:int[] additive:18:boolean line:18:boolean width:18:double height:18:double initialSize:18:double sizeChange:18:double texture:2:int[] textureWidth:2:int textureHeight:2:int pixels:2:int[] disk:2:boolean minSpin:2:double spinRange:2:double
; jprim GDParticleEmitter count remaining credit flow autoDestroy radius angle arc force forceRange lifetime lifeRange gravityX gravityY additive line width height initialSize sizeChange textureWidth textureHeight disk minSpin spinRange
; jfref GDParticleEmitter particles:GDParticleEmitter_Particle[] random:Random start:int[] end:int[] texture:int[] pixels:int[]
section .data
g_GDParticleEmitter__sinit: dq 0
section .text
f_GDParticleEmitter__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDParticleEmitter__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDParticleEmitter__sinit], 1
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
f_GDParticleEmitter__initFields: ; jsig I>I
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
    push qword [rbp+16]
    call f_Random__new_0 ; jsig >I
    push rax
    call f_GDParticleEmitter__uset_random ; jsig II>I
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
    push 1
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    mov [rbp-16], rax
    mov rax, -1
    mov rcx, [rbp-16]
    mov rcx, [rcx*8+8]
    mov [rcx*8+0], rax
    mov rax, [rbp-16]
    push rax
    call f_GDParticleEmitter__uset_texture ; jsig II>I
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
    push 1
    call f_GDParticleEmitter__uset_textureWidth ; jsig II>I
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
    push 1
    call f_GDParticleEmitter__uset_textureHeight ; jsig II>I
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
    push 0
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDParticleEmitter__uset_pixels ; jsig II>I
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
f_GDParticleEmitter__init_22: ; jsig IIIIIIIIIIIIIIIIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 200
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    mov rax, [rbp+184]
    mov [rbp-16], rax
    mov rax, [rbp+176]
    mov [rbp-24], rax
    mov rax, [rbp+168]
    mov [rbp-32], rax
    mov rax, [rbp+160]
    mov [rbp-40], rax
    mov rax, [rbp+152]
    mov [rbp-48], rax
    mov rax, [rbp+144]
    mov [rbp-56], rax
    mov rax, [rbp+136]
    mov [rbp-64], rax
    mov rax, [rbp+128]
    mov [rbp-72], rax
    mov rax, [rbp+120]
    mov [rbp-80], rax
    mov rax, [rbp+112]
    mov [rbp-88], rax
    mov rax, [rbp+104]
    mov [rbp-96], rax
    mov rax, [rbp+96]
    mov [rbp-104], rax
    mov rax, [rbp+88]
    mov [rbp-112], rax
    mov rax, [rbp+80]
    mov [rbp-120], rax
    mov rax, [rbp+72]
    mov [rbp-128], rax
    mov rax, [rbp+64]
    mov [rbp-136], rax
    mov rax, [rbp+56]
    mov [rbp-144], rax
    mov rax, [rbp+48]
    mov [rbp-152], rax
    mov rax, [rbp+40]
    mov [rbp-160], rax
    mov rax, [rbp+32]
    mov [rbp-168], rax
    mov rax, [rbp+24]
    mov [rbp-176], rax
    mov rax, [rbp+16]
    mov [rbp-184], rax
    push qword [rbp+192]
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
    push qword [rbp+192]
    call f_GDParticleEmitter__initFields ; jsig I>I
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
    push qword [rbp+192]
    push 1
    push qword [rbp-16]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_newArrayR ; jsig I>I
    add rsp, 8
    push rax
    call f_GDParticleEmitter__uset_particles ; jsig II>I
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
    push qword [rbp+192]
    push qword [rbp-32]
    call f_GDParticleEmitter__uset_flow ; jsig II>I
    add rsp, 16
    push qword [rbp+192]
    push qword [rbp-40]
    call f_GDParticleEmitter__uset_autoDestroy ; jsig II>I
    add rsp, 16
    push qword [rbp+192]
    push qword [rbp-48]
    call f_GDParticleEmitter__uset_radius ; jsig II>I
    add rsp, 16
    push qword [rbp+192]
    push qword [rbp-56]
    call f_GDParticleEmitter__uset_angle ; jsig II>I
    add rsp, 16
    push qword [rbp+192]
    mov rax, [rbp-64]
    mov rcx, [rbp-56]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDParticleEmitter__uset_arc ; jsig II>I
    add rsp, 16
    push qword [rbp+192]
    push qword [rbp-72]
    call f_GDParticleEmitter__uset_force ; jsig II>I
    add rsp, 16
    push qword [rbp+192]
    mov rax, [rbp-80]
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDParticleEmitter__uset_forceRange ; jsig II>I
    add rsp, 16
    push qword [rbp+192]
    push qword [rbp-88]
    call f_GDParticleEmitter__uset_lifetime ; jsig II>I
    add rsp, 16
    push qword [rbp+192]
    mov rax, [rbp-96]
    mov rcx, [rbp-88]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDParticleEmitter__uset_lifeRange ; jsig II>I
    add rsp, 16
    push qword [rbp+192]
    push qword [rbp-104]
    call f_GDParticleEmitter__uset_gravityX ; jsig II>I
    add rsp, 16
    push qword [rbp+192]
    push qword [rbp-112]
    call f_GDParticleEmitter__uset_gravityY ; jsig II>I
    add rsp, 16
    push qword [rbp+192]
    push qword [rbp-120]
    call f_GDParticleEmitter__uset_start ; jsig II>I
    add rsp, 16
    push qword [rbp+192]
    push qword [rbp-128]
    call f_GDParticleEmitter__uset_end ; jsig II>I
    add rsp, 16
    push qword [rbp+192]
    push qword [rbp-136]
    call f_GDParticleEmitter__uset_additive ; jsig II>I
    add rsp, 16
    push qword [rbp+192]
    push qword [rbp-144]
    call f_GDParticleEmitter__uset_line ; jsig II>I
    add rsp, 16
    push qword [rbp+192]
    push qword [rbp-152]
    call f_GDParticleEmitter__uset_width ; jsig II>I
    add rsp, 16
    push qword [rbp+192]
    push qword [rbp-160]
    call f_GDParticleEmitter__uset_height ; jsig II>I
    add rsp, 16
    push qword [rbp+192]
    mov rax, 4576918229304087675 ; 0.01
    mov rcx, rax
    mov rax, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDParticleEmitter__uset_initialSize ; jsig II>I
    add rsp, 16
    push qword [rbp+192]
    mov rax, [rbp-176]
    mov rcx, [rbp-168]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 4576918229304087675 ; 0.01
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDParticleEmitter__uset_sizeChange ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    cmp qword [rbp-144], 0
    jnz .L5
    push qword [rbp-184]
    call f_jm_isEmpty_0 ; jsig I>I
    add rsp, 8
    test rax, rax
    jnz .L5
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
    call f_jr_lmark ; jsig >I
    mov [rbp-192], rax
    push qword [rbp-184]
    call f_GDWorldImage__s_load_1__hS__xString ; jsig I>I
    add rsp, 8
    mov [rbp-200], rax
    push qword [rbp-200]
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
    push qword [rbp+192]
    push qword [rbp-200]
    call f_jm_getWidth_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDParticleEmitter__uset_textureWidth ; jsig II>I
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
    push qword [rbp+192]
    push qword [rbp-200]
    call f_jm_getHeight_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDParticleEmitter__uset_textureHeight ; jsig II>I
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
    push qword [rbp+192]
    push qword [rbp+192]
    call f_GDParticleEmitter__uget_textureWidth ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+192]
    call f_GDParticleEmitter__uget_textureHeight ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDParticleEmitter__uset_texture ; jsig II>I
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
    push qword [rbp-200]
    push qword [rbp+192]
    call f_GDParticleEmitter__uget_texture ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp+192]
    call f_GDParticleEmitter__uget_textureWidth ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push 0
    push qword [rbp+192]
    call f_GDParticleEmitter__uget_textureWidth ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+192]
    call f_GDParticleEmitter__uget_textureHeight ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_getRGB_7__hAIIIIII__xintA_int_int_int_int_int_int ; jsig IIIIIIII>I
    add rsp, 64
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
    push qword [rbp-192]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L12
.L4:
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
.L12:
    push qword [rbp+192]
    push qword [rbp-24]
    call f_GDParticleEmitter__uset_remaining ; jsig II>I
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
f_GDParticleEmitter__new_22: ; jsig IIIIIIIIIIIIIIIIIIIIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDParticleEmitter__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDParticleEmitter
    push jsize_GDParticleEmitter
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+184]
    push qword [rbp+176]
    push qword [rbp+168]
    push qword [rbp+160]
    push qword [rbp+152]
    push qword [rbp+144]
    push qword [rbp+136]
    push qword [rbp+128]
    push qword [rbp+120]
    push qword [rbp+112]
    push qword [rbp+104]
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
    call f_GDParticleEmitter__init_22 ; jsig IIIIIIIIIIIIIIIIIIIIIII>I
    add rsp, 184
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
f_GDParticleEmitter__m_configureRendering_3__pZDD: ; jsig IIII>I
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
    push qword [rbp-16]
    call f_GDParticleEmitter__uset_disk ; jsig II>I
    add rsp, 16
    push qword [rbp+40]
    push qword [rbp-24]
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDParticleEmitter__uset_minSpin ; jsig II>I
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
    push qword [rbp+40]
    mov rax, [rbp-32]
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_GDParticleEmitter__uset_spinRange ; jsig II>I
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
f_GDParticleEmitter__m_size_0: ; jsig I>I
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
    call f_GDParticleEmitter__uget_count ; jsig I>I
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
f_GDParticleEmitter__m_emit_0: ; jsig I>I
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
    call f_GDParticleEmitter__uget_particles ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDParticleEmitter__uget_count ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+16]
    call f_GDParticleEmitter__uget_particles ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDParticleEmitter__uget_count ; jsig I>I
    add rsp, 8
    push rax
    call f_GDParticleEmitter_Particle__new_0 ; jsig >I
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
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
    push qword [rbp+16]
    call f_GDParticleEmitter__uget_particles ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDParticleEmitter__uget_count ; jsig I>I
    add rsp, 8
    add rax, 1
    movsxd rax, eax
    push rax
    call f_GDParticleEmitter__uset_count ; jsig II>I
    add rsp, 16
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GDParticleEmitter__uget_angle ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDParticleEmitter__uget_arc ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDParticleEmitter__uget_random ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_nextDouble_0 ; jsig I>I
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
    call f_Math__s_toRadians_1 ; jsig I>I
    add rsp, 8
    mov [rbp-24], rax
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
    call f_GDParticleEmitter__uget_force ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDParticleEmitter__uget_forceRange ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDParticleEmitter__uget_random ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_nextDouble_0 ; jsig I>I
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
    mov [rbp-32], rax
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
    call f_GDParticleEmitter__uget_radius ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDParticleEmitter__uget_random ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_nextDouble_0 ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_sqrt_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-40], rax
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
    call f_GDParticleEmitter__uget_random ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_nextDouble_0 ; jsig I>I
    add rsp, 8
    push rax
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__sget_PI ; jsig >I
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-48], rax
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
    push qword [rbp-16]
    mov rax, [rbp-40]
    push rax
    push qword [rbp-48]
    call f_Math__s_cos_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_x__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig II>I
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
    push qword [rbp-16]
    mov rax, [rbp-40]
    push rax
    push qword [rbp-48]
    call f_Math__s_sin_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_y__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig II>I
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
    push qword [rbp-16]
    mov rax, [rbp-32]
    push rax
    push qword [rbp-24]
    call f_Math__s_cos_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_vx__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig II>I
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
    push qword [rbp-16]
    mov rax, [rbp-32]
    push rax
    push qword [rbp-24]
    call f_Math__s_sin_1 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_vy__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig II>I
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
    push qword [rbp-16]
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_jsetf_age__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig II>I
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
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GDParticleEmitter__uget_minSpin ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDParticleEmitter__uget_spinRange ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDParticleEmitter__uget_random ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_nextDouble_0 ; jsig I>I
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
    call f_jsetf_spin__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig II>I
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
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jsetf_bearing__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig II>I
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
    push qword [rbp-16]
    mov rax, 4562254508917369340 ; 0.001
    push rax
    push qword [rbp+16]
    call f_GDParticleEmitter__uget_lifetime ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDParticleEmitter__uget_lifeRange ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDParticleEmitter__uget_random ; jsig I>I
    add rsp, 8
    push rax
    call f_jm_nextDouble_0 ; jsig I>I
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
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jsetf_life__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDParticleEmitter__uget_remaining ; jsig I>I
    add rsp, 8
    test rax, rax
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L18
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDParticleEmitter__uget_remaining ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_GDParticleEmitter__uset_remaining ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
.L18:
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
f_GDParticleEmitter__m_step_1__pL: ; jsig II>I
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
    mov [rbp-24], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-32], rax
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_count ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    call f_jr_lmark ; jsig >I
    mov [rbp-48], rax
    mov rax, 1
    mov [rbp-56], rax
.L1:
    push qword [rbp-48]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-56], 0
    jnz .L3
    mov rax, [rbp-40]
    sub rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
.L3:
    mov qword [rbp-56], 0
    cmp qword [rbp-40], 0
    jge .L4
    jmp .L2
.L4:
    call f_jr_lmark ; jsig >I
    mov [rbp-64], rax
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_particles ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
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
    push qword [rbp-72]
    push qword [rbp-72]
    call f_jgetf_age__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jsetf_age__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig II>I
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
    push qword [rbp-8]
    push qword [rbp-72]
    call f_jgetf_age__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jgetf_life__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jb .L8
    mov eax, 1
    jmp .L9
.L8:
    xor eax, eax
.L9:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L7
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_particles ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-40]
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_particles ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_count ; jsig I>I
    add rsp, 8
    sub rax, 1
    movsxd rax, eax
    push rax
    call f_GDParticleEmitter__uset_count ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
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
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_particles ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_count ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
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
    jmp .L1
    jmp .L12
.L7:
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L13:
.L12:
    push qword [rbp-72]
    push qword [rbp-72]
    call f_jgetf_x__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jgetf_vx__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_gravityX ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 4602678819172646912 ; 0.5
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
    mov rcx, [rbp-24]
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
    call f_jsetf_x__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig II>I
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
    push qword [rbp-72]
    push qword [rbp-72]
    call f_jgetf_y__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jgetf_vy__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_gravityY ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, 4602678819172646912 ; 0.5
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
    mov rcx, [rbp-24]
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
    call f_jsetf_y__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig II>I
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
    push qword [rbp-72]
    push qword [rbp-72]
    call f_jgetf_vx__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_gravityX ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-24]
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
    call f_jsetf_vx__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig II>I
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
    push qword [rbp-72]
    push qword [rbp-72]
    call f_jgetf_vy__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_gravityY ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-24]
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
    call f_jsetf_vy__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig II>I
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
    push qword [rbp-64]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L1
.L2:
    push qword [rbp-32]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_credit ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_flow ; jsig I>I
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
    jbe .L18
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_particles ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    jmp .L19
.L18:
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_flow ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-24]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
.L19:
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDParticleEmitter__uset_credit ; jsig II>I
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
    call f_GDParticleEmitter__uget_credit ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_credit ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-32]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_GDParticleEmitter__uset_credit ; jsig II>I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    xor eax, eax
    mov [rbp-40], rax
    mov rax, 1
    mov [rbp-48], rax
.L21:
    cmp qword [rbp-48], 0
    jnz .L23
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
.L23:
    mov qword [rbp-48], 0
    push qword [rbp-8]
    mov rax, [rbp-40]
    cmp rax, [rbp-32]
    jge .L25
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_remaining ; jsig I>I
    add rsp, 8
    test rax, rax
    je .L25
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_count ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_particles ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L25
    mov eax, 1
    jmp .L26
.L25:
    xor eax, eax
.L26:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L24
    jmp .L22
.L24:
    push qword [rbp+24]
    call f_jm_emit_0__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter ; jsig I>I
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
    jmp .L21
.L22:
    cmp qword [g_jexc], 0
    je .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L28:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_autoDestroy ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L29
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_remaining ; jsig I>I
    add rsp, 8
    test rax, rax
    jne .L29
    push qword [rbp+24]
    call f_GDParticleEmitter__uget_count ; jsig I>I
    add rsp, 8
    test rax, rax
    jne .L29
    mov eax, 1
    jmp .L30
.L29:
    xor eax, eax
.L30:
    push rax
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDParticleEmitter__m_channel_2__pID: ; jsig III>I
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
    push 0
    push 255
    push qword [rbp+32]
    call f_GDParticleEmitter__uget_start ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    push qword [rbp+32]
    call f_GDParticleEmitter__uget_end ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp+32]
    call f_GDParticleEmitter__uget_start ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, [rbp-24]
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
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    push rax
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
f_GDParticleEmitter__m_blend_5__pIIIII: ; jsig IIIIII>I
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
    cmp qword [rbp-24], 0
    jne .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+56]
    call f_GDParticleEmitter__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II>I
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
    push qword [rbp+56]
    call f_GDParticleEmitter__uget_additive ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L3
    mov rax, 255
    jmp .L4
.L3:
    mov rax, 255
    sub rax, [rbp-24]
    movsxd rax, eax
.L4:
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push 255
    mov rax, [rbp-24]
    push rax
    push qword [rbp-56]
    push 24
    call f_jiushr ; jsig II>I
    add rsp, 16
    imul rax, [rbp-64]
    movsxd rax, eax
    push rax
    push 255
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-72], rax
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
    push 255
    mov rax, [rbp-32]
    imul rax, [rbp-24]
    movsxd rax, eax
    push rax
    push qword [rbp-56]
    push 16
    call f_jiushr ; jsig II>I
    add rsp, 16
    and rax, 255
    imul rax, [rbp-64]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push 255
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-80], rax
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
    push 255
    mov rax, [rbp-40]
    imul rax, [rbp-24]
    movsxd rax, eax
    push rax
    push qword [rbp-56]
    push 8
    call f_jiushr ; jsig II>I
    add rsp, 16
    and rax, 255
    imul rax, [rbp-64]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push 255
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-88], rax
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
    push 255
    mov rax, [rbp-48]
    imul rax, [rbp-24]
    movsxd rax, eax
    push rax
    mov rax, [rbp-56]
    and rax, 255
    imul rax, [rbp-64]
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push 255
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov [rbp-96], rax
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
    push qword [rbp+56]
    call f_GDParticleEmitter__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    push 24
    call f_jishl ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-80]
    push 16
    call f_jishl ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    push qword [rbp-88]
    push 8
    call f_jishl ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    or rax, rcx
    or rax, [rbp-96]
    push rax
    call f_jr_aset ; jsig III>I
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
f_GDParticleEmitter__m_paint_3__pOII__xGraphics_int_int: ; jsig IIII>I
    push rbp
    mov rbp, rsp
    sub rsp, 320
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
    call f_GDParticleEmitter__uget_count ; jsig I>I
    add rsp, 8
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
.L1:
    call f_Integer__sget_MAX_VALUE ; jsig >I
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
    call f_Integer__sget_MAX_VALUE ; jsig >I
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
    call f_Integer__sget_MIN_VALUE ; jsig >I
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
    call f_Integer__sget_MIN_VALUE ; jsig >I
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
    mov rax, 2
    push rax
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_width ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_initialSize ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_initialSize ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_sizeChange ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_jr_dmax ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_ceil_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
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
    call f_jr_lmark ; jsig >I
    mov [rbp-80], rax
    xor eax, eax
    mov [rbp-88], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L7:
    push qword [rbp-96]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-104], 0
    jnz .L9
    mov rax, [rbp-88]
    add rax, 1
    movsxd rax, eax
    mov [rbp-88], rax
.L9:
    mov qword [rbp-104], 0
    push qword [rbp-8]
    mov rax, [rbp-88]
    push rax
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_count ; jsig I>I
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
    call f_jr_lmark ; jsig >I
    mov [rbp-112], rax
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_particles ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-88]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I>I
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
    lea rax, [rbp-40]
    push rax
    push qword [rbp-40]
    push qword [rbp-120]
    call f_jgetf_x__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    sub rax, [rbp-72]
    movsxd rax, eax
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
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L12:
    lea rax, [rbp-56]
    push rax
    push qword [rbp-56]
    push qword [rbp-120]
    call f_jgetf_x__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    add rax, [rbp-72]
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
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
    lea rax, [rbp-48]
    push rax
    push qword [rbp-48]
    push qword [rbp-120]
    call f_jgetf_y__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    sub rax, [rbp-72]
    movsxd rax, eax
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
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L14:
    lea rax, [rbp-64]
    push rax
    push qword [rbp-64]
    push qword [rbp-120]
    call f_jgetf_y__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    add rax, [rbp-72]
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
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
    push qword [rbp-112]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L7
.L8:
    push qword [rbp-80]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    lea rax, [rbp-40]
    push rax
    push qword [rbp-40]
    push qword [rbp-16]
    call f_jm_getClipX_0 ; jsig I>I
    add rsp, 8
    sub rax, [rbp-24]
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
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
    lea rax, [rbp-48]
    push rax
    push qword [rbp-48]
    push qword [rbp-16]
    call f_jm_getClipY_0 ; jsig I>I
    add rsp, 8
    sub rax, [rbp-32]
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    push rax
    call f_jasg ; jsig II>I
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
    lea rax, [rbp-56]
    push rax
    push qword [rbp-56]
    push qword [rbp-16]
    call f_jm_getClipX_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getClipWidth_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    sub rax, [rbp-24]
    movsxd rax, eax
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
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L18:
    lea rax, [rbp-64]
    push rax
    push qword [rbp-64]
    push qword [rbp-16]
    call f_jm_getClipY_0 ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getClipHeight_0 ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    sub rax, [rbp-32]
    movsxd rax, eax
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
    jz .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L19:
    mov rax, [rbp-56]
    sub rax, [rbp-40]
    movsxd rax, eax
    mov [rbp-80], rax
    mov rax, [rbp-64]
    sub rax, [rbp-48]
    movsxd rax, eax
    mov [rbp-88], rax
    cmp qword [rbp-80], 0
    jle .L21
    cmp qword [rbp-88], 0
    jg .L20
.L21:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L20:
    mov rax, [rbp-80]
    imul rax, [rbp-88]
    movsxd rax, eax
    mov [rbp-96], rax
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I>I
    add rsp, 8
    cmp rax, [rbp-96]
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L22
    push qword [rbp+40]
    mov rax, [rbp-96]
    push rax
    push qword [rbp-96]
    push 4
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_newArrayP ; jsig I>I
    add rsp, 8
    push rax
    call f_GDParticleEmitter__uset_pixels ; jsig II>I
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
    jmp .L24
.L22:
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
    call f_GDParticleEmitter__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-96]
    push 0
    call f_Arrays__s_fill_4__hAIII ; jsig IIII>I
    add rsp, 32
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
    call f_jr_lmark ; jsig >I
    mov [rbp-104], rax
    xor eax, eax
    mov [rbp-112], rax
    call f_jr_lmark ; jsig >I
    mov [rbp-120], rax
    mov rax, 1
    mov [rbp-128], rax
.L27:
    push qword [rbp-120]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    cmp qword [rbp-128], 0
    jnz .L29
    mov rax, [rbp-112]
    add rax, 1
    movsxd rax, eax
    mov [rbp-112], rax
.L29:
    mov qword [rbp-128], 0
    push qword [rbp-8]
    mov rax, [rbp-112]
    push rax
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_count ; jsig I>I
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
    jnz .L30
    jmp .L28
.L30:
    call f_jr_lmark ; jsig >I
    mov [rbp-136], rax
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_particles ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-112]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-144], rax
    push qword [rbp-144]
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
    push qword [rbp-144]
    call f_jgetf_age__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-144]
    call f_jgetf_life__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-152], rax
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
    push qword [rbp+40]
    push 3
    push qword [rbp-152]
    call f_jm_channel_2__hID__xint_double__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter ; jsig III>I
    add rsp, 24
    mov [rbp-160], rax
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
    push qword [rbp+40]
    push 0
    push qword [rbp-152]
    call f_jm_channel_2__hID__xint_double__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter ; jsig III>I
    add rsp, 24
    mov [rbp-168], rax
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
    push 1
    push qword [rbp-152]
    call f_jm_channel_2__hID__xint_double__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter ; jsig III>I
    add rsp, 24
    mov [rbp-176], rax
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
    push qword [rbp+40]
    push 2
    push qword [rbp-152]
    call f_jm_channel_2__hID__xint_double__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter ; jsig III>I
    add rsp, 24
    mov [rbp-184], rax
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
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_initialSize ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-152]
    push rax
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_sizeChange ; jsig I>I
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
    mov [rbp-192], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I>I
    add rsp, 8
    push 1
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_width ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-192]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-200], rax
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
    push 1
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_height ; jsig I>I
    add rsp, 8
    mov rcx, [rbp-192]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-208], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L38
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L38:
    push qword [rbp-144]
    call f_jgetf_x__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    sub rax, [rbp-40]
    movsxd rax, eax
    mov [rbp-216], rax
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
    push qword [rbp-144]
    call f_jgetf_y__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    sub rax, [rbp-48]
    movsxd rax, eax
    mov [rbp-224], rax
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
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_disk ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L41
    xor eax, eax
    sub rax, [rbp-200]
    movsxd rax, eax
    push rax
    xor eax, eax
    sub rax, [rbp-224]
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-232], rax
    mov rax, 1
    mov [rbp-240], rax
.L42:
    cmp qword [rbp-240], 0
    jnz .L44
    mov rax, [rbp-232]
    add rax, 1
    movsxd rax, eax
    mov [rbp-232], rax
.L44:
    mov qword [rbp-240], 0
    mov rax, [rbp-232]
    push rax
    push qword [rbp-200]
    mov rax, [rbp-88]
    sub rax, 1
    movsxd rax, eax
    sub rax, [rbp-224]
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jle .L45
    jmp .L43
.L45:
    mov rax, [rbp-200]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-200]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-232]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-232]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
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
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_sqrt_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-248], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L46
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L46:
    xor eax, eax
    sub rax, [rbp-248]
    movsxd rax, eax
    push rax
    xor eax, eax
    sub rax, [rbp-216]
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-256], rax
    mov rax, 1
    mov [rbp-264], rax
.L47:
    cmp qword [rbp-264], 0
    jnz .L49
    mov rax, [rbp-256]
    add rax, 1
    movsxd rax, eax
    mov [rbp-256], rax
.L49:
    mov qword [rbp-264], 0
    mov rax, [rbp-256]
    push rax
    push qword [rbp-248]
    mov rax, [rbp-80]
    sub rax, 1
    movsxd rax, eax
    sub rax, [rbp-216]
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jle .L50
    jmp .L48
.L50:
    push qword [rbp+40]
    mov rax, [rbp-224]
    add rax, [rbp-232]
    movsxd rax, eax
    imul rax, [rbp-80]
    movsxd rax, eax
    add rax, [rbp-216]
    movsxd rax, eax
    add rax, [rbp-256]
    movsxd rax, eax
    push rax
    push qword [rbp-160]
    push qword [rbp-168]
    push qword [rbp-176]
    push qword [rbp-184]
    call f_jm_blend_5__hIIIII__xint_int_int_int_int__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter ; jsig IIIIII>I
    add rsp, 48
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
    jmp .L47
.L48:
    jmp .L42
.L43:
    jmp .L52
.L41:
    push qword [rbp-8]
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_line ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L53
    push qword [rbp-144]
    call f_jgetf_spin__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L54
    jne .L54
    push qword [rbp-144]
    call f_jgetf_vx__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L56
    jne .L56
    push qword [rbp-144]
    call f_jgetf_vy__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L57
    je .L54
.L57:
.L56:
    push qword [rbp-144]
    call f_jgetf_vy__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-144]
    call f_jgetf_vx__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    call f_Math__s_atan2_2 ; jsig II>I
    add rsp, 16
    jmp .L55
.L54:
    push qword [rbp-144]
    call f_jgetf_bearing__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-144]
    call f_jgetf_age__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-144]
    call f_jgetf_spin__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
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
.L55:
    mov [rbp-232], rax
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
    push qword [rbp-232]
    call f_Math__s_cos_1 ; jsig I>I
    add rsp, 8
    mov [rbp-240], rax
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
    push qword [rbp-232]
    call f_Math__s_sin_1 ; jsig I>I
    add rsp, 8
    mov [rbp-248], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L60
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L60:
    xor eax, eax
    sub rax, [rbp-200]
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov [rbp-256], rax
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
    mov rax, 1
    mov [rbp-264], rax
.L62:
    cmp qword [rbp-264], 0
    jnz .L64
    mov rax, [rbp-256]
    add rax, 1
    movsxd rax, eax
    mov [rbp-256], rax
.L64:
    mov qword [rbp-264], 0
    push qword [rbp-8]
    mov rax, [rbp-256]
    push rax
    mov rax, [rbp-200]
    push rax
    push qword [rbp-200]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L65
    jmp .L63
.L65:
    xor eax, eax
    sub rax, [rbp-208]
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov [rbp-272], rax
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
    mov rax, 1
    mov [rbp-280], rax
.L67:
    cmp qword [rbp-280], 0
    jnz .L69
    mov rax, [rbp-272]
    add rax, 1
    movsxd rax, eax
    mov [rbp-272], rax
.L69:
    mov qword [rbp-280], 0
    push qword [rbp-8]
    mov rax, [rbp-272]
    push rax
    mov rax, [rbp-208]
    push rax
    push qword [rbp-208]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jnz .L70
    jmp .L68
.L70:
    mov rax, [rbp-216]
    push rax
    mov rax, [rbp-256]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-240]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-272]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-248]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_round_1 ; jsig I>I
    add rsp, 8
    movsxd rax, eax
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-288], rax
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
    mov rax, [rbp-224]
    push rax
    mov rax, [rbp-256]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-248]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-272]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-240]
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
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-296], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L72
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L72:
    cmp qword [rbp-288], 0
    jl .L73
    cmp qword [rbp-296], 0
    jl .L73
    mov rax, [rbp-288]
    cmp rax, [rbp-80]
    jge .L73
    mov rax, [rbp-296]
    cmp rax, [rbp-88]
    jge .L73
    push qword [rbp+40]
    mov rax, [rbp-296]
    imul rax, [rbp-80]
    movsxd rax, eax
    add rax, [rbp-288]
    movsxd rax, eax
    push rax
    push qword [rbp-160]
    push qword [rbp-168]
    push qword [rbp-176]
    push qword [rbp-184]
    call f_jm_blend_5__hIIIII__xint_int_int_int_int__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L74
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L74:
.L73:
    jmp .L67
.L68:
    cmp qword [g_jexc], 0
    je .L75
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L75:
    jmp .L62
.L63:
    cmp qword [g_jexc], 0
    je .L76
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L76:
    jmp .L77
.L53:
    push qword [rbp-8]
    push qword [rbp-144]
    call f_jgetf_spin__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    ucomisd xmm0, xmm1
    jp .L81
    je .L79
.L81:
    mov eax, 1
    jmp .L80
.L79:
    xor eax, eax
.L80:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L78
    push qword [rbp-144]
    call f_jgetf_age__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-144]
    call f_jgetf_spin__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_cos_1 ; jsig I>I
    add rsp, 8
    mov [rbp-232], rax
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
    push qword [rbp-144]
    call f_jgetf_age__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-144]
    call f_jgetf_spin__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter_iParticle ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_sin_1 ; jsig I>I
    add rsp, 8
    mov [rbp-240], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L83
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L83:
    mov rax, [rbp-200]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, [rbp-208]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    call f_Math__s_hypot_2__hDD ; jsig II>I
    add rsp, 16
    push rax
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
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
    mov [rbp-248], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L84
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L84:
    push 0
    mov rax, [rbp-224]
    sub rax, [rbp-248]
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-256], rax
    mov rax, 1
    mov [rbp-264], rax
.L85:
    cmp qword [rbp-264], 0
    jnz .L87
    mov rax, [rbp-256]
    add rax, 1
    movsxd rax, eax
    mov [rbp-256], rax
.L87:
    mov qword [rbp-264], 0
    mov rax, [rbp-256]
    push rax
    push qword [rbp-88]
    mov rax, [rbp-224]
    add rax, [rbp-248]
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L88
    jmp .L86
.L88:
    push 0
    mov rax, [rbp-216]
    sub rax, [rbp-248]
    movsxd rax, eax
    push rax
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-272], rax
    mov rax, 1
    mov [rbp-280], rax
.L89:
    cmp qword [rbp-280], 0
    jnz .L91
    mov rax, [rbp-272]
    add rax, 1
    movsxd rax, eax
    mov [rbp-272], rax
.L91:
    mov qword [rbp-280], 0
    mov rax, [rbp-272]
    push rax
    push qword [rbp-80]
    mov rax, [rbp-216]
    add rax, [rbp-248]
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L92
    jmp .L90
.L92:
    mov rax, [rbp-272]
    sub rax, [rbp-216]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-288], rax
    mov rax, [rbp-256]
    sub rax, [rbp-224]
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    push rax
    mov rax, 4602678819172646912 ; 0.5
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    mov [rbp-296], rax
    mov rax, 4602678819172646912 ; 0.5
    push rax
    mov rax, [rbp-288]
    mov rcx, [rbp-232]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-296]
    mov rcx, [rbp-240]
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
    mov rax, [rbp-200]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_textureWidth ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_floor_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-304], rax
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
    mov rax, 4602678819172646912 ; 0.5
    push rax
    mov rax, [rbp-296]
    mov rcx, [rbp-232]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-288]
    mov rcx, [rbp-240]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    subsd xmm0, xmm1
    movq rax, xmm0
    push rax
    mov rax, [rbp-208]
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    addsd xmm0, xmm1
    movq rax, xmm0
    push rax
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_textureHeight ; jsig I>I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    push rax
    call f_Math__s_floor_1 ; jsig I>I
    add rsp, 8
    push rax
    call f_jr_d2i ; jsig I>I
    add rsp, 8
    mov [rbp-312], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L94
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L94:
    push qword [rbp-8]
    cmp qword [rbp-304], 0
    jl .L98
    cmp qword [rbp-312], 0
    jl .L98
    mov rax, [rbp-304]
    push rax
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_textureWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jge .L98
    mov rax, [rbp-312]
    push rax
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_textureHeight ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L96
.L98:
    mov eax, 1
    jmp .L97
.L96:
    xor eax, eax
.L97:
    push rax
    call f_jr_cond ; jsig II>I
    add rsp, 16
    test rax, rax
    jz .L95
    jmp .L89
.L95:
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_texture ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-312]
    push rax
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_textureWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    add rax, [rbp-304]
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-320], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L99
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L99:
    push qword [rbp+40]
    mov rax, [rbp-256]
    imul rax, [rbp-80]
    movsxd rax, eax
    add rax, [rbp-272]
    movsxd rax, eax
    push rax
    mov rax, [rbp-160]
    push rax
    push qword [rbp-320]
    push 24
    call f_jiushr ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push 255
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-168]
    push rax
    push qword [rbp-320]
    push 16
    call f_jiushr ; jsig II>I
    add rsp, 16
    and rax, 255
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push 255
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-176]
    push rax
    push qword [rbp-320]
    push 8
    call f_jiushr ; jsig II>I
    add rsp, 16
    and rax, 255
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push 255
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-320]
    and rax, 255
    mov rcx, rax
    mov rax, [rbp-184]
    imul rax, rcx
    movsxd rax, eax
    push rax
    push 255
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_blend_5__hIIIII__xint_int_int_int_int__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter ; jsig IIIIII>I
    add rsp, 48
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
    jmp .L89
.L90:
    jmp .L85
.L86:
    jmp .L101
.L78:
    cmp qword [g_jexc], 0
    je .L102
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
    jmp .L103
.L102:
    mov rax, [rbp-216]
    push rax
    push qword [rbp-200]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-232], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L104
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L104:
    mov rax, [rbp-224]
    push rax
    push qword [rbp-208]
    push 2
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    mov [rbp-240], rax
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
    push 0
    push qword [rbp-240]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-248], rax
    mov rax, 1
    mov [rbp-256], rax
.L106:
    cmp qword [rbp-256], 0
    jnz .L108
    mov rax, [rbp-248]
    add rax, 1
    movsxd rax, eax
    mov [rbp-248], rax
.L108:
    mov qword [rbp-256], 0
    mov rax, [rbp-248]
    push rax
    push qword [rbp-88]
    mov rax, [rbp-240]
    add rax, [rbp-208]
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L109
    jmp .L107
.L109:
    mov rax, [rbp-248]
    sub rax, [rbp-240]
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_textureHeight ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-208]
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov [rbp-264], rax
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
    push 0
    push qword [rbp-232]
    call f_jr_lmax ; jsig II>I
    add rsp, 16
    mov [rbp-272], rax
    mov rax, 1
    mov [rbp-280], rax
.L111:
    cmp qword [rbp-280], 0
    jnz .L113
    mov rax, [rbp-272]
    add rax, 1
    movsxd rax, eax
    mov [rbp-272], rax
.L113:
    mov qword [rbp-280], 0
    mov rax, [rbp-272]
    push rax
    push qword [rbp-80]
    mov rax, [rbp-232]
    add rax, [rbp-200]
    movsxd rax, eax
    push rax
    call f_jr_lmin ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jl .L114
    jmp .L112
.L114:
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_texture ; jsig I>I
    add rsp, 8
    push rax
    mov rax, [rbp-264]
    push rax
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_textureWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-272]
    sub rax, [rbp-232]
    movsxd rax, eax
    push rax
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_textureWidth ; jsig I>I
    add rsp, 8
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-200]
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-288], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L115
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L115:
    push qword [rbp+40]
    mov rax, [rbp-248]
    imul rax, [rbp-80]
    movsxd rax, eax
    add rax, [rbp-272]
    movsxd rax, eax
    push rax
    mov rax, [rbp-160]
    push rax
    push qword [rbp-288]
    push 24
    call f_jiushr ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push 255
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-168]
    push rax
    push qword [rbp-288]
    push 16
    call f_jiushr ; jsig II>I
    add rsp, 16
    and rax, 255
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push 255
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-176]
    push rax
    push qword [rbp-288]
    push 8
    call f_jiushr ; jsig II>I
    add rsp, 16
    and rax, 255
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push 255
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    mov rax, [rbp-288]
    and rax, 255
    mov rcx, rax
    mov rax, [rbp-184]
    imul rax, rcx
    movsxd rax, eax
    push rax
    push 255
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    call f_jm_blend_5__hIIIII__xint_int_int_int_int__of_org_dallbinary_dgame_dlayer_dGDParticleEmitter ; jsig IIIIII>I
    add rsp, 48
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L116
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L116:
    jmp .L111
.L112:
    jmp .L106
.L107:
.L103:
.L101:
.L77:
.L52:
    push qword [rbp-136]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    jmp .L27
.L28:
    push qword [rbp-104]
    call f_jr_lto ; jsig I>I
    add rsp, 8
    xor eax, eax
    mov [rbp-104], rax
    mov rax, 1
    mov [rbp-112], rax
.L117:
    cmp qword [rbp-112], 0
    jnz .L119
    mov rax, [rbp-104]
    add rax, 1
    movsxd rax, eax
    mov [rbp-104], rax
.L119:
    mov qword [rbp-112], 0
    mov rax, [rbp-104]
    cmp rax, [rbp-96]
    jl .L120
    jmp .L118
.L120:
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jr_aget ; jsig II>I
    add rsp, 16
    mov [rbp-120], rax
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
    push qword [rbp-120]
    push 24
    call f_jiushr ; jsig II>I
    add rsp, 16
    mov [rbp-128], rax
    cmp qword [rbp-128], 0
    jle .L122
    cmp qword [rbp-128], 255
    jge .L122
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push qword [rbp-128]
    push 24
    call f_jishl ; jsig II>I
    add rsp, 16
    push rax
    push qword [rbp-120]
    push 16
    call f_jiushr ; jsig II>I
    add rsp, 16
    and rax, 255
    imul rax, rax, 255
    movsxd rax, eax
    push rax
    push qword [rbp-128]
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    push 16
    call f_jishl ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    push qword [rbp-120]
    push 8
    call f_jiushr ; jsig II>I
    add rsp, 16
    and rax, 255
    imul rax, rax, 255
    movsxd rax, eax
    push rax
    push qword [rbp-128]
    call f_jidiv ; jsig II>I
    add rsp, 16
    push rax
    push 8
    call f_jishl ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    mov rax, [rbp-120]
    and rax, 255
    imul rax, rax, 255
    movsxd rax, eax
    push rax
    push qword [rbp-128]
    call f_jidiv ; jsig II>I
    add rsp, 16
    mov rcx, rax
    pop rax
    or rax, rcx
    push rax
    call f_jr_aset ; jsig III>I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L123
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L123:
.L122:
    jmp .L117
.L118:
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GDParticleEmitter__uget_pixels ; jsig I>I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-80]
    mov rax, [rbp-24]
    add rax, [rbp-40]
    movsxd rax, eax
    push rax
    mov rax, [rbp-32]
    add rax, [rbp-48]
    movsxd rax, eax
    push rax
    push qword [rbp-80]
    push qword [rbp-88]
    push 1
    call f_jm_drawRGB_8__hAIIIIIIZ__xintA_int_int_int_int_int_int_boolean ; jsig IIIIIIIII>I
    add rsp, 72
    push qword [rbp-8]
    call f_jr_st ; jsig I>I
    add rsp, 8
    test rax, rax
    jz .L124
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II>I
    add rsp, 16
    jmp .ret
.L124:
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

; jclass GDParticleEmitter_Particle extends Object
; jfield GDParticleEmitter_Particle x y vx vy age life spin bearing
; jreflect GDParticleEmitter_Particle x:0:double y:0:double vx:0:double vy:0:double age:0:double life:0:double spin:0:double bearing:0:double
; jprim GDParticleEmitter_Particle x y vx vy age life spin bearing
; jouter GDParticleEmitter_Particle GDParticleEmitter
section .data
g_GDParticleEmitter_Particle__sinit: dq 0
section .text
f_GDParticleEmitter_Particle__clinit: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDParticleEmitter_Particle__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDParticleEmitter_Particle__sinit], 1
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
f_GDParticleEmitter_Particle__initFields: ; jsig I>I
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
f_GDParticleEmitter_Particle__init_0: ; jsig I>I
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
    call f_GDParticleEmitter_Particle__initFields ; jsig I>I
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
f_GDParticleEmitter_Particle__new_0: ; jsig >I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDParticleEmitter_Particle__clinit ; jsig >I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig >I
    mov [rbp-8], rax
    push jcid_GDParticleEmitter_Particle
    push jsize_GDParticleEmitter_Particle
    call f_jnew ; jsig II>I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GDParticleEmitter_Particle__init_0 ; jsig I>I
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

