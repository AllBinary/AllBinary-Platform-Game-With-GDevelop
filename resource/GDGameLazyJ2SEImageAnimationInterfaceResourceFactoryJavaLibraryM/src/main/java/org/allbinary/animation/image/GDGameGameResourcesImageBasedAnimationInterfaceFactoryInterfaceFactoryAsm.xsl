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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;instancesAsString=,:Ship,Overlay:Left,Overlay:Right,Overlay:Fire,:Count,:ScoreNUM,:ScoreTEXT,:BombTextNUM,Below:Background,
; Generated Code Do Not Modify
; jpackage org.allbinary.animation.image

; jclass GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory
; jfield GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory stringUtil pointFactory specialAnimationResources scale halfScale scaleTouchButtons animationScale NaN angleIncrement sequenceArray
; jreflect GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory stringUtil:18:StringUtil pointFactory:18:PointFactory specialAnimationResources:18:GD0SpecialAnimationResources scale:18:float halfScale:18:float scaleTouchButtons:18:float animationScale:18:int NaN:16:int angleIncrement:18:short sequenceArray:18:int[]
; jprim GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory scale halfScale scaleTouchButtons animationScale NaN angleIncrement
; jfref GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory stringUtil:StringUtil pointFactory:PointFactory specialAnimationResources:GD0SpecialAnimationResources sequenceArray:int[]
section .data
g_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit: dq 0
section .text
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit], 1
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
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields: ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_stringUtil ; jsig II&gt;I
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
    call f_PointFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_pointFactory ; jsig II&gt;I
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
    call f_GD0SpecialAnimationResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_specialAnimationResources ; jsig II&gt;I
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
    call f_GD0LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD0LayoutUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_scale ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_scale ; jsig I&gt;I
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
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_halfScale ; jsig II&gt;I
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
    mov rax, 1
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_scaleTouchButtons ; jsig II&gt;I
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
    push qword [rbp+16]
    push 1
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_animationScale ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_NaN ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+16]
    push 1
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_angleIncrement ; jsig II&gt;I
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
    push qword [rbp+16]
    push 1
    call f_jr_newArrayP ; jsig I&gt;I
    add rsp, 8
    mov [rbp-16], rax
    mov rax, -1
    mov rcx, [rbp-16]
    mov rcx, [rcx*8+8]
    mov [rcx*8+0], rax
    mov rax, [rbp-16]
    push rax
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_sequenceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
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
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0: ; jsig I&gt;I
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
    lea rax, [jlso_7e782be057217bd578d7]
    shr rax, 3
    push rax
    call f_StdUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_createHashtable_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_StdUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_createHashtable_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_StdUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_createHashtable_0 ; jsig I&gt;I
    add rsp, 8
    push rax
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
    push qword [rbp+16]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields ; jsig I&gt;I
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
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    push jsize_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0 ; jsig I&gt;I
    add rsp, 8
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
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_1__pI: ; jsig II&gt;I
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    jz .L1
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
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_2__pOI__xImageCache_int: ; jsig III&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-40], rax
    call f_GameTickDisplayInfoSingleton__s_getInstance_0 ; jsig &gt;I
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L5
.L6:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addInvader1SpriteAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L5
.L7:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addInvader2SpriteAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L5
.L8:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addInvader3SpriteAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    jmp .L5
.L9:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addShipSpriteAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    jmp .L5
.L10:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addBackgroundSpriteAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L5
.L11:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addBulletSpriteAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L5
.L12:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addLeftSpriteAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L5
.L13:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addRightSpriteAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L5
.L14:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addFireSpriteAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L5
.L15:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addScoreTEXTTextObjectAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L5
.L16:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addScoreNUMTextObjectAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L5
.L17:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addUFOSpriteAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L5
.L18:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addBombSpriteAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L5
.L19:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addCountTextObjectAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L5
.L20:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addBombTextNUMTextObjectAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L5
.L21:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addBaseSpriteAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    jmp .L5
.L22:
    push qword [rbp+32]
    call f_jm_getHashtable_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_jm_getRectangleHashtable_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_jm_getRectangleArrayOfArraysHashtable_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    push -1
    call f_jm_init_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    jmp .L5
.L23:
    push qword [rbp-40]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L5
    jmp .L4
.L5:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L24
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L24
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+32]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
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
    jz .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L25:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L24:
    cmp qword [g_jexc], 0
    je .L26
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L26:
    push qword [rbp+32]
    push qword [rbp-24]
    call f_BaseResourceAnimationInterfaceFactoryInterfaceFactory__m_init_1__hI ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L27:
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
; jstr 286c0338735bc71fa1c4 76 73 110 118 97 100 101 114 49 73 109 97 103 101 65 114 114 97 121 32 119 97 115 32 110 117 108 108 32 40 84 104 105 115 32 104 97 112 112 101 110 115 32 49 32 116 105 109 101 32 100 117 114 105 110 103 32 116 104 101 32 105 110 105 116 105 97 108 32 108 111 97 100 105 110 103 41
; jstr df1f7914fcb0037840dd 24 73 110 118 97 100 101 114 49 73 109 97 103 101 65 114 114 97 121 32 102 111 117 110 100
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addInvader1SpriteAnimations_1__pO__xImageCache: ; jsig II&gt;I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    call f_jm_getHashtableP_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER1_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    cmp qword [rbp-24], 0
    jne .L2
    lea rax, [jlso_286c0338735bc71fa1c4]
    shr rax, 3
    push rax
    call f_Exception__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I&gt;I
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
    jmp .L4
.L2:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_df1f7914fcb0037840dd]
    shr rax, 3
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INIT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOU ; jsig IIII&gt;I
    add rsp, 32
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
.L4:
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    push 1
    push 0
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement ; jsig I&gt;I
    add rsp, 8
    push rax
    push -1
    push 1000
    call f_IndexedAnimationBehaviorFactory__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    push 1
    call f_AllBinaryJ2SEImageRotationAnimationFactory__new_6 ; jsig IIIIII&gt;I
    add rsp, 48
    push rax
    call f_LazyImageRotationAnimationFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER1_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER1_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER1_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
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
; jstr 81e71ac8408a0daeacf9 76 73 110 118 97 100 101 114 50 73 109 97 103 101 65 114 114 97 121 32 119 97 115 32 110 117 108 108 32 40 84 104 105 115 32 104 97 112 112 101 110 115 32 49 32 116 105 109 101 32 100 117 114 105 110 103 32 116 104 101 32 105 110 105 116 105 97 108 32 108 111 97 100 105 110 103 41
; jstr da67279f79fb89532635 24 73 110 118 97 100 101 114 50 73 109 97 103 101 65 114 114 97 121 32 102 111 117 110 100
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addInvader2SpriteAnimations_1__pO__xImageCache: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 104
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jm_getHashtableP_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER2_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    cmp qword [rbp-24], 0
    jne .L2
    lea rax, [jlso_81e71ac8408a0daeacf9]
    shr rax, 3
    push rax
    call f_Exception__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I&gt;I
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
    jmp .L4
.L2:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_da67279f79fb89532635]
    shr rax, 3
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INIT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOU ; jsig IIII&gt;I
    add rsp, 32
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
.L4:
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    push 1
    push 1
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    push 1000
    call f_IndexedAnimationBehaviorFactory__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    push 1
    call f_AllBinaryJ2SEImageRotationAnimationFactory__new_6 ; jsig IIIIII&gt;I
    add rsp, 48
    push rax
    call f_LazyImageRotationAnimationFactory__new_3 ; jsig III&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    add rsp, 24
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER2_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER2_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER2_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
    push 1
    push 360
    call f_jr_newArray2R ; jsig II&gt;I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_scale ; jsig I&gt;I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    mov rax, 48
    sub rax, 0
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    mov rax, 48
    sub rax, 0
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L13:
    xor eax, eax
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L14:
    cmp qword [rbp-88], 0
    jnz .L16
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L16:
    mov qword [rbp-88], 0
    cmp qword [rbp-80], 1
    jl .L17
    jmp .L15
.L17:
    xor eax, eax
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L18:
    cmp qword [rbp-104], 0
    jnz .L20
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L20:
    mov qword [rbp-104], 0
    cmp qword [rbp-96], 360
    jl .L21
    jmp .L19
.L21:
    push qword [rbp-56]
    push qword [rbp-80]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-96]
    push qword [rbp-72]
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L22:
    jmp .L18
.L19:
    jmp .L14
.L15:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER2_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_addRectangleArrayOfArrays_2__hSA__xString_RectangleAA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L23:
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
; jstr dee8fef16ebd4826cc37 76 73 110 118 97 100 101 114 51 73 109 97 103 101 65 114 114 97 121 32 119 97 115 32 110 117 108 108 32 40 84 104 105 115 32 104 97 112 112 101 110 115 32 49 32 116 105 109 101 32 100 117 114 105 110 103 32 116 104 101 32 105 110 105 116 105 97 108 32 108 111 97 100 105 110 103 41
; jstr 0ff37d5297ad148896f4 24 73 110 118 97 100 101 114 51 73 109 97 103 101 65 114 114 97 121 32 102 111 117 110 100
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addInvader3SpriteAnimations_1__pO__xImageCache: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 104
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jm_getHashtableP_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER3_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    cmp qword [rbp-24], 0
    jne .L2
    lea rax, [jlso_dee8fef16ebd4826cc37]
    shr rax, 3
    push rax
    call f_Exception__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I&gt;I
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
    jmp .L4
.L2:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_0ff37d5297ad148896f4]
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    shr rax, 3
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INIT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOU ; jsig IIII&gt;I
    add rsp, 32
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
.L4:
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    push 1
    push 2
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    push 1000
    call f_IndexedAnimationBehaviorFactory__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    push 1
    call f_AllBinaryJ2SEImageRotationAnimationFactory__new_6 ; jsig IIIIII&gt;I
    add rsp, 48
    push rax
    call f_LazyImageRotationAnimationFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER3_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER3_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER3_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
    push 1
    push 360
    call f_jr_newArray2R ; jsig II&gt;I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_scale ; jsig I&gt;I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    mov rax, 48
    sub rax, 0
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    mov rax, 48
    sub rax, 0
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L13:
    xor eax, eax
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L14:
    cmp qword [rbp-88], 0
    jnz .L16
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L16:
    mov qword [rbp-88], 0
    cmp qword [rbp-80], 1
    jl .L17
    jmp .L15
.L17:
    xor eax, eax
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L18:
    cmp qword [rbp-104], 0
    jnz .L20
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L20:
    mov qword [rbp-104], 0
    cmp qword [rbp-96], 360
    jl .L21
    jmp .L19
.L21:
    push qword [rbp-56]
    push qword [rbp-80]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-96]
    push qword [rbp-72]
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L22:
    jmp .L18
.L19:
    jmp .L14
.L15:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER3_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_addRectangleArrayOfArrays_2__hSA__xString_RectangleAA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L23:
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
; jstr 5d13f57d8b50473cd88b 72 83 104 105 112 73 109 97 103 101 65 114 114 97 121 32 119 97 115 32 110 117 108 108 32 40 84 104 105 115 32 104 97 112 112 101 110 115 32 49 32 116 105 109 101 32 100 117 114 105 110 103 32 116 104 101 32 105 110 105 116 105 97 108 32 108 111 97 100 105 110 103 41
; jstr ed6423de1e62bac45d0f 20 83 104 105 112 73 109 97 103 101 65 114 114 97 121 32 102 111 117 110 100
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addShipSpriteAnimations_1__pO__xImageCache: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 48
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jm_getHashtableP_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SHIP_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    cmp qword [rbp-24], 0
    jne .L2
    lea rax, [jlso_5d13f57d8b50473cd88b]
    shr rax, 3
    push rax
    call f_Exception__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I&gt;I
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
    jmp .L4
.L2:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_ed6423de1e62bac45d0f]
    shr rax, 3
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INIT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOU ; jsig IIII&gt;I
    add rsp, 32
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
.L4:
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    push 1
    push 3
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    push 1000
    call f_IndexedAnimationBehaviorFactory__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    push 1
    call f_AllBinaryJ2SEImageRotationAnimationFactory__new_6 ; jsig IIIIII&gt;I
    add rsp, 48
    push rax
    call f_LazyImageRotationAnimationFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SHIP_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SHIP_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SHIP_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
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
; jstr 870eb001e97356d2456f 78 66 97 99 107 103 114 111 117 110 100 73 109 97 103 101 65 114 114 97 121 32 119 97 115 32 110 117 108 108 32 40 84 104 105 115 32 104 97 112 112 101 110 115 32 49 32 116 105 109 101 32 100 117 114 105 110 103 32 116 104 101 32 105 110 105 116 105 97 108 32 108 111 97 100 105 110 103 41
; jstr ea5ff9b68cba8d9efb1c 26 66 97 99 107 103 114 111 117 110 100 73 109 97 103 101 65 114 114 97 121 32 102 111 117 110 100
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addBackgroundSpriteAnimations_1__pO__xImageCache: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 120
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jm_getHashtableP_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    cmp qword [rbp-24], 0
    jne .L2
    lea rax, [jlso_870eb001e97356d2456f]
    shr rax, 3
    push rax
    call f_Exception__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I&gt;I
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
    jmp .L4
.L2:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_ea5ff9b68cba8d9efb1c]
    shr rax, 3
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INIT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOU ; jsig IIII&gt;I
    add rsp, 32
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
.L4:
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    push qword [rbp+24]
    push 1
    push 4
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    push 1000
    call f_IndexedAnimationBehaviorFactory__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    push 1
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    call f_AllBinaryJ2SEImageRotationAnimationFactory__new_6 ; jsig IIIIII&gt;I
    add rsp, 48
    push rax
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__new_4 ; jsig IIII&gt;I
    add rsp, 32
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push 1000
    push 600
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
    push 1
    push 360
    call f_jr_newArray2R ; jsig II&gt;I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L12:
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-64], rax
    push qword [rbp-48]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, 4609164002636060426 ; 1.44
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp-48]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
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
    subsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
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
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L13:
    push qword [rbp-48]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, 4609164002636060426 ; 1.44
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp-48]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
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
    subsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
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
    mov [rbp-80], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L14:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    mov rax, 3
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    mov rax, 3
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-80]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push qword [rbp-48]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    imul rax, rax, 3
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    imul rax, rax, 3
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L15:
    xor eax, eax
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L16:
    cmp qword [rbp-104], 0
    jnz .L18
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L18:
    mov qword [rbp-104], 0
    cmp qword [rbp-96], 1
    jl .L19
    jmp .L17
.L19:
    xor eax, eax
    mov [rbp-112], rax
    mov rax, 1
    mov [rbp-120], rax
.L20:
    cmp qword [rbp-120], 0
    jnz .L22
    mov rax, [rbp-112]
    add rax, 1
    movsxd rax, eax
    mov [rbp-112], rax
.L22:
    mov qword [rbp-120], 0
    cmp qword [rbp-112], 360
    jl .L23
    jmp .L21
.L23:
    push qword [rbp-56]
    push qword [rbp-96]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-112]
    push qword [rbp-88]
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L24:
    jmp .L20
.L21:
    jmp .L16
.L17:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_addRectangleArrayOfArrays_2__hSA__xString_RectangleAA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L25:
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
; jstr 63ef55de12ad6f72a43b 74 66 117 108 108 101 116 73 109 97 103 101 65 114 114 97 121 32 119 97 115 32 110 117 108 108 32 40 84 104 105 115 32 104 97 112 112 101 110 115 32 49 32 116 105 109 101 32 100 117 114 105 110 103 32 116 104 101 32 105 110 105 116 105 97 108 32 108 111 97 100 105 110 103 41
; jstr 013045034d8145eda71c 22 66 117 108 108 101 116 73 109 97 103 101 65 114 114 97 121 32 102 111 117 110 100
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addBulletSpriteAnimations_1__pO__xImageCache: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 104
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jm_getHashtableP_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BULLET_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    cmp qword [rbp-24], 0
    jne .L2
    lea rax, [jlso_63ef55de12ad6f72a43b]
    shr rax, 3
    push rax
    call f_Exception__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I&gt;I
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
    jmp .L4
.L2:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_013045034d8145eda71c]
    shr rax, 3
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INIT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOU ; jsig IIII&gt;I
    add rsp, 32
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
.L4:
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    push 1
    push 5
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    push 1000
    call f_IndexedAnimationBehaviorFactory__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    push 1
    call f_AllBinaryJ2SEImageRotationAnimationFactory__new_6 ; jsig IIIIII&gt;I
    add rsp, 48
    push rax
    call f_LazyImageRotationAnimationFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BULLET_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BULLET_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BULLET_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
    push 1
    push 360
    call f_jr_newArray2R ; jsig II&gt;I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_scale ; jsig I&gt;I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    mov rax, 8
    sub rax, 0
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    mov rax, 8
    sub rax, 0
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L13:
    xor eax, eax
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L14:
    cmp qword [rbp-88], 0
    jnz .L16
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L16:
    mov qword [rbp-88], 0
    cmp qword [rbp-80], 1
    jl .L17
    jmp .L15
.L17:
    xor eax, eax
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L18:
    cmp qword [rbp-104], 0
    jnz .L20
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L20:
    mov qword [rbp-104], 0
    cmp qword [rbp-96], 360
    jl .L21
    jmp .L19
.L21:
    push qword [rbp-56]
    push qword [rbp-80]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-96]
    push qword [rbp-72]
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L22:
    jmp .L18
.L19:
    jmp .L14
.L15:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BULLET_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_addRectangleArrayOfArrays_2__hSA__xString_RectangleAA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L23:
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
; jstr f94190d11570c4ef75d0 72 76 101 102 116 73 109 97 103 101 65 114 114 97 121 32 119 97 115 32 110 117 108 108 32 40 84 104 105 115 32 104 97 112 112 101 110 115 32 49 32 116 105 109 101 32 100 117 114 105 110 103 32 116 104 101 32 105 110 105 116 105 97 108 32 108 111 97 100 105 110 103 41
; jstr 08ac533ab6402fb9043c 20 76 101 102 116 73 109 97 103 101 65 114 114 97 121 32 102 111 117 110 100
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addLeftSpriteAnimations_1__pO__xImageCache: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 120
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jm_getHashtableP_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LEFT_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    cmp qword [rbp-24], 0
    jne .L2
    lea rax, [jlso_f94190d11570c4ef75d0]
    shr rax, 3
    push rax
    call f_Exception__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I&gt;I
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
    jmp .L4
.L2:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_08ac533ab6402fb9043c]
    shr rax, 3
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INIT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOU ; jsig IIII&gt;I
    add rsp, 32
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
.L4:
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    push 1
    push 6
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    push 1000
    call f_IndexedAnimationBehaviorFactory__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    push 1
    call f_AllBinaryJ2SEImageRotationAnimationFactory__new_6 ; jsig IIIIII&gt;I
    add rsp, 48
    push rax
    call f_LazyImageRotationAnimationFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LEFT_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LEFT_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push 128
    push 128
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LEFT_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
    push 1
    push 360
    call f_jr_newArray2R ; jsig II&gt;I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L12:
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-64], rax
    push qword [rbp-48]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, 4609164002636060426 ; 1.44
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp-48]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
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
    subsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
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
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L13:
    push qword [rbp-48]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, 4609164002636060426 ; 1.44
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp-48]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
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
    subsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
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
    mov [rbp-80], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L14:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    mov rax, 3
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    mov rax, 3
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-80]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push qword [rbp-48]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    imul rax, rax, 3
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    imul rax, rax, 3
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L15:
    xor eax, eax
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L16:
    cmp qword [rbp-104], 0
    jnz .L18
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L18:
    mov qword [rbp-104], 0
    cmp qword [rbp-96], 1
    jl .L19
    jmp .L17
.L19:
    xor eax, eax
    mov [rbp-112], rax
    mov rax, 1
    mov [rbp-120], rax
.L20:
    cmp qword [rbp-120], 0
    jnz .L22
    mov rax, [rbp-112]
    add rax, 1
    movsxd rax, eax
    mov [rbp-112], rax
.L22:
    mov qword [rbp-120], 0
    cmp qword [rbp-112], 360
    jl .L23
    jmp .L21
.L23:
    push qword [rbp-56]
    push qword [rbp-96]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-112]
    push qword [rbp-88]
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L24:
    jmp .L20
.L21:
    jmp .L16
.L17:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LEFT_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_addRectangleArrayOfArrays_2__hSA__xString_RectangleAA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L25:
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
; jstr 23e97acba7ae9516c791 73 82 105 103 104 116 73 109 97 103 101 65 114 114 97 121 32 119 97 115 32 110 117 108 108 32 40 84 104 105 115 32 104 97 112 112 101 110 115 32 49 32 116 105 109 101 32 100 117 114 105 110 103 32 116 104 101 32 105 110 105 116 105 97 108 32 108 111 97 100 105 110 103 41
; jstr a873c51e59f66b55356d 21 82 105 103 104 116 73 109 97 103 101 65 114 114 97 121 32 102 111 117 110 100
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addRightSpriteAnimations_1__pO__xImageCache: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 104
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jm_getHashtableP_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RIGHT_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    cmp qword [rbp-24], 0
    jne .L2
    lea rax, [jlso_23e97acba7ae9516c791]
    shr rax, 3
    push rax
    call f_Exception__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I&gt;I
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
    jmp .L4
.L2:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_a873c51e59f66b55356d]
    shr rax, 3
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INIT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOU ; jsig IIII&gt;I
    add rsp, 32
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
.L4:
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    push 1
    push 7
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    push 1000
    call f_IndexedAnimationBehaviorFactory__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    push 1
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    call f_AllBinaryJ2SEImageRotationAnimationFactory__new_6 ; jsig IIIIII&gt;I
    add rsp, 48
    push rax
    call f_LazyImageRotationAnimationFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RIGHT_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RIGHT_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push 128
    push 128
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RIGHT_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
    push 1
    push 360
    call f_jr_newArray2R ; jsig II&gt;I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_scale ; jsig I&gt;I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    mov rax, 512
    sub rax, 0
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    mov rax, 512
    sub rax, 0
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L13:
    xor eax, eax
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L14:
    cmp qword [rbp-88], 0
    jnz .L16
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L16:
    mov qword [rbp-88], 0
    cmp qword [rbp-80], 1
    jl .L17
    jmp .L15
.L17:
    xor eax, eax
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L18:
    cmp qword [rbp-104], 0
    jnz .L20
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L20:
    mov qword [rbp-104], 0
    cmp qword [rbp-96], 360
    jl .L21
    jmp .L19
.L21:
    push qword [rbp-56]
    push qword [rbp-80]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-96]
    push qword [rbp-72]
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L22:
    jmp .L18
.L19:
    jmp .L14
.L15:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RIGHT_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_addRectangleArrayOfArrays_2__hSA__xString_RectangleAA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L23:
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
; jstr b56b6854a0a400222fe5 72 70 105 114 101 73 109 97 103 101 65 114 114 97 121 32 119 97 115 32 110 117 108 108 32 40 84 104 105 115 32 104 97 112 112 101 110 115 32 49 32 116 105 109 101 32 100 117 114 105 110 103 32 116 104 101 32 105 110 105 116 105 97 108 32 108 111 97 100 105 110 103 41
; jstr 350e1c4102cc42cf0b28 20 70 105 114 101 73 109 97 103 101 65 114 114 97 121 32 102 111 117 110 100
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addFireSpriteAnimations_1__pO__xImageCache: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 120
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jm_getHashtableP_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FIRE_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    cmp qword [rbp-24], 0
    jne .L2
    lea rax, [jlso_b56b6854a0a400222fe5]
    shr rax, 3
    push rax
    call f_Exception__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I&gt;I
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
    jmp .L4
.L2:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_350e1c4102cc42cf0b28]
    shr rax, 3
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_INIT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOU ; jsig IIII&gt;I
    add rsp, 32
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
.L4:
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    push 1
    push 8
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    push 1000
    call f_IndexedAnimationBehaviorFactory__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    push 1
    call f_AllBinaryJ2SEImageRotationAnimationFactory__new_6 ; jsig IIIIII&gt;I
    add rsp, 48
    push rax
    call f_LazyImageRotationAnimationFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FIRE_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FIRE_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push 128
    push 128
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FIRE_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
    push 1
    push 360
    call f_jr_newArray2R ; jsig II&gt;I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L12:
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-64], rax
    push qword [rbp-48]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, 4609164002636060426 ; 1.44
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp-48]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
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
    subsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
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
    mov [rbp-72], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L13:
    push qword [rbp-48]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    mov rax, 4609164002636060426 ; 1.44
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    pop rax
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp-48]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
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
    subsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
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
    mov [rbp-80], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L14:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    mov rax, 3
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    mov rax, 3
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, rax
    mov rax, [rbp-80]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push qword [rbp-48]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    imul rax, rax, 3
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    imul rax, rax, 3
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L15:
    xor eax, eax
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L16:
    cmp qword [rbp-104], 0
    jnz .L18
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L18:
    mov qword [rbp-104], 0
    cmp qword [rbp-96], 1
    jl .L19
    jmp .L17
.L19:
    xor eax, eax
    mov [rbp-112], rax
    mov rax, 1
    mov [rbp-120], rax
.L20:
    cmp qword [rbp-120], 0
    jnz .L22
    mov rax, [rbp-112]
    add rax, 1
    movsxd rax, eax
    mov [rbp-112], rax
.L22:
    mov qword [rbp-120], 0
    cmp qword [rbp-112], 360
    jl .L23
    jmp .L21
.L23:
    push qword [rbp-56]
    push qword [rbp-96]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-112]
    push qword [rbp-88]
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L24:
    jmp .L20
.L21:
    jmp .L16
.L17:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FIRE_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_addRectangleArrayOfArrays_2__hSA__xString_RectangleAA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L25:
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
; jstr 73357f82168970de3a0e 6 83 67 79 82 69 58
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addScoreTEXTTextObjectAnimations_1__pO__xImageCache: ; jsig II&gt;I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    mov rax, 20
    imul rax, rax, 3
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II&gt;I
    add rsp, 16
    mov [rbp-24], rax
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
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    lea rax, [jlso_73357f82168970de3a0e]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_AnimationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_CustomTextAnimationFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SCORETEXT_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SCORETEXT_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    mov rax, 12
    sub rax, 1
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-24]
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SCORETEXT_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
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
; jstr c716bc0d0c683d523466 5 48 48 48 48 48
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addScoreNUMTextObjectAnimations_1__pO__xImageCache: ; jsig II&gt;I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    mov rax, 20
    imul rax, rax, 3
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II&gt;I
    add rsp, 16
    mov [rbp-24], rax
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
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    lea rax, [jlso_c716bc0d0c683d523466]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_AnimationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_CustomTextAnimationFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SCORENUM_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SCORENUM_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>    add rsp, 24
    push rax
    mov rax, 12
    sub rax, 1
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-24]
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SCORENUM_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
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
; jstr 09e3271b6f06244e735c 71 85 70 79 73 109 97 103 101 65 114 114 97 121 32 119 97 115 32 110 117 108 108 32 40 84 104 105 115 32 104 97 112 112 101 110 115 32 49 32 116 105 109 101 32 100 117 114 105 110 103 32 116 104 101 32 105 110 105 116 105 97 108 32 108 111 97 100 105 110 103 41
; jstr 4477cb4422ee35d63cda 19 85 70 79 73 109 97 103 101 65 114 114 97 121 32 102 111 117 110 100
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addUFOSpriteAnimations_1__pO__xImageCache: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 104
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jm_getHashtableP_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFO_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    cmp qword [rbp-24], 0
    jne .L2
    lea rax, [jlso_09e3271b6f06244e735c]
    shr rax, 3
    push rax
    call f_Exception__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I&gt;I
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
    jmp .L4
.L2:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_4477cb4422ee35d63cda]
    shr rax, 3
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INIT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOU ; jsig IIII&gt;I
    add rsp, 32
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
.L4:
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    push 1
    push 11
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    push 1000
    call f_IndexedAnimationBehaviorFactory__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    push 1
    call f_AllBinaryJ2SEImageRotationAnimationFactory__new_6 ; jsig IIIIII&gt;I
    add rsp, 48
    push rax
    call f_LazyImageRotationAnimationFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFO_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFO_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFO_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
    push 1
    push 360
    call f_jr_newArray2R ; jsig II&gt;I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_scale ; jsig I&gt;I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    mov rax, 64
    sub rax, 0
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    mov rax, 64
    sub rax, 0
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L13:
    xor eax, eax
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L14:
    cmp qword [rbp-88], 0
    jnz .L16
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L16:
    mov qword [rbp-88], 0
    cmp qword [rbp-80], 1
    jl .L17
    jmp .L15
.L17:
    xor eax, eax
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L18:
    cmp qword [rbp-104], 0
    jnz .L20
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L20:
    mov qword [rbp-104], 0
    cmp qword [rbp-96], 360
    jl .L21
    jmp .L19
.L21:
    push qword [rbp-56]
    push qword [rbp-80]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-96]
    push qword [rbp-72]
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L22:
    jmp .L18
.L19:
    jmp .L14
.L15:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFO_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_addRectangleArrayOfArrays_2__hSA__xString_RectangleAA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L23:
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
; jstr a553b4fd3f20cf5a354d 72 66 111 109 98 73 109 97 103 101 65 114 114 97 121 32 119 97 115 32 110 117 108 108 32 40 84 104 105 115 32 104 97 112 112 101 110 115 32 49 32 116 105 109 101 32 100 117 114 105 110 103 32 116 104 101 32 105 110 105 116 105 97 108 32 108 111 97 100 105 110 103 41
; jstr e3719a259bc3e6c46b89 20 66 111 109 98 73 109 97 103 101 65 114 114 97 121 32 102 111 117 110 100
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addBombSpriteAnimations_1__pO__xImageCache: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 104
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jm_getHashtableP_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMB_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    cmp qword [rbp-24], 0
    jne .L2
    lea rax, [jlso_a553b4fd3f20cf5a354d]
    shr rax, 3
    push rax
    call f_Exception__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I&gt;I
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
    jmp .L4
.L2:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_e3719a259bc3e6c46b89]
    shr rax, 3
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INIT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOU ; jsig IIII&gt;I
    add rsp, 32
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
.L4:
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    push 1
    push 12
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    push 1000
    call f_IndexedAnimationBehaviorFactory__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    push 1
    call f_AllBinaryJ2SEImageRotationAnimationFactory__new_6 ; jsig IIIIII&gt;I
    add rsp, 48
    push rax
    call f_LazyImageRotationAnimationFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMB_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMB_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMB_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
    push 1
    push 360
    call f_jr_newArray2R ; jsig II&gt;I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_scale ; jsig I&gt;I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    mov rax, 16
    sub rax, 0
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    mov rax, 16
    sub rax, 0
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L13:
    xor eax, eax
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L14:
    cmp qword [rbp-88], 0
    jnz .L16
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L16:
    mov qword [rbp-88], 0
    cmp qword [rbp-80], 1
    jl .L17
    jmp .L15
.L17:
    xor eax, eax
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L18:
    cmp qword [rbp-104], 0
    jnz .L20
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L20:
    mov qword [rbp-104], 0
    cmp qword [rbp-96], 360
    jl .L21
    jmp .L19
.L21:
    push qword [rbp-56]
    push qword [rbp-80]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-96]
    push qword [rbp-72]
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L22:
    jmp .L18
.L19:
    jmp .L14
.L15:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMB_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_addRectangleArrayOfArrays_2__hSA__xString_RectangleAA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L23:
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
; jstr a3cdcaf87d342358e1df 2 50 52
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addCountTextObjectAnimations_1__pO__xImageCache: ; jsig II&gt;I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    mov rax, 20
    imul rax, rax, 3
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II&gt;I
    add rsp, 16
    mov [rbp-24], rax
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
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    lea rax, [jlso_a3cdcaf87d342358e1df]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_AnimationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_CustomTextAnimationFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_COUNT_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_COUNT_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    mov rax, 12
    sub rax, 1
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-24]
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_COUNT_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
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
; jstr 8791c49d38d9a4ef8187 4 84 101 120 116
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addBombTextNUMTextObjectAnimations_1__pO__xImageCache: ; jsig II&gt;I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    mov rax, 20
    imul rax, rax, 3
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II&gt;I
    add rsp, 16
    mov [rbp-24], rax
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
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    lea rax, [jlso_8791c49d38d9a4ef8187]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_AnimationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_CustomTextAnimationFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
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
    push 0
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMBTEXTNUM_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    mov rax, 12
    sub rax, 1
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-24]
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMBTEXTNUM_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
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
; jstr ac4c20e2ffa2cfac9909 72 66 97 115 101 73 109 97 103 101 65 114 114 97 121 32 119 97 115 32 110 117 108 108 32 40 84 104 105 115 32 104 97 112 112 101 110 115 32 49 32 116 105 109 101 32 100 117 114 105 110 103 32 116 104 101 32 105 110 105 116 105 97 108 32 108 111 97 100 105 110 103 41
; jstr 78e6bd43a3424b3b0475 20 66 97 115 101 73 109 97 103 101 65 114 114 97 121 32 102 111 117 110 100
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addBaseSpriteAnimations_1__pO__xImageCache: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 104
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jm_getHashtableP_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BASE_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    cmp qword [rbp-24], 0
    jne .L2
    lea rax, [jlso_ac4c20e2ffa2cfac9909]
    shr rax, 3
    push rax
    call f_Exception__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I&gt;I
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
    jmp .L4
.L2:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_78e6bd43a3424b3b0475]
    shr rax, 3
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INIT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOU ; jsig IIII&gt;I
    add rsp, 32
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
.L4:
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    push 1
    push 15
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    push 1000
    call f_IndexedAnimationBehaviorFactory__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    push 1
    call f_AllBinaryJ2SEImageRotationAnimationFactory__new_6 ; jsig IIIIII&gt;I
    add rsp, 48
    push rax
    call f_LazyImageRotationAnimationFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BASE_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BASE_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BASE_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
    push 1
    push 360
    call f_jr_newArray2R ; jsig II&gt;I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_scale ; jsig I&gt;I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    mov rax, 5
    sub rax, 0
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    mov rax, 8
    sub rax, 0
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L13:
    xor eax, eax
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L14:
    cmp qword [rbp-88], 0
    jnz .L16
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L16:
    mov qword [rbp-88], 0
    cmp qword [rbp-80], 1
    jl .L17
    jmp .L15
.L17:
    xor eax, eax
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L18:
    cmp qword [rbp-104], 0
    jnz .L20
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L20:
    mov qword [rbp-104], 0
    cmp qword [rbp-96], 360
    jl .L21
    jmp .L19
.L21:
    push qword [rbp-56]
    push qword [rbp-80]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-96]
    push qword [rbp-72]
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L22:
    jmp .L18
.L19:
    jmp .L14
.L15:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BASE_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_addRectangleArrayOfArrays_2__hSA__xString_RectangleAA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L23:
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
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isLoadingLevel_1__pI: ; jsig II&gt;I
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
    push qword [rbp-8]
    mov rax, [rbp-16]
    push rax
    call f_ResourceLoadingLevelFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_LOAD_GAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getLevel_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 1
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
    jmp .L4
.L3:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-16]
    call f_BaseResourceAnimationInterfaceFactoryInterfaceFactory__m_isLoadingLevel_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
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
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isFeature_0: ; jsig I&gt;I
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
    push qword [rbp-8]
    push qword [rbp-16]
    call f_GraphicsFeatureFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_IMAGE_GRAPHICS ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hU ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp-16]
    call f_GraphicsFeatureFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_IMAGE_TO_ARRAY_GRAPHICS ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hU ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp-16]
    call f_OpenGLFeatureFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_OPENGL ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isDefault_1__hU ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jnz .L3
    mov eax, 1
    jmp .L4
.L3:
    xor eax, eax
.L4:
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L5
.L2:
    cmp qword [g_jexc], 0
    je .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L7
.L6:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L7:
.L5:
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
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addRectangles_0: ; jsig I&gt;I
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

; jclass GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 extends LazyImageRotationAnimationFactory
; jfield GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 jouter
; jfref GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 jouter:GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
; jouter GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    xor eax, eax
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__initFields: ; jsig I&gt;I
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
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__new_4: ; jsig IIII&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_LazyImageRotationAnimationFactory__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1
    push jsize_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__uset_jouter ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_LazyImageRotationAnimationFactory__init_3 ; jsig IIII&gt;I
    add rsp, 32
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-16]
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__initFields ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L2:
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
f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__m_setInitialScale_1__pO__xScaleProperties: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 24
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    call f_ScaleProperties__new_0 ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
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
    push qword [rbp-24]
    push qword [rbp-16]
    call f_jgetf_shouldScale ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_shouldScale ; jsig II&gt;I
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
    push qword [rbp-24]
    push qword [rbp-16]
    call f_jgetf_scaleX ; jsig I&gt;I
    add rsp, 8
    imul rax, rax, 116
    movsxd rax, eax
    push rax
    push 100
    call f_jidiv ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jsetf_scaleX ; jsig II&gt;I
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
    push qword [rbp-24]
    push qword [rbp-16]
    call f_jgetf_scaleY ; jsig I&gt;I
    add rsp, 8
    imul rax, rax, 116
    movsxd rax, eax
    push rax
    push 100
    call f_jidiv ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jsetf_scaleY ; jsig II&gt;I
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
    push qword [rbp-24]
    push qword [rbp-16]
    call f_jgetf_scaleWidth ; jsig I&gt;I
    add rsp, 8
    imul rax, rax, 116
    movsxd rax, eax
    push rax
    push 100
    call f_jidiv ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jsetf_scaleWidth ; jsig II&gt;I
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
    push qword [rbp-24]
    push qword [rbp-16]
    call f_jgetf_scaleHeight ; jsig I&gt;I
    add rsp, 8
    imul rax, rax, 116
    movsxd rax, eax
    push rax
    push 100
    call f_jidiv ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jsetf_scaleHeight ; jsig II&gt;I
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
    push qword [rbp+24]
    push qword [rbp-24]
    call f_LazyImageRotationAnimationFactory__m_setInitialScale_1__hO__xScaleProperties ; jsig II&gt;I
    add rsp, 16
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

<xsl:template name="fragment19">
<xsl:text>;instancesAsString=,:Title,:Instruction2,:Background,:Instruction1,:Instruction1b,
; Generated Code Do Not Modify
; jpackage org.allbinary.animation.image

; jclass GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory
; jfield GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory stringUtil pointFactory specialAnimationResources scale halfScale scaleTouchButtons animationScale NaN angleIncrement sequenceArray
; jreflect GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory stringUtil:18:StringUtil pointFactory:18:PointFactory specialAnimationResources:18:GD1SpecialAnimationResources scale:18:float halfScale:18:float scaleTouchButtons:18:float animationScale:18:int NaN:16:int angleIncrement:18:short sequenceArray:18:int[]
; jprim GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory scale halfScale scaleTouchButtons animationScale NaN angleIncrement
; jfref GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory stringUtil:StringUtil pointFactory:PointFactory specialAnimationResources:GD1SpecialAnimationResources sequenceArray:int[]
section .data
g_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit: dq 0
section .text
f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit], 1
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
f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields: ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_stringUtil ; jsig II&gt;I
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
    call f_PointFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_pointFactory ; jsig II&gt;I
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
    call f_GD1SpecialAnimationResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_specialAnimationResources ; jsig II&gt;I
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
    call f_GD1LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD1LayoutUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_scale ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_scale ; jsig I&gt;I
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
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_halfScale ; jsig II&gt;I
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
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_scaleTouchButtons ; jsig II&gt;I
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
    push qword [rbp+16]
    push 1
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_animationScale ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_NaN ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+16]
    push 1
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_angleIncrement ; jsig II&gt;I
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
    push qword [rbp+16]
    push 1
    call f_jr_newArrayP ; jsig I&gt;I
    add rsp, 8
    mov [rbp-16], rax
    mov rax, -1
    mov rcx, [rbp-16]
    mov rcx, [rcx*8+8]
    mov [rcx*8+0], rax
    mov rax, [rbp-16]
    push rax
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uset_sequenceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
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
f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0: ; jsig I&gt;I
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
    lea rax, [jlso_7e782be057217bd578d7]
    shr rax, 3
    push rax
    call f_StdUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_createHashtable_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_StdUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_createHashtable_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_StdUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_createHashtable_0 ; jsig I&gt;I
    add rsp, 8
    push rax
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
    push qword [rbp+16]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields ; jsig I&gt;I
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
f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    push jsize_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0 ; jsig I&gt;I
    add rsp, 8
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
f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_1__pI: ; jsig II&gt;I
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>    add rsp, 24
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
f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_2__pOI__xImageCache_int: ; jsig III&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-40], rax
    call f_GameTickDisplayInfoSingleton__s_getInstance_0 ; jsig &gt;I
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L5
.L6:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addBackgroundSpriteAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L5
.L7:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addTitleTextObjectAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L5
.L8:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addInstruction1TextObjectAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    jmp .L5
.L9:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addInstruction2TextObjectAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    jmp .L5
.L10:
    push qword [rbp+32]
    push qword [rbp-16]
    call f_jm_addInstruction1bTextObjectAnimations_1__hO__xImageCache__of_org_dallbinary_danimation_dimage_dGD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L5
.L11:
    push qword [rbp+32]
    call f_jm_getHashtable_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_jm_getRectangleHashtable_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_jm_getRectangleArrayOfArraysHashtable_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    push -1
    call f_jm_init_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L5
.L12:
    push qword [rbp-40]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L5
    jmp .L4
.L5:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L13
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+32]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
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
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L14:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L13:
    cmp qword [g_jexc], 0
    je .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L15:
    push qword [rbp+32]
    push qword [rbp-24]
    call f_BaseResourceAnimationInterfaceFactoryInterfaceFactory__m_init_1__hI ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L16:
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
; jstr 870eb001e97356d2456f 78 66 97 99 107 103 114 111 117 110 100 73 109 97 103 101 65 114 114 97 121 32 119 97 115 32 110 117 108 108 32 40 84 104 105 115 32 104 97 112 112 101 110 115 32 49 32 116 105 109 101 32 100 117 114 105 110 103 32 116 104 101 32 105 110 105 116 105 97 108 32 108 111 97 100 105 110 103 41
; jstr ea5ff9b68cba8d9efb1c 26 66 97 99 107 103 114 111 117 110 100 73 109 97 103 101 65 114 114 97 121 32 102 111 117 110 100
f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addBackgroundSpriteAnimations_1__pO__xImageCache: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 104
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jm_getHashtableP_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    cmp qword [rbp-24], 0
    jne .L2
    lea rax, [jlso_870eb001e97356d2456f]
    shr rax, 3
    push rax
    call f_Exception__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I&gt;I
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
    jmp .L4
.L2:
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_ea5ff9b68cba8d9efb1c]
    shr rax, 3
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INIT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOU ; jsig IIII&gt;I
    add rsp, 32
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
.L4:
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    push qword [rbp+24]
    push 2
    push 0
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    push 1000
    call f_IndexedAnimationBehaviorFactory__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    push 1
    call f_AllBinaryJ2SEImageRotationAnimationFactory__new_6 ; jsig IIIIII&gt;I
    add rsp, 48
    push rax
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__new_4 ; jsig IIII&gt;I
    add rsp, 32
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>    jmp .ret
.L7:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L8:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push 1077
    push 557
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L10:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
    push 1
    push 360
    call f_jr_newArray2R ; jsig II&gt;I
    add rsp, 16
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_scale ; jsig I&gt;I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    mov rax, 2250
    sub rax, 0
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    mov rax, 1500
    sub rax, 0
    movsxd rax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-64]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L13:
    xor eax, eax
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L14:
    cmp qword [rbp-88], 0
    jnz .L16
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L16:
    mov qword [rbp-88], 0
    cmp qword [rbp-80], 1
    jl .L17
    jmp .L15
.L17:
    xor eax, eax
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L18:
    cmp qword [rbp-104], 0
    jnz .L20
    mov rax, [rbp-96]
    add rax, 1
    movsxd rax, eax
    mov [rbp-96], rax
.L20:
    mov qword [rbp-104], 0
    cmp qword [rbp-96], 360
    jl .L21
    jmp .L19
.L21:
    push qword [rbp-56]
    push qword [rbp-80]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-96]
    push qword [rbp-72]
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L22:
    jmp .L18
.L19:
    jmp .L14
.L15:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_addRectangleArrayOfArrays_2__hSA__xString_RectangleAA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L23:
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
; jstr 40a2e41cb9e1b82f54a3 19 77 105 110 105 32 83 112 97 99 101 32 73 110 118 97 100 101 114 115
f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addTitleTextObjectAnimations_1__pO__xImageCache: ; jsig II&gt;I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    mov rax, 34
    imul rax, rax, 3
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II&gt;I
    add rsp, 16
    mov [rbp-24], rax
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
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    lea rax, [jlso_40a2e41cb9e1b82f54a3]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_AnimationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_CustomTextAnimationFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TITLE_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TITLE_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>    add rsp, 24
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
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    mov rax, 12
    sub rax, 1
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-24]
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TITLE_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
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
; jstr 145ecac1ed72d5dca324 59 68 101 115 107 116 111 112 32 45 32 76 101 102 116 44 32 82 105 103 104 116 32 116 111 32 109 111 118 101 32 98 97 115 101 44 32 67 116 114 108 32 111 114 32 83 112 97 99 101 32 116 111 32 70 105 114 101 46 32
f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addInstruction1TextObjectAnimations_1__pO__xImageCache: ; jsig II&gt;I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    mov rax, 20
    imul rax, rax, 3
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II&gt;I
    add rsp, 16
    mov [rbp-24], rax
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
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    lea rax, [jlso_145ecac1ed72d5dca324]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_AnimationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_CustomTextAnimationFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION1_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    mov rax, 12
    sub rax, 1
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-24]
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION1_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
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
; jstr 9030f482f49e9a040833 32 84 111 117 99 104 32 111 114 32 112 114 101 115 115 32 97 110 121 32 107 101 121 32 116 111 32 115 116 97 114 116 46
f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addInstruction2TextObjectAnimations_1__pO__xImageCache: ; jsig II&gt;I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    mov rax, 28
    imul rax, rax, 3
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II&gt;I
    add rsp, 16
    mov [rbp-24], rax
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
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    lea rax, [jlso_9030f482f49e9a040833]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_AnimationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_CustomTextAnimationFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION2_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    mov rax, 12
    sub rax, 1
    movsxd rax, eax
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>    mov rcx, rax
    mov rax, [rbp-24]
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION2_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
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
; jstr b7fe69f2141933534da2 27 77 111 98 105 108 101 32 45 32 85 115 101 32 116 111 117 99 104 32 99 111 110 116 114 111 108 115
f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addInstruction1bTextObjectAnimations_1__pO__xImageCache: ; jsig II&gt;I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    mov rax, 20
    imul rax, rax, 3
    movsxd rax, eax
    push rax
    push 2
    call f_jidiv ; jsig II&gt;I
    add rsp, 16
    mov [rbp-24], rax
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
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
    push 0
    lea rax, [jlso_b7fe69f2141933534da2]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_AnimationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_CustomTextAnimationFactory__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-32]
    mov [rbp-32], rax
    push qword [rbp-32]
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
    push 0
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION1B_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_AnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_AnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_BaseAnimationInterfaceFactoryInterfaceComposite__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_2__hSO__xString_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    mov rax, 12
    sub rax, 1
    movsxd rax, eax
    mov rcx, rax
    mov rax, [rbp-24]
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-24]
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION1B_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_addRectangle_2__hSO__xString_Rectangle ; jsig III&gt;I
    add rsp, 24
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
f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isLoadingLevel_1__pI: ; jsig II&gt;I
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
    push qword [rbp-8]
    mov rax, [rbp-16]
    push rax
    call f_ResourceLoadingLevelFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_LOAD_GAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getLevel_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 1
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
    jmp .L4
.L3:
    push qword [rbp-8]
    push qword [rbp+24]
    push qword [rbp-16]
    call f_BaseResourceAnimationInterfaceFactoryInterfaceFactory__m_isLoadingLevel_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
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
f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_isFeature_0: ; jsig I&gt;I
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
    push qword [rbp-8]
    push qword [rbp-16]
    call f_GraphicsFeatureFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_IMAGE_GRAPHICS ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hU ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp-16]
    call f_GraphicsFeatureFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_IMAGE_TO_ARRAY_GRAPHICS ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hU ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp-16]
    call f_OpenGLFeatureFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_OPENGL ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isDefault_1__hU ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jnz .L3
    mov eax, 1
    jmp .L4
.L3:
    xor eax, eax
.L4:
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L5
.L2:
    cmp qword [g_jexc], 0
    je .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L7
.L6:
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L7:
.L5:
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
f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addRectangles_0: ; jsig I&gt;I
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

; jclass GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 extends LazyImageRotationAnimationFactory
; jfield GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 jouter
; jfref GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 jouter:GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
; jouter GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    xor eax, eax
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__initFields: ; jsig I&gt;I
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
f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__new_4: ; jsig IIII&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_LazyImageRotationAnimationFactory__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1
    push jsize_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__uset_jouter ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_LazyImageRotationAnimationFactory__init_3 ; jsig IIII&gt;I
    add rsp, 32
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-16]
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__initFields ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L2:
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
f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__m_setInitialScale_1__pO__xScaleProperties: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 24
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    call f_ScaleProperties__new_0 ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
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
    push qword [rbp-24]
    push qword [rbp-16]
    call f_jgetf_shouldScale ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_shouldScale ; jsig II&gt;I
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
    push qword [rbp-24]
    push qword [rbp-16]
    call f_jgetf_scaleX ; jsig I&gt;I
    add rsp, 8
    imul rax, rax, 116
    movsxd rax, eax
    push rax
    push 100
    call f_jidiv ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jsetf_scaleX ; jsig II&gt;I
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
    push qword [rbp-24]
    push qword [rbp-16]
    call f_jgetf_scaleY ; jsig I&gt;I
    add rsp, 8
    imul rax, rax, 116
    movsxd rax, eax
    push rax
    push 100
    call f_jidiv ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jsetf_scaleY ; jsig II&gt;I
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
    push qword [rbp-24]
    push qword [rbp-16]
    call f_jgetf_scaleWidth ; jsig I&gt;I
    add rsp, 8
    imul rax, rax, 116
    movsxd rax, eax
    push rax
    push 100
    call f_jidiv ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jsetf_scaleWidth ; jsig II&gt;I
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
    push qword [rbp-24]
    push qword [rbp-16]
    call f_jgetf_scaleHeight ; jsig I&gt;I
    add rsp, 8
    imul rax, rax, 116
    movsxd rax, eax
    push rax
    push 100
    call f_jidiv ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jsetf_scaleHeight ; jsig II&gt;I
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
    push qword [rbp+24]
    push qword [rbp-24]
    call f_LazyImageRotationAnimationFactory__m_setInitialScale_1__hO__xScaleProperties ; jsig II&gt;I
    add rsp, 16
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
