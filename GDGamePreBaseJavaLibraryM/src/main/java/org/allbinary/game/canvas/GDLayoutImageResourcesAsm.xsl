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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;objectsGroupsAsString=,Enemy,
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD0SpecialAnimationImageResources extends SpecialAnimation
; jfield GD0SpecialAnimationImageResources imageCopyUtil imageScaleUtil imageCache gdResources platformAssetManager animationInterfaceFactoryInterfaceFactory EnemyImageArrayList Invader1Rectangle Invader1ImageArray Invader1ResourceArray Invader2Rectangle Invader2ImageArray Invader2ResourceArray Invader3Rectangle Invader3ImageArray Invader3ResourceArray ShipRectangle ShipImageArray ShipResourceArray BackgroundRectangle BackgroundImageArray BackgroundResourceArray BulletRectangle BulletImageArray BulletResourceArray LeftRectangle LeftImageArray LeftResourceArray RightRectangle RightImageArray RightResourceArray FireRectangle FireImageArray FireResourceArray ScoreTEXTRectangle ScoreNUMRectangle UFORectangle UFOImageArray UFOResourceArray BombRectangle BombImageArray BombResourceArray CountRectangle BombTextNUMRectangle BaseRectangle BaseImageArray BaseResourceArray
; jreflect GD0SpecialAnimationImageResources imageCopyUtil:18:ImageCopyUtil imageScaleUtil:18:ImageScaleUtil imageCache:18:ImageCache gdResources:18:GDResources platformAssetManager:18:PlatformAssetManager animationInterfaceFactoryInterfaceFactory:18:GD0SpecialAnimationResources EnemyImageArrayList:1:BasicArrayList Invader1Rectangle:1:Rectangle Invader1ImageArray:2:Image[] Invader1ResourceArray:17:String[] Invader2Rectangle:1:Rectangle Invader2ImageArray:2:Image[] Invader2ResourceArray:17:String[] Invader3Rectangle:1:Rectangle Invader3ImageArray:2:Image[] Invader3ResourceArray:17:String[] ShipRectangle:1:Rectangle ShipImageArray:2:Image[] ShipResourceArray:17:String[] BackgroundRectangle:1:Rectangle BackgroundImageArray:2:Image[] BackgroundResourceArray:17:String[] BulletRectangle:1:Rectangle BulletImageArray:2:Image[] BulletResourceArray:17:String[] LeftRectangle:1:Rectangle LeftImageArray:2:Image[] LeftResourceArray:17:String[] RightRectangle:1:Rectangle RightImageArray:2:Image[] RightResourceArray:17:String[] FireRectangle:1:Rectangle FireImageArray:2:Image[] FireResourceArray:17:String[] ScoreTEXTRectangle:1:Rectangle ScoreNUMRectangle:1:Rectangle UFORectangle:1:Rectangle UFOImageArray:2:Image[] UFOResourceArray:17:String[] BombRectangle:1:Rectangle BombImageArray:2:Image[] BombResourceArray:17:String[] CountRectangle:1:Rectangle BombTextNUMRectangle:1:Rectangle BaseRectangle:1:Rectangle BaseImageArray:2:Image[] BaseResourceArray:17:String[]
; jfref GD0SpecialAnimationImageResources imageCopyUtil:ImageCopyUtil imageScaleUtil:ImageScaleUtil imageCache:ImageCache gdResources:GDResources platformAssetManager:PlatformAssetManager animationInterfaceFactoryInterfaceFactory:GD0SpecialAnimationResources EnemyImageArrayList:BasicArrayList Invader1Rectangle:Rectangle Invader1ImageArray:Image[] Invader1ResourceArray:String[] Invader2Rectangle:Rectangle Invader2ImageArray:Image[] Invader2ResourceArray:String[] Invader3Rectangle:Rectangle Invader3ImageArray:Image[] Invader3ResourceArray:String[] ShipRectangle:Rectangle ShipImageArray:Image[] ShipResourceArray:String[] BackgroundRectangle:Rectangle BackgroundImageArray:Image[] BackgroundResourceArray:String[] BulletRectangle:Rectangle BulletImageArray:Image[] BulletResourceArray:String[] LeftRectangle:Rectangle LeftImageArray:Image[] LeftResourceArray:String[] RightRectangle:Rectangle RightImageArray:Image[] RightResourceArray:String[] FireRectangle:Rectangle FireImageArray:Image[] FireResourceArray:String[] ScoreTEXTRectangle:Rectangle ScoreNUMRectangle:Rectangle UFORectangle:Rectangle UFOImageArray:Image[] UFOResourceArray:String[] BombRectangle:Rectangle BombImageArray:Image[] BombResourceArray:String[] CountRectangle:Rectangle BombTextNUMRectangle:Rectangle BaseRectangle:Rectangle BaseImageArray:Image[] BaseResourceArray:String[]
section .data
g_GD0SpecialAnimationImageResources__sinit: dq 0
g_GD0SpecialAnimationImageResources__sv_instance: dq 0
section .text
f_GD0SpecialAnimationImageResources__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD0SpecialAnimationImageResources__clinit ; jsig &gt;I
    push qword [g_GD0SpecialAnimationImageResources__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD0SpecialAnimationImageResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD0SpecialAnimationImageResources__sv_instance]
    push rax
    push qword [rbp+16]
    call f_jr_sset ; jsig II&gt;I
    add rsp, 16
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0SpecialAnimationImageResources__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0SpecialAnimationImageResources__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_SpecialAnimation__clinit ; jsig &gt;I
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
    lea rax, [g_GD0SpecialAnimationImageResources__sv_instance]
    push rax
    call f_NullUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NULL_OBJECT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_sset ; jsig II&gt;I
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
f_GD0SpecialAnimationImageResources__initFields: ; jsig I&gt;I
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
    call f_ImageCopyUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationImageResources__uset_imageCopyUtil ; jsig II&gt;I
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
    call f_ImageScaleUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationImageResources__uset_imageScaleUtil ; jsig II&gt;I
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
    call f_ImageCacheFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationImageResources__uset_imageCache ; jsig II&gt;I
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
    call f_GDResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationImageResources__uset_gdResources ; jsig II&gt;I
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
    call f_PlatformAssetManager__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationImageResources__uset_platformAssetManager ; jsig II&gt;I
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
    call f_GD0SpecialAnimationResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationImageResources__uset_animationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationImageResources__uset_EnemyImageArrayList ; jsig II&gt;I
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
f_GD0SpecialAnimationImageResources__s_getInstanceOrCreate_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0SpecialAnimationImageResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0SpecialAnimationImageResources__sget_instance ; jsig &gt;I
    push rax
    call f_NullUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NULL_OBJECT ; jsig I&gt;I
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
    call f_GD0SpecialAnimationImageResources__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationImageResources__sset_instance ; jsig I&gt;I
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
    jmp .L3
.L1:
    cmp qword [g_jexc], 0
    je .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
.L3:
    push qword [rbp-8]
    call f_GD0SpecialAnimationImageResources__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0SpecialAnimationImageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0SpecialAnimationImageResources__clinit ; jsig &gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0SpecialAnimationImageResources__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0SpecialAnimationImageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_getEnemyWidth_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_EnemyImageArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_getEnemyHeight_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_EnemyImageArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_Invader1Width_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_Invader1ImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_Invader1Height_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_Invader1ImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_Invader2Width_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_Invader2ImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_Invader2Height_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_Invader2ImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_Invader3Width_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_Invader3ImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_Invader3Height_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_Invader3ImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_ShipWidth_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_ShipImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_ShipHeight_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_ShipImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_BackgroundWidth_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_BackgroundImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_BackgroundHeight_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_BackgroundImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_BulletWidth_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_BulletImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_BulletHeight_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_BulletImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_LeftWidth_1__pI: ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    push rbp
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_LeftImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_LeftHeight_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_LeftImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_RightWidth_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_RightImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_RightHeight_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_RightImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_FireWidth_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_FireImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_FireHeight_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_FireImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_UFOWidth_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_UFOImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_UFOHeight_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_UFOImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_BombWidth_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_BombImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_BombHeight_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_BombImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_BaseWidth_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_BaseImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__m_BaseHeight_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationImageResources__uget_BaseImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationImageResources__init_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 160
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp+16]
    call f_AnimationBehavior__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_SpecialAnimation__init_1 ; jsig II&gt;I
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
    call f_GD0SpecialAnimationImageResources__initFields ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hUOU ; jsig IIII&gt;I
    add rsp, 32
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
    call f_PointFactory__s_getInstance_0 ; jsig &gt;I
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    call f_GD0SpecialAnimationImageResources__uget_imageCache ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getHashtableP_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    jz .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L5:
    call f_GD0LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD0LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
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
    mov rax, 1
    mov [rbp-40], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_gdResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_A18_25_SPACE_SHIPS_05__of_org_dallbinary_dgame_dgd_dresource_dGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-64]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_Invader1ResourceArray ; jsig II&gt;I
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
    call f_GD0SpecialAnimationImageResources__uget_imageCache ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_Invader1ResourceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWithKey_1__hS ; jsig II&gt;I
    add rsp, 16
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
    push 0
    mov rax, [rbp-64]
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-72]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_Invader1ImageArray ; jsig II&gt;I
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
    push qword [rbp-24]
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER1_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_Invader1ImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_put_2__hSA ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_Invader1ImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_Invader1ImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD0SpecialAnimationImageResources__uset_Invader1Rectangle ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_gdResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_A18_25_SPACE_SHIPS_29__of_org_dallbinary_dgame_dgd_dresource_dGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-72]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_Invader2ResourceArray ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_imageCache ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_Invader2ResourceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWithKey_1__hS ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
    push 0
    mov rax, [rbp-72]
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-80]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_Invader2ImageArray ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp-24]
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER2_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_Invader2ImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_put_2__hSA ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_Invader2ImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_Invader2ImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD0SpecialAnimationImageResources__uset_Invader2Rectangle ; jsig II&gt;I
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
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_gdResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_A18_25_SPACE_SHIPS_44__of_org_dallbinary_dgame_dgd_dresource_dGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-80]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_Invader3ResourceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L17:
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_imageCache ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_Invader3ResourceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWithKey_1__hS ; jsig II&gt;I
    add rsp, 16
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L18:
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    push 0
    mov rax, [rbp-80]
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-88]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_Invader3ImageArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L19:
    push qword [rbp-24]
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER3_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_Invader3ImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_put_2__hSA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    add rsp, 8
    test rax, rax
    jz .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L20:
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_Invader3ImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_Invader3ImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD0SpecialAnimationImageResources__uset_Invader3Rectangle ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L21:
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_gdResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PLAYER_18_25_SPACE_SHIPS_46__of_org_dallbinary_dgame_dgd_dresource_dGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-88]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_ShipResourceArray ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_imageCache ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_ShipResourceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWithKey_1__hS ; jsig II&gt;I
    add rsp, 16
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-96]
    push 0
    mov rax, [rbp-88]
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-96]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_ShipImageArray ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp-24]
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SHIP_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_ShipImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_put_2__hSA ; jsig III&gt;I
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
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_ShipImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_ShipImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD0SpecialAnimationImageResources__uset_ShipRectangle ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L26
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L26:
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-96]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_gdResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BG_2__of_org_dallbinary_dgame_dgd_dresource_dGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-96]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_BackgroundResourceArray ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_imageCache ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_BackgroundResourceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWithKey_1__hS ; jsig II&gt;I
    add rsp, 16
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L28
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L28:
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
    push 0
    mov rax, [rbp-96]
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-104]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_BackgroundImageArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L29
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L29:
    push qword [rbp-24]
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_BackgroundImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_put_2__hSA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L30
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L30:
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_BackgroundImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_BackgroundImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD0SpecialAnimationImageResources__uset_BackgroundRectangle ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L31
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L31:
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_gdResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LASER__of_org_dallbinary_dgame_dgd_dresource_dGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-104]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_BulletResourceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L32
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L32:
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_imageCache ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_BulletResourceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWithKey_1__hS ; jsig II&gt;I
    add rsp, 16
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L33
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L33:
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-112]
    push 0
    mov rax, [rbp-104]
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-112]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_BulletImageArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L34
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L34:
    push qword [rbp-24]
    push qword [rbp+16]
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    call f_GD0SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BULLET_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_BulletImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_put_2__hSA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L35
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L35:
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_BulletImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_BulletImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD0SpecialAnimationImageResources__uset_BulletRectangle ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L36
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L36:
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-112]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_gdResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LEFT__of_org_dallbinary_dgame_dgd_dresource_dGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-112]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_LeftResourceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L37
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L37:
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_imageCache ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_LeftResourceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWithKey_1__hS ; jsig II&gt;I
    add rsp, 16
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L38
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L38:
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-120], rax
    push qword [rbp-120]
    push 0
    mov rax, [rbp-112]
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-120]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_LeftImageArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L39
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L39:
    push qword [rbp-24]
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LEFT_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_LeftImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_put_2__hSA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L40
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L40:
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_LeftImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_LeftImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD0SpecialAnimationImageResources__uset_LeftRectangle ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L41
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L41:
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-120], rax
    push qword [rbp-120]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_gdResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RIGHT__of_org_dallbinary_dgame_dgd_dresource_dGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-120]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_RightResourceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L42
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L42:
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_imageCache ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_RightResourceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWithKey_1__hS ; jsig II&gt;I
    add rsp, 16
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L43
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L43:
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-128], rax
    push qword [rbp-128]
    push 0
    mov rax, [rbp-120]
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-128]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_RightImageArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L44
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L44:
    push qword [rbp-24]
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RIGHT_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_RightImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_put_2__hSA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L45
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L45:
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_RightImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_RightImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD0SpecialAnimationImageResources__uset_RightRectangle ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L46
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L46:
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-128], rax
    push qword [rbp-128]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_gdResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FIRE__of_org_dallbinary_dgame_dgd_dresource_dGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-128]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_FireResourceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L47
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L47:
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_imageCache ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_FireResourceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWithKey_1__hS ; jsig II&gt;I
    add rsp, 16
    mov [rbp-128], rax
    push qword [rbp-128]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L48
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L48:
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-136], rax
    push qword [rbp-136]
    push 0
    mov rax, [rbp-128]
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-136]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_FireImageArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L49
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L49:
    push qword [rbp-24]
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FIRE_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_FireImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_put_2__hSA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L50
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L50:
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_FireImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_FireImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD0SpecialAnimationImageResources__uset_FireRectangle ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L51
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L51:
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD0SpecialAnimationImageResources__uset_ScoreTEXTRectangle ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L52
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L52:
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD0SpecialAnimationImageResources__uset_ScoreNUMRectangle ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L53
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L53:
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-136], rax
    push qword [rbp-136]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_gdResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SPACESTATION_002__of_org_dallbinary_dgame_dgd_dresource_dGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-136]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_UFOResourceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L54
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L54:
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_imageCache ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_UFOResourceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWithKey_1__hS ; jsig II&gt;I
    add rsp, 16
    mov [rbp-136], rax
    push qword [rbp-136]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L55
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L55:
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-144]
    push 0
    mov rax, [rbp-136]
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-144]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_UFOImageArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L56
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L56:
    push qword [rbp-24]
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFO_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_UFOImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_put_2__hSA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L57
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L57:
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_UFOImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_UFOImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD0SpecialAnimationImageResources__uset_UFORectangle ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L58
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L58:
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-144]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_gdResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMB__of_org_dallbinary_dgame_dgd_dresource_dGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-144]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_BombResourceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L59
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L59:
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_imageCache ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_BombResourceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWithKey_1__hS ; jsig II&gt;I
    add rsp, 16
    mov [rbp-144], rax
    push qword [rbp-144]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L60
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L60:
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-152]
    push 0
    mov rax, [rbp-144]
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-152]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_BombImageArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L61
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L61:
    push qword [rbp-24]
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMB_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_BombImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_put_2__hSA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L62
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L62:
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_BombImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_BombImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD0SpecialAnimationImageResources__uset_BombRectangle ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L63
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L63:
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_Rectangle__new_3 ; jsig III&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    add rsp, 24
    push rax
    call f_GD0SpecialAnimationImageResources__uset_CountRectangle ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L64
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L64:
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD0SpecialAnimationImageResources__uset_BombTextNUMRectangle ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L65
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L65:
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-152]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_gdResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BASE__of_org_dallbinary_dgame_dgd_dresource_dGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-152]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_BaseResourceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L66
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L66:
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_imageCache ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_BaseResourceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWithKey_1__hS ; jsig II&gt;I
    add rsp, 16
    mov [rbp-152], rax
    push qword [rbp-152]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L67
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L67:
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    push 0
    mov rax, [rbp-152]
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-160]
    push rax
    call f_GD0SpecialAnimationImageResources__uset_BaseImageArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L68
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L68:
    push qword [rbp-24]
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BASE_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_BaseImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_put_2__hSA ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L69
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L69:
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_BaseImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_BaseImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD0SpecialAnimationImageResources__uset_BaseRectangle ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L70
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L70:
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_EnemyImageArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_Invader1ImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_1__hA ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L71
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L71:
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_EnemyImageArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_Invader2ImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_1__hA ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L72
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L72:
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_EnemyImageArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationImageResources__uget_Invader3ImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_1__hA ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L73
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L73:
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
f_GD0SpecialAnimationImageResources__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0SpecialAnimationImageResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0SpecialAnimationImageResources
    push jsize_GD0SpecialAnimationImageResources
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0SpecialAnimationImageResources__init_0 ; jsig I&gt;I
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
f_GD0SpecialAnimationImageResources__m_validateSprites_3__pSAA__xString_StringA_ImageA: ; jsig IIII&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 80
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
    call f_CommonSeps__s_getInstance_0 ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp-32]
    call f_jr_alen ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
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
    xor eax, eax
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-64], rax
    xor eax, eax
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L3:
    cmp qword [rbp-80], 0
    jnz .L5
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
.L5:
    mov qword [rbp-80], 0
    mov rax, [rbp-72]
    cmp rax, [rbp-48]
    jl .L6
    jmp .L4
.L6:
    push qword [rbp-64]
    lea rax, [rbp-56]
    push rax
    push qword [rbp-32]
    push qword [rbp-72]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_lset ; jsig III&gt;I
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
    push qword [rbp-56]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jle .L9
    push qword [rbp-56]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jirem ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    je .L9
    mov eax, 1
    jmp .L10
.L9:
    xor eax, eax
.L10:
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp+40]
    call f_GD0SpecialAnimationImageResources__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_StringMaker__new_0 ; jsig &gt;I
    push rax
    push qword [rbp-72]
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-56]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-40]
    call f_jgetf_COLON ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-56]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GD0SpecialAnimationImageResources__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PROCESS ; jsig I&gt;I
    add rsp, 8
    push rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    call f_Exception__new_0 ; jsig &gt;I
    push rax
    call f_jm_put_4__hSOUO ; jsig IIIII&gt;I
    add rsp, 40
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
    jmp .L12
.L8:
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L13:
.L12:
    jmp .L3
.L4:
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

<xsl:template name="fragment9">
<xsl:text>;objectsGroupsAsString=,
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD1SpecialAnimationImageResources extends SpecialAnimation
; jfield GD1SpecialAnimationImageResources imageCopyUtil imageScaleUtil imageCache gdResources platformAssetManager animationInterfaceFactoryInterfaceFactory BackgroundRectangle BackgroundImageArray BackgroundResourceArray TitleRectangle Instruction1Rectangle Instruction2Rectangle Instruction1bRectangle
; jreflect GD1SpecialAnimationImageResources imageCopyUtil:18:ImageCopyUtil imageScaleUtil:18:ImageScaleUtil imageCache:18:ImageCache gdResources:18:GDResources platformAssetManager:18:PlatformAssetManager animationInterfaceFactoryInterfaceFactory:18:GD1SpecialAnimationResources BackgroundRectangle:1:Rectangle BackgroundImageArray:2:Image[] BackgroundResourceArray:17:String[] TitleRectangle:1:Rectangle Instruction1Rectangle:1:Rectangle Instruction2Rectangle:1:Rectangle Instruction1bRectangle:1:Rectangle
; jfref GD1SpecialAnimationImageResources imageCopyUtil:ImageCopyUtil imageScaleUtil:ImageScaleUtil imageCache:ImageCache gdResources:GDResources platformAssetManager:PlatformAssetManager animationInterfaceFactoryInterfaceFactory:GD1SpecialAnimationResources BackgroundRectangle:Rectangle BackgroundImageArray:Image[] BackgroundResourceArray:String[] TitleRectangle:Rectangle Instruction1Rectangle:Rectangle Instruction2Rectangle:Rectangle Instruction1bRectangle:Rectangle
section .data
g_GD1SpecialAnimationImageResources__sinit: dq 0
g_GD1SpecialAnimationImageResources__sv_instance: dq 0
section .text
f_GD1SpecialAnimationImageResources__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD1SpecialAnimationImageResources__clinit ; jsig &gt;I
    push qword [g_GD1SpecialAnimationImageResources__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationImageResources__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD1SpecialAnimationImageResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD1SpecialAnimationImageResources__sv_instance]
    push rax
    push qword [rbp+16]
    call f_jr_sset ; jsig II&gt;I
    add rsp, 16
.L0:
    mov rax, [rbp+16]
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationImageResources__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD1SpecialAnimationImageResources__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD1SpecialAnimationImageResources__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_SpecialAnimation__clinit ; jsig &gt;I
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
    lea rax, [g_GD1SpecialAnimationImageResources__sv_instance]
    push rax
    call f_NullUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NULL_OBJECT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_sset ; jsig II&gt;I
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
f_GD1SpecialAnimationImageResources__initFields: ; jsig I&gt;I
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
    call f_ImageCopyUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationImageResources__uset_imageCopyUtil ; jsig II&gt;I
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
    call f_ImageScaleUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationImageResources__uset_imageScaleUtil ; jsig II&gt;I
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
    call f_ImageCacheFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationImageResources__uset_imageCache ; jsig II&gt;I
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
    call f_GDResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationImageResources__uset_gdResources ; jsig II&gt;I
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
    call f_PlatformAssetManager__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationImageResources__uset_platformAssetManager ; jsig II&gt;I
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
    call f_GD1SpecialAnimationResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationImageResources__uset_animationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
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
f_GD1SpecialAnimationImageResources__s_getInstanceOrCreate_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD1SpecialAnimationImageResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD1SpecialAnimationImageResources__sget_instance ; jsig &gt;I
    push rax
    call f_NullUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NULL_OBJECT ; jsig I&gt;I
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
    call f_GD1SpecialAnimationImageResources__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationImageResources__sset_instance ; jsig I&gt;I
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
    jmp .L3
.L1:
    cmp qword [g_jexc], 0
    je .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
.L3:
    push qword [rbp-8]
    call f_GD1SpecialAnimationImageResources__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD1SpecialAnimationImageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationImageResources__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD1SpecialAnimationImageResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD1SpecialAnimationImageResources__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD1SpecialAnimationImageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationImageResources__m_BackgroundWidth_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD1SpecialAnimationImageResources__uget_BackgroundImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationImageResources__m_BackgroundHeight_1__pI: ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD1SpecialAnimationImageResources__uget_BackgroundImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationImageResources__init_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 72
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp+16]
    call f_AnimationBehavior__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_SpecialAnimation__init_1 ; jsig II&gt;I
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
    call f_GD1SpecialAnimationImageResources__initFields ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L2
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    add rsp, 16
    jmp .ret
.L2:
    push qword [rbp+16]
    call f_GD1SpecialAnimationImageResources__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationImageResources__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationImageResources__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hUOU ; jsig IIII&gt;I
    add rsp, 32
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
    call f_PointFactory__s_getInstance_0 ; jsig &gt;I
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    call f_GD1SpecialAnimationImageResources__uget_imageCache ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getHashtableP_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    call f_GD1LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD1LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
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
    mov rax, 1
    mov [rbp-40], rax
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
    mov [rbp-48], rax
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
    xor eax, eax
    mov [rbp-56], rax
    push qword [rbp+16]
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-64], rax
    push qword [rbp-64]
    push 0
    push qword [rbp+16]
    call f_GD1SpecialAnimationImageResources__uget_gdResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BG_2__of_org_dallbinary_dgame_dgd_dresource_dGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-64]
    push rax
    call f_GD1SpecialAnimationImageResources__uset_BackgroundResourceArray ; jsig II&gt;I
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
    call f_GD1SpecialAnimationImageResources__uget_imageCache ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationImageResources__uget_BackgroundResourceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWithKey_1__hS ; jsig II&gt;I
    add rsp, 16
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
    push 0
    mov rax, [rbp-64]
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-72]
    push rax
    call f_GD1SpecialAnimationImageResources__uset_BackgroundImageArray ; jsig II&gt;I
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
    push qword [rbp-24]
    push qword [rbp+16]
    call f_GD1SpecialAnimationImageResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_IMAGE_ARRAY_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationImageResources__uget_BackgroundImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_put_2__hSA ; jsig III&gt;I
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
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationImageResources__uget_BackgroundImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationImageResources__uget_BackgroundImageArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD1SpecialAnimationImageResources__uset_BackgroundRectangle ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD1SpecialAnimationImageResources__uset_TitleRectangle ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD1SpecialAnimationImageResources__uset_Instruction1Rectangle ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD1SpecialAnimationImageResources__uset_Instruction2Rectangle ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp-16]
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push 0
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_GD1SpecialAnimationImageResources__uset_Instruction1bRectangle ; jsig II&gt;I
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
f_GD1SpecialAnimationImageResources__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD1SpecialAnimationImageResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1SpecialAnimationImageResources
    push jsize_GD1SpecialAnimationImageResources
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD1SpecialAnimationImageResources__init_0 ; jsig I&gt;I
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
f_GD1SpecialAnimationImageResources__m_validateSprites_3__pSAA__xString_StringA_ImageA: ; jsig IIII&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 80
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
    call f_CommonSeps__s_getInstance_0 ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp-32]
    call f_jr_alen ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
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
    xor eax, eax
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-64], rax
    xor eax, eax
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L3:
    cmp qword [rbp-80], 0
    jnz .L5
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>.L5:
    mov qword [rbp-80], 0
    mov rax, [rbp-72]
    cmp rax, [rbp-48]
    jl .L6
    jmp .L4
.L6:
    push qword [rbp-64]
    lea rax, [rbp-56]
    push rax
    push qword [rbp-32]
    push qword [rbp-72]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_lset ; jsig III&gt;I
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
    push qword [rbp-56]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jle .L9
    push qword [rbp-56]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jirem ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    je .L9
    mov eax, 1
    jmp .L10
.L9:
    xor eax, eax
.L10:
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp+40]
    call f_GD1SpecialAnimationImageResources__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_StringMaker__new_0 ; jsig &gt;I
    push rax
    push qword [rbp-72]
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-56]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-40]
    call f_jgetf_COLON ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-56]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    push qword [rbp+40]
    call f_GD1SpecialAnimationImageResources__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PROCESS ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Exception__new_0 ; jsig &gt;I
    push rax
    call f_jm_put_4__hSOUO ; jsig IIIII&gt;I
    add rsp, 40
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
    jmp .L12
.L8:
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L13:
.L12:
    jmp .L3
.L4:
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
