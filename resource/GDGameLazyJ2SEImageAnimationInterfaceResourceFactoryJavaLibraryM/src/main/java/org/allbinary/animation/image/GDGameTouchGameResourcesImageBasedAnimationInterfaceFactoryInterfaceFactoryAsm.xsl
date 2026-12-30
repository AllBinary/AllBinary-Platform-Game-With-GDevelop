<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:param name="GD_NODE_IDS" select="''"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="roots" select="$scene | /game/externalLayouts[associatedLayout = $scene/name] | /game/externalEvents[associatedLayout = $scene/name]"/>
<xsl:variable name="events" select="$roots//events"/>
<xsl:variable name="actions" select="$events/actions"/>
<xsl:variable name="conditions" select="$events/conditions | $events/whileConditions | $events/conditions//subInstructions"/>
<xsl:variable name="partition" select="floor((number(substring-before(substring-after($GD_NODE_IDS,','),',')) mod 10) div 5)"/>
<xsl:param name="GD_CREATE_INSTANCE_INDEX" select="0"/>
<xsl:param name="GD_EXTERNAL_LAYOUT_INDEX" select="0"/>
<xsl:param name="GDNAME"/>
<xsl:param name="GD_DURATION"/>
<xsl:param name="GD_FILE_NAME"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
; Generated Code Do Not Modify
; jpackage org.allbinary.animation.image

; jclass GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory
; jfield GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory pointFactory specialAnimationResources scale halfScale scaleTouchButtons animationScale
; jreflect GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory pointFactory:18:PointFactory specialAnimationResources:18:GD0SpecialAnimationResources scale:18:float halfScale:18:float scaleTouchButtons:18:float animationScale:18:int
; jprim GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory scale halfScale scaleTouchButtons animationScale
; jfref GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory pointFactory:PointFactory specialAnimationResources:GD0SpecialAnimationResources
section .data
g_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit: dq 0
section .text
f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_BaseResourceAnimationInterfaceFactoryInterfaceFactory__clinit ; jsig &gt;I
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp+16]
    call f_PointFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_pointFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    call f_GD0SpecialAnimationResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_specialAnimationResources ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+16]
    call f_GD0LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD0LayoutUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_scale ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_scale ; jsig I&gt;I
    add rsp, 8
    push rax
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_halfScale ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp+16]
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_scaleTouchButtons ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp+16]
    push 1
    call f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_animationScale ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 7e782be057217bd578d7 21 71 97 109 101 32 73 109 97 103 101 32 65 110 105 109 97 116 105 111 110 115
f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_3: ; jsig IIII&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    lea rax, [jlso_7e782be057217bd578d7]
    shr rax, 3
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_BaseResourceAnimationInterfaceFactoryInterfaceFactory__init_4 ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+40]
    call f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_3: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    push jsize_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_3 ; jsig IIII&gt;I
    add rsp, 32
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_1__pI: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_ImageCacheFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp-16]
    call f_jm_init_2__hUI ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_2__pOI__xImageCache_int: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 48
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_jm_isInitialized_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L2
.L1:
    cmp qword [g_jexc], 0
    je .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L3:
.L2:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
.L4:
    xor eax, eax
    mov [rbp-40], rax
    mov rax, 1
    mov [rbp-48], rax
    jmp .L5
    jmp .L4
.L5:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L6
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+32]
    call f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_put_4__hUOUO ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L7:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L6:
    cmp qword [g_jexc], 0
    je .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+32]
    push qword [rbp-24]
    call f_BaseResourceAnimationInterfaceFactoryInterfaceFactory__m_init_1__hI ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L9:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isLoadingLevel_1__pI: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    cmp qword [rbp-16], 1
    jne .L1
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isFeature_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_Features__s_getInstance_0 ; jsig &gt;I
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    call f_GraphicsFeatureFactory__s_getInstance_0 ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L2:
    call f_OpenGLFeatureFactory__s_getInstance_0 ; jsig &gt;I
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jgetf_IMAGE_GRAPHICS ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hU ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jgetf_IMAGE_TO_ARRAY_GRAPHICS ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hU ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jgetf_OPENGL ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isDefault_1__hU ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jgetf_OPENGL_2D_AND_3D ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hU ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jnz .L7
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jgetf_OPENGL_3D ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hU ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L5
.L7:
    mov eax, 1
    jmp .L6
.L5:
    xor eax, eax
.L6:
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L8
.L4:
    cmp qword [g_jexc], 0
    je .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L10
.L9:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
.L8:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addRectangles_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>;instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
; Generated Code Do Not Modify
; jpackage org.allbinary.animation.image

; jclass GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory
; jfield GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory pointFactory specialAnimationResources scale halfScale scaleTouchButtons animationScale
; jreflect GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory pointFactory:18:PointFactory specialAnimationResources:18:GD1SpecialAnimationResources scale:18:float halfScale:18:float scaleTouchButtons:18:float animationScale:18:int
; jprim GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory scale halfScale scaleTouchButtons animationScale
; jfref GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory pointFactory:PointFactory specialAnimationResources:GD1SpecialAnimationResources
section .data
g_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit: dq 0
section .text
f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_BaseResourceAnimationInterfaceFactoryInterfaceFactory__clinit ; jsig &gt;I
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp+16]
    call f_PointFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_pointFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    call f_GD1SpecialAnimationResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_specialAnimationResources ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+16]
    call f_GD1LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD1LayoutUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_scale ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_scale ; jsig I&gt;I
    add rsp, 8
    push rax
    mov rax, 2
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_halfScale ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp+16]
    call f_GDConfig__s_getInstance_0 ; jsig &gt;I
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    call f_jm_getGameScale_3__hDDD__xfloat_float_float ; jsig IIII&gt;I
    add rsp, 32
    push rax
    call f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_scaleTouchButtons ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L5:
    push qword [rbp+16]
    push 1
    call f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_animationScale ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 7e782be057217bd578d7 21 71 97 109 101 32 73 109 97 103 101 32 65 110 105 109 97 116 105 111 110 115
f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_3: ; jsig IIII&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    lea rax, [jlso_7e782be057217bd578d7]
    shr rax, 3
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_BaseResourceAnimationInterfaceFactoryInterfaceFactory__init_4 ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+40]
    call f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_3: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    push jsize_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_3 ; jsig IIII&gt;I
    add rsp, 32
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_1__pI: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    call f_ImageCacheFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp-16]
    call f_jm_init_2__hUI ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_2__pOI__xImageCache_int: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 48
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_jm_isInitialized_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L2
.L1:
    cmp qword [g_jexc], 0
    je .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L3:
.L2:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
.L4:
    xor eax, eax
    mov [rbp-40], rax
    mov rax, 1
    mov [rbp-48], rax
    jmp .L5
    jmp .L4
.L5:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L6
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+32]
    call f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_put_4__hUOUO ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L7:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L6:
    cmp qword [g_jexc], 0
    je .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+32]
    push qword [rbp-24]
    call f_BaseResourceAnimationInterfaceFactoryInterfaceFactory__m_init_1__hI ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L9:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isLoadingLevel_1__pI: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    cmp qword [rbp-16], 1
    jne .L1
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isFeature_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 32
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_Features__s_getInstance_0 ; jsig &gt;I
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    call f_GraphicsFeatureFactory__s_getInstance_0 ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L2:
    call f_OpenGLFeatureFactory__s_getInstance_0 ; jsig &gt;I
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L3:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jgetf_IMAGE_GRAPHICS ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hU ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jgetf_IMAGE_TO_ARRAY_GRAPHICS ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hU ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jgetf_OPENGL ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isDefault_1__hU ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jgetf_OPENGL_2D_AND_3D ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hU ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jnz .L7
    push qword [rbp-16]
    push qword [rbp-32]
    call f_jgetf_OPENGL_3D ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hU ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L5
.L7:
    mov eax, 1
    jmp .L6
.L5:
    xor eax, eax
.L6:
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L8
.L4:
    cmp qword [g_jexc], 0
    je .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L10
.L9:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
.L8:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addRectangles_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

</xsl:text>
</xsl:template>
</xsl:stylesheet>
