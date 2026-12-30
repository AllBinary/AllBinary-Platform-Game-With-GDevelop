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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;objectsGroupsAsString=,Enemy,
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD0SpecialAnimationGDResources extends SpecialAnimation
; jfield GD0SpecialAnimationGDResources pointFactory basicColorUtil smallBasicColorCacheFactory globals specialAnimationResources animationInterfaceFactoryInterfaceFactory EnemyGDGameLayerFactoryList Invader1AnimationInterfaceFactoryInterfaceArray Invader1ProceduralAnimationInterfaceFactoryInterfaceArray Invader1LayerInfo Invader1RectangleArrayOfArrays Invader2AnimationInterfaceFactoryInterfaceArray Invader2ProceduralAnimationInterfaceFactoryInterfaceArray Invader2LayerInfo Invader2RectangleArrayOfArrays Invader3AnimationInterfaceFactoryInterfaceArray Invader3ProceduralAnimationInterfaceFactoryInterfaceArray Invader3LayerInfo Invader3RectangleArrayOfArrays ShipAnimationInterfaceFactoryInterfaceArray ShipProceduralAnimationInterfaceFactoryInterfaceArray ShipLayerInfo ShipRectangleArrayOfArrays BackgroundAnimationInterfaceFactoryInterfaceArray BackgroundProceduralAnimationInterfaceFactoryInterfaceArray BackgroundLayerInfo BackgroundRectangleArrayOfArrays BulletAnimationInterfaceFactoryInterfaceArray BulletProceduralAnimationInterfaceFactoryInterfaceArray BulletLayerInfo BulletRectangleArrayOfArrays LeftAnimationInterfaceFactoryInterfaceArray LeftProceduralAnimationInterfaceFactoryInterfaceArray LeftLayerInfo LeftRectangleArrayOfArrays RightAnimationInterfaceFactoryInterfaceArray RightProceduralAnimationInterfaceFactoryInterfaceArray RightLayerInfo RightRectangleArrayOfArrays FireAnimationInterfaceFactoryInterfaceArray FireProceduralAnimationInterfaceFactoryInterfaceArray FireLayerInfo FireRectangleArrayOfArrays ScoreTEXTAnimationInterfaceFactoryInterfaceArray ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray ScoreTEXTLayerInfo ScoreTEXTRectangleArrayOfArrays ScoreNUMAnimationInterfaceFactoryInterfaceArray ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray ScoreNUMLayerInfo ScoreNUMRectangleArrayOfArrays UFOAnimationInterfaceFactoryInterfaceArray UFOProceduralAnimationInterfaceFactoryInterfaceArray UFOLayerInfo UFORectangleArrayOfArrays BombAnimationInterfaceFactoryInterfaceArray BombProceduralAnimationInterfaceFactoryInterfaceArray BombLayerInfo BombRectangleArrayOfArrays CountAnimationInterfaceFactoryInterfaceArray CountProceduralAnimationInterfaceFactoryInterfaceArray CountLayerInfo CountRectangleArrayOfArrays BombTextNUMAnimationInterfaceFactoryInterfaceArray BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray BombTextNUMLayerInfo BombTextNUMRectangleArrayOfArrays BaseAnimationInterfaceFactoryInterfaceArray BaseProceduralAnimationInterfaceFactoryInterfaceArray BaseLayerInfo BaseRectangleArrayOfArrays Invader1GDGameLayerFactory Invader2GDGameLayerFactory Invader3GDGameLayerFactory ShipGDGameLayerFactory BackgroundGDGameLayerFactory BulletGDGameLayerFactory LeftGDGameLayerFactory RightGDGameLayerFactory FireGDGameLayerFactory ScoreTEXTGDGameLayerFactory ScoreNUMGDGameLayerFactory UFOGDGameLayerFactory BombGDGameLayerFactory CountGDGameLayerFactory BombTextNUMGDGameLayerFactory BaseGDGameLayerFactory
; jreflect GD0SpecialAnimationGDResources pointFactory:18:PointFactory basicColorUtil:18:BasicColorUtil smallBasicColorCacheFactory:18:SmallBasicColorCacheFactory globals:18:GD0SpecialAnimationGlobals specialAnimationResources:18:GD0SpecialAnimationResources animationInterfaceFactoryInterfaceFactory:18:GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory EnemyGDGameLayerFactoryList:17:BasicArrayList Invader1AnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] Invader1ProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] Invader1LayerInfo:17:Rectangle Invader1RectangleArrayOfArrays:17:Rectangle[][] Invader2AnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] Invader2ProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] Invader2LayerInfo:17:Rectangle Invader2RectangleArrayOfArrays:17:Rectangle[][] Invader3AnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] Invader3ProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] Invader3LayerInfo:17:Rectangle Invader3RectangleArrayOfArrays:17:Rectangle[][] ShipAnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] ShipProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] ShipLayerInfo:17:Rectangle ShipRectangleArrayOfArrays:17:Rectangle[][] BackgroundAnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] BackgroundProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] BackgroundLayerInfo:17:Rectangle BackgroundRectangleArrayOfArrays:17:Rectangle[][] BulletAnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] BulletProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] BulletLayerInfo:17:Rectangle BulletRectangleArrayOfArrays:17:Rectangle[][] LeftAnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] LeftProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] LeftLayerInfo:17:Rectangle LeftRectangleArrayOfArrays:17:Rectangle[][] RightAnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] RightProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] RightLayerInfo:17:Rectangle RightRectangleArrayOfArrays:17:Rectangle[][] FireAnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] FireProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] FireLayerInfo:17:Rectangle FireRectangleArrayOfArrays:17:Rectangle[][] ScoreTEXTAnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] ScoreTEXTLayerInfo:17:Rectangle ScoreTEXTRectangleArrayOfArrays:17:Rectangle[][] ScoreNUMAnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] ScoreNUMLayerInfo:17:Rectangle ScoreNUMRectangleArrayOfArrays:17:Rectangle[][] UFOAnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] UFOProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] UFOLayerInfo:17:Rectangle UFORectangleArrayOfArrays:17:Rectangle[][] BombAnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] BombProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] BombLayerInfo:17:Rectangle BombRectangleArrayOfArrays:17:Rectangle[][] CountAnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] CountProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] CountLayerInfo:17:Rectangle CountRectangleArrayOfArrays:17:Rectangle[][] BombTextNUMAnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] BombTextNUMLayerInfo:17:Rectangle BombTextNUMRectangleArrayOfArrays:17:Rectangle[][] BaseAnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] BaseProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] BaseLayerInfo:17:Rectangle BaseRectangleArrayOfArrays:17:Rectangle[][] Invader1GDGameLayerFactory:1:GDGameLayerFactory Invader2GDGameLayerFactory:1:GDGameLayerFactory Invader3GDGameLayerFactory:1:GDGameLayerFactory ShipGDGameLayerFactory:1:GDGameLayerFactory BackgroundGDGameLayerFactory:1:GDGameLayerFactory BulletGDGameLayerFactory:1:GDGameLayerFactory LeftGDGameLayerFactory:1:GDGameLayerFactory RightGDGameLayerFactory:1:GDGameLayerFactory FireGDGameLayerFactory:1:GDGameLayerFactory ScoreTEXTGDGameLayerFactory:1:GDGameLayerFactory ScoreNUMGDGameLayerFactory:1:GDGameLayerFactory UFOGDGameLayerFactory:1:GDGameLayerFactory BombGDGameLayerFactory:1:GDGameLayerFactory CountGDGameLayerFactory:1:GDGameLayerFactory BombTextNUMGDGameLayerFactory:1:GDGameLayerFactory BaseGDGameLayerFactory:1:GDGameLayerFactory
; jfref GD0SpecialAnimationGDResources pointFactory:PointFactory basicColorUtil:BasicColorUtil smallBasicColorCacheFactory:SmallBasicColorCacheFactory globals:GD0SpecialAnimationGlobals specialAnimationResources:GD0SpecialAnimationResources animationInterfaceFactoryInterfaceFactory:GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory EnemyGDGameLayerFactoryList:BasicArrayList Invader1AnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] Invader1ProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] Invader1LayerInfo:Rectangle Invader1RectangleArrayOfArrays:Rectangle[][] Invader2AnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] Invader2ProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] Invader2LayerInfo:Rectangle Invader2RectangleArrayOfArrays:Rectangle[][] Invader3AnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] Invader3ProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] Invader3LayerInfo:Rectangle Invader3RectangleArrayOfArrays:Rectangle[][] ShipAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] ShipProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] ShipLayerInfo:Rectangle ShipRectangleArrayOfArrays:Rectangle[][] BackgroundAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] BackgroundProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] BackgroundLayerInfo:Rectangle BackgroundRectangleArrayOfArrays:Rectangle[][] BulletAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] BulletProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] BulletLayerInfo:Rectangle BulletRectangleArrayOfArrays:Rectangle[][] LeftAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] LeftProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] LeftLayerInfo:Rectangle LeftRectangleArrayOfArrays:Rectangle[][] RightAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] RightProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] RightLayerInfo:Rectangle RightRectangleArrayOfArrays:Rectangle[][] FireAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] FireProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] FireLayerInfo:Rectangle FireRectangleArrayOfArrays:Rectangle[][] ScoreTEXTAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] ScoreTEXTLayerInfo:Rectangle ScoreTEXTRectangleArrayOfArrays:Rectangle[][] ScoreNUMAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] ScoreNUMLayerInfo:Rectangle ScoreNUMRectangleArrayOfArrays:Rectangle[][] UFOAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] UFOProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] UFOLayerInfo:Rectangle UFORectangleArrayOfArrays:Rectangle[][] BombAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] BombProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] BombLayerInfo:Rectangle BombRectangleArrayOfArrays:Rectangle[][] CountAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] CountProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] CountLayerInfo:Rectangle CountRectangleArrayOfArrays:Rectangle[][] BombTextNUMAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] BombTextNUMLayerInfo:Rectangle BombTextNUMRectangleArrayOfArrays:Rectangle[][] BaseAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] BaseProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] BaseLayerInfo:Rectangle BaseRectangleArrayOfArrays:Rectangle[][] Invader1GDGameLayerFactory:GDGameLayerFactory Invader2GDGameLayerFactory:GDGameLayerFactory Invader3GDGameLayerFactory:GDGameLayerFactory ShipGDGameLayerFactory:GDGameLayerFactory BackgroundGDGameLayerFactory:GDGameLayerFactory BulletGDGameLayerFactory:GDGameLayerFactory LeftGDGameLayerFactory:GDGameLayerFactory RightGDGameLayerFactory:GDGameLayerFactory FireGDGameLayerFactory:GDGameLayerFactory ScoreTEXTGDGameLayerFactory:GDGameLayerFactory ScoreNUMGDGameLayerFactory:GDGameLayerFactory UFOGDGameLayerFactory:GDGameLayerFactory BombGDGameLayerFactory:GDGameLayerFactory CountGDGameLayerFactory:GDGameLayerFactory BombTextNUMGDGameLayerFactory:GDGameLayerFactory BaseGDGameLayerFactory:GDGameLayerFactory
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>section .data
g_GD0SpecialAnimationGDResources__sinit: dq 0
g_GD0SpecialAnimationGDResources__sv_instance: dq 0
section .text
f_GD0SpecialAnimationGDResources__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD0SpecialAnimationGDResources__clinit ; jsig &gt;I
    push qword [g_GD0SpecialAnimationGDResources__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationGDResources__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD0SpecialAnimationGDResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD0SpecialAnimationGDResources__sv_instance]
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
f_GD0SpecialAnimationGDResources__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0SpecialAnimationGDResources__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0SpecialAnimationGDResources__sinit], 1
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
    lea rax, [g_GD0SpecialAnimationGDResources__sv_instance]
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
f_GD0SpecialAnimationGDResources__initFields: ; jsig I&gt;I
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
    call f_GD0SpecialAnimationGDResources__uset_pointFactory ; jsig II&gt;I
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
    call f_BasicColorUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_basicColorUtil ; jsig II&gt;I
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
    call f_SmallBasicColorCacheFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_smallBasicColorCacheFactory ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_globals ; jsig II&gt;I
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
    call f_GD0SpecialAnimationResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_specialAnimationResources ; jsig II&gt;I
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
    call f_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_animationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGDResources__uset_EnemyGDGameLayerFactoryList ; jsig II&gt;I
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
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_Invader1GDGameLayerFactory ; jsig II&gt;I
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
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_Invader2GDGameLayerFactory ; jsig II&gt;I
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
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_Invader3GDGameLayerFactory ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_ShipGDGameLayerFactory ; jsig II&gt;I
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
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BackgroundGDGameLayerFactory ; jsig II&gt;I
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
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BulletGDGameLayerFactory ; jsig II&gt;I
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
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_LeftGDGameLayerFactory ; jsig II&gt;I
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
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_RightGDGameLayerFactory ; jsig II&gt;I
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
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_FireGDGameLayerFactory ; jsig II&gt;I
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
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_ScoreTEXTGDGameLayerFactory ; jsig II&gt;I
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
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_ScoreNUMGDGameLayerFactory ; jsig II&gt;I
    add rsp, 16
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
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_UFOGDGameLayerFactory ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BombGDGameLayerFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L20:
    push qword [rbp+16]
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_CountGDGameLayerFactory ; jsig II&gt;I
    add rsp, 16
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    push qword [rbp-8]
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
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BombTextNUMGDGameLayerFactory ; jsig II&gt;I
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
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BaseGDGameLayerFactory ; jsig II&gt;I
    add rsp, 16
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
f_GD0SpecialAnimationGDResources__s_getInstanceOrCreate_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0SpecialAnimationGDResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0SpecialAnimationGDResources__sget_instance ; jsig &gt;I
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
    call f_GD0SpecialAnimationGDResources__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources__sset_instance ; jsig I&gt;I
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
    call f_GD0SpecialAnimationGDResources__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0SpecialAnimationGDResources ; jsig I&gt;I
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
f_GD0SpecialAnimationGDResources__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0SpecialAnimationGDResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0SpecialAnimationGDResources__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0SpecialAnimationGDResources ; jsig I&gt;I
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
f_GD0SpecialAnimationGDResources__init_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 472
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
    call f_GD0SpecialAnimationGDResources__initFields ; jsig I&gt;I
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
    call f_GD0SpecialAnimationGDResources__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_commonStrings ; jsig I&gt;I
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
    call f_GDConfig__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD0LayoutUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getScaleThreed_1__hD__xfloat ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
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
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jm_init_1__hI__xint ; jsig II&gt;I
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
    xor eax, eax
    mov [rbp-24], rax
    xor eax, eax
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    xor eax, eax
    mov [rbp-48], rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER1_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    push qword [rbp+16]
    push qword [rbp-56]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_Invader1AnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER1_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-64]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER1_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_Invader1LayerInfo ; jsig II&gt;I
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER1_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_Invader1RectangleArrayOfArrays ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-72], rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    push qword [rbp-72]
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
    push qword [rbp+16]
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader1GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader1GDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 2
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EnemyGroupInterface__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-80]
    push 1
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader1GroupInterface__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-80]
    push rax
    push qword [rbp-72]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_Invader1AnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_Invader1LayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_Invader1RectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDRotationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDCustomGameLayerFactory__new_10 ; jsig IIIIIIIIII&gt;I
    add rsp, 80
    push rax
    call f_GD0SpecialAnimationGDResources__uset_Invader1GDGameLayerFactory ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER2_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-80]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_Invader2AnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER2_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-88]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER2_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_Invader2LayerInfo ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER2_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_Invader2RectangleArrayOfArrays ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L20:
    push qword [rbp+16]
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader2GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader2GDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 2
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EnemyGroupInterface__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-104]
    push 1
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader2GroupInterface__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-104]
    push rax
    push qword [rbp-96]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_Invader2AnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_Invader2LayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_Invader2RectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDRotationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDCustomGameLayerFactory__new_10 ; jsig IIIIIIIIII&gt;I
    add rsp, 80
    push rax
    call f_GD0SpecialAnimationGDResources__uset_Invader2GDGameLayerFactory ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER3_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-104]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_Invader3AnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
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
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER3_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-112]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+16]
    push qword [rbp-112]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER3_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_Invader3LayerInfo ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INVADER3_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_Invader3RectangleArrayOfArrays ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-120], rax
    push qword [rbp-120]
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
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader3GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader3GDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 2
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-128], rax
    push qword [rbp-128]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EnemyGroupInterface__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-128]
    push 1
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader3GroupInterface__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-128]
    push rax
    push qword [rbp-120]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_Invader3AnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_Invader3LayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_Invader3RectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDRotationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDCustomGameLayerFactory__new_10 ; jsig IIIIIIIIII&gt;I
    add rsp, 80
    push rax
    call f_GD0SpecialAnimationGDResources__uset_Invader3GDGameLayerFactory ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SHIP_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-128], rax
    push qword [rbp-128]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-128]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_ShipAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SHIP_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-136], rax
    push qword [rbp-136]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-136]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_ShipProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SHIP_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_ShipLayerInfo ; jsig II&gt;I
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SHIP_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_ShipRectangleArrayOfArrays ; jsig II&gt;I
    add rsp, 16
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-144], rax
    push qword [rbp-144]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ShipGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ShipGDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-152]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ShipGroupInterface__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-152]
    push rax
    push qword [rbp-144]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_ShipAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_ShipProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_ShipLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_ShipRectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDRotationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDCustomGameLayerFactory__new_10 ; jsig IIIIIIIIII&gt;I
    add rsp, 80
    push rax
    call f_GD0SpecialAnimationGDResources__uset_ShipGDGameLayerFactory ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-152]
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
    push qword [rbp-152]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BackgroundAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-160]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BackgroundLayerInfo ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BackgroundRectangleArrayOfArrays ; jsig II&gt;I
    add rsp, 16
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-168], rax
    push qword [rbp-168]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+16]
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-176], rax
    push qword [rbp-176]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGroupInterface__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-176]
    push rax
    push qword [rbp-168]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BackgroundAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BackgroundLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BackgroundRectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDRotationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDCustomGameLayerFactory__new_10 ; jsig IIIIIIIIII&gt;I
    add rsp, 80
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BackgroundGDGameLayerFactory ; jsig II&gt;I
    add rsp, 16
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
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BULLET_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-176]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BulletAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BULLET_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-184], rax
    push qword [rbp-184]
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
    push qword [rbp-184]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BulletProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BULLET_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BulletLayerInfo ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BULLET_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BulletRectangleArrayOfArrays ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-192], rax
    push qword [rbp-192]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BulletGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BulletGDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-200], rax
    push qword [rbp-200]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BulletGroupInterface__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-200]
    push rax
    push qword [rbp-192]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BulletAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BulletProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BulletLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BulletRectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDRotationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDCustomGameLayerFactory__new_10 ; jsig IIIIIIIIII&gt;I
    add rsp, 80
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BulletGDGameLayerFactory ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LEFT_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-200], rax
    push qword [rbp-200]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-200]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_LeftAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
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
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LEFT_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-208], rax
    push qword [rbp-208]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+16]
    push qword [rbp-208]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_LeftProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LEFT_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_LeftLayerInfo ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LEFT_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_LeftRectangleArrayOfArrays ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-216], rax
    push qword [rbp-216]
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
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LeftGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LeftGDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-224], rax
    push qword [rbp-224]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LeftGroupInterface__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-224]
    push rax
    push qword [rbp-216]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_LeftAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_LeftProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_LeftLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_LeftRectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDRotationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDCustomGameLayerFactory__new_10 ; jsig IIIIIIIIII&gt;I
    add rsp, 80
    push rax
    call f_GD0SpecialAnimationGDResources__uset_LeftGDGameLayerFactory ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RIGHT_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-224], rax
    push qword [rbp-224]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-224]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_RightAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RIGHT_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-232], rax
    push qword [rbp-232]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-232]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_RightProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RIGHT_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_RightLayerInfo ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RIGHT_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_RightRectangleArrayOfArrays ; jsig II&gt;I
    add rsp, 16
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-240], rax
    push qword [rbp-240]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+16]
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RightGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RightGDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-248], rax
    push qword [rbp-248]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RightGroupInterface__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-248]
    push rax
    push qword [rbp-240]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_RightAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_RightProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_RightLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_RightRectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDRotationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDCustomGameLayerFactory__new_10 ; jsig IIIIIIIIII&gt;I
    add rsp, 80
    push rax
    call f_GD0SpecialAnimationGDResources__uset_RightGDGameLayerFactory ; jsig II&gt;I
    add rsp, 16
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
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FIRE_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-248], rax
    push qword [rbp-248]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    add rsp, 8
    test rax, rax
    jz .L70
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L70:
    push qword [rbp+16]
    push qword [rbp-248]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_FireAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FIRE_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-256], rax
    push qword [rbp-256]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-256]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_FireProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FIRE_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_FireLayerInfo ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L74
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L74:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FIRE_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_FireRectangleArrayOfArrays ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L75
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L75:
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-264], rax
    push qword [rbp-264]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L76
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L76:
    push qword [rbp+16]
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FireGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FireGDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-272], rax
    push qword [rbp-272]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FireGroupInterface__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-272]
    push rax
    push qword [rbp-264]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_FireAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_FireProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_FireLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_FireRectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDRotationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDCustomGameLayerFactory__new_10 ; jsig IIIIIIIIII&gt;I
    add rsp, 80
    push rax
    call f_GD0SpecialAnimationGDResources__uset_FireGDGameLayerFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L77
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L77:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SCORETEXT_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-272], rax
    push qword [rbp-272]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L78
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L78:
    push qword [rbp+16]
    push qword [rbp-272]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_ScoreTEXTAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L79
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L79:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SCORETEXT_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-280], rax
    push qword [rbp-280]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L80
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L80:
    push qword [rbp+16]
    push qword [rbp-280]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L81
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L81:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SCORETEXT_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_ScoreTEXTLayerInfo ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L82
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L82:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SCORETEXT_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_ScoreTEXTRectangleArrayOfArrays ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>    add rsp, 8
    test rax, rax
    jz .L83
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L83:
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-288], rax
    push qword [rbp-288]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L84
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L84:
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_basicColorUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push 255
    push 255
    push 255
    push 255
    call f_jm_getARGB_4__hIIII ; jsig IIIII&gt;I
    add rsp, 40
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L85
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L85:
    push qword [rbp-40]
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_smallBasicColorCacheFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_getAndOrCreate_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L86
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L86:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_ScoreTEXTAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_CustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
    mov [rbp-296], rax
    push qword [rbp-296]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L87
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L87:
    push qword [rbp-296]
    push qword [rbp-32]
    call f_jsetf_basicColor ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L88
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L88:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_ScoreTEXTLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-296]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setWidth_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L89
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L89:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_ScoreTEXTLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-296]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setHeight_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L90
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L90:
    push qword [rbp+16]
    push qword [rbp+16]
    push qword [rbp-296]
    push qword [rbp-16]
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTGDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-304], rax
    push qword [rbp-304]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTGroupInterface__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-304]
    push rax
    push qword [rbp-288]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_ScoreTEXTAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_ScoreTEXTLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_ScoreTEXTRectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDAnimationBehaviorBaseFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources_1__new_13 ; jsig IIIIIIIIIIIII&gt;I
    add rsp, 104
    push rax
    call f_GD0SpecialAnimationGDResources__uset_ScoreTEXTGDGameLayerFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L91
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L91:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SCORENUM_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-304], rax
    push qword [rbp-304]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L92
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L92:
    push qword [rbp+16]
    push qword [rbp-304]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_ScoreNUMAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L93
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L93:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SCORENUM_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-312], rax
    push qword [rbp-312]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L94
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L94:
    push qword [rbp+16]
    push qword [rbp-312]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L95
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L95:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SCORENUM_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_ScoreNUMLayerInfo ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L96
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L96:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SCORENUM_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_ScoreNUMRectangleArrayOfArrays ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L97
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L97:
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-320], rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    push qword [rbp-320]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L98
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L98:
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_basicColorUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push 255
    push 255
    push 255
    push 255
    call f_jm_getARGB_4__hIIII ; jsig IIIII&gt;I
    add rsp, 40
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L99
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L99:
    push qword [rbp-40]
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_smallBasicColorCacheFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_getAndOrCreate_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L100
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L100:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_ScoreNUMAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_CustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
    mov [rbp-328], rax
    push qword [rbp-328]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L101
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L101:
    push qword [rbp-328]
    push qword [rbp-32]
    call f_jsetf_basicColor ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L102
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L102:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_ScoreNUMLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-328]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setWidth_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L103
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L103:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_ScoreNUMLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-328]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setHeight_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L104
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L104:
    push qword [rbp+16]
    push qword [rbp+16]
    push qword [rbp-328]
    push qword [rbp-16]
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMGDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-336], rax
    push qword [rbp-336]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMGroupInterface__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-336]
    push rax
    push qword [rbp-320]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_ScoreNUMAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_ScoreNUMLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_ScoreNUMRectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDAnimationBehaviorBaseFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources_2__new_13 ; jsig IIIIIIIIIIIII&gt;I
    add rsp, 104
    push rax
    call f_GD0SpecialAnimationGDResources__uset_ScoreNUMGDGameLayerFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L105
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L105:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFO_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-336], rax
    push qword [rbp-336]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L106
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L106:
    push qword [rbp+16]
    push qword [rbp-336]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_UFOAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L107
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L107:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFO_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-344], rax
    push qword [rbp-344]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L108
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L108:
    push qword [rbp+16]
    push qword [rbp-344]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_UFOProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L109
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L109:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFO_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_UFOLayerInfo ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L110
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L110:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFO_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_UFORectangleArrayOfArrays ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L111
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L111:
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-352], rax
    push qword [rbp-352]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L112
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>    jmp .ret
.L112:
    push qword [rbp+16]
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFOGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFOGDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-360], rax
    push qword [rbp-360]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFOGroupInterface__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-360]
    push rax
    push qword [rbp-352]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_UFOAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_UFOProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_UFOLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_UFORectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDRotationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDCustomGameLayerFactory__new_10 ; jsig IIIIIIIIII&gt;I
    add rsp, 80
    push rax
    call f_GD0SpecialAnimationGDResources__uset_UFOGDGameLayerFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L113
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L113:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMB_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-360], rax
    push qword [rbp-360]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L114
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L114:
    push qword [rbp+16]
    push qword [rbp-360]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BombAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L115
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L115:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMB_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-368], rax
    push qword [rbp-368]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L116
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L116:
    push qword [rbp+16]
    push qword [rbp-368]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BombProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L117
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L117:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMB_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BombLayerInfo ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L118
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L118:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMB_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BombRectangleArrayOfArrays ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L119
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L119:
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-376], rax
    push qword [rbp-376]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L120
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L120:
    push qword [rbp+16]
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombGDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-384], rax
    push qword [rbp-384]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombGroupInterface__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-384]
    push rax
    push qword [rbp-376]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BombAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BombProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BombLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BombRectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDRotationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDCustomGameLayerFactory__new_10 ; jsig IIIIIIIIII&gt;I
    add rsp, 80
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BombGDGameLayerFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L121
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L121:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_COUNT_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-384], rax
    push qword [rbp-384]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L122
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L122:
    push qword [rbp+16]
    push qword [rbp-384]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_CountAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L123
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L123:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_COUNT_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-392], rax
    push qword [rbp-392]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L124
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L124:
    push qword [rbp+16]
    push qword [rbp-392]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_CountProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L125
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L125:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_COUNT_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_CountLayerInfo ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L126
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L126:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_COUNT_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_CountRectangleArrayOfArrays ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L127
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L127:
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-400], rax
    push qword [rbp-400]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L128
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L128:
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_basicColorUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push 255
    push 255
    push 255
    push 255
    call f_jm_getARGB_4__hIIII ; jsig IIIII&gt;I
    add rsp, 40
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L129
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L129:
    push qword [rbp-40]
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_smallBasicColorCacheFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_getAndOrCreate_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L130
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L130:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_CountAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_CustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
    mov [rbp-408], rax
    push qword [rbp-408]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L131
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L131:
    push qword [rbp-408]
    push qword [rbp-32]
    call f_jsetf_basicColor ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L132
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L132:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_CountLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-408]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setWidth_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L133
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L133:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_CountLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-408]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setHeight_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L134
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L134:
    push qword [rbp+16]
    push qword [rbp+16]
    push qword [rbp-408]
    push qword [rbp-16]
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountGDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-416], rax
    push qword [rbp-416]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountGroupInterface__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-416]
    push rax
    push qword [rbp-400]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_CountAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_CountProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_CountLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_CountRectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDAnimationBehaviorBaseFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources_3__new_13 ; jsig IIIIIIIIIIIII&gt;I
    add rsp, 104
    push rax
    call f_GD0SpecialAnimationGDResources__uset_CountGDGameLayerFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L135
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L135:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMBTEXTNUM_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-416], rax
    push qword [rbp-416]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L136
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L136:
    push qword [rbp+16]
    push qword [rbp-416]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BombTextNUMAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L137
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L137:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-424], rax
    push qword [rbp-424]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L138
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L138:
    push qword [rbp+16]
    push qword [rbp-424]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L139
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L139:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMBTEXTNUM_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BombTextNUMLayerInfo ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L140
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L140:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMBTEXTNUM_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BombTextNUMRectangleArrayOfArrays ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L141
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L141:
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-432], rax
    push qword [rbp-432]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L142
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L142:
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_basicColorUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push 255
    push 255
    push 255
    push 255
    call f_jm_getARGB_4__hIIII ; jsig IIIII&gt;I
    add rsp, 40
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L143
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L143:
    push qword [rbp-40]
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_smallBasicColorCacheFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_getAndOrCreate_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L144
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L144:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BombTextNUMAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_CustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
    mov [rbp-440], rax
    push qword [rbp-440]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L145
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L145:
    push qword [rbp-440]
    push qword [rbp-32]
    call f_jsetf_basicColor ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L146
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L146:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BombTextNUMLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-440]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setWidth_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L147
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L147:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BombTextNUMLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-440]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setHeight_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L148
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L148:
    push qword [rbp+16]
    push qword [rbp+16]
    push qword [rbp-440]
    push qword [rbp-16]
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMGDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-448], rax
    push qword [rbp-448]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMGroupInterface__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-448]
    push rax
    push qword [rbp-432]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BombTextNUMAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BombTextNUMLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BombTextNUMRectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDAnimationBehaviorBaseFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGDResources_4__new_13 ; jsig IIIIIIIIIIIII&gt;I
    add rsp, 104
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BombTextNUMGDGameLayerFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L149
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L149:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BASE_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-448], rax
    push qword [rbp-448]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L150
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L150:
    push qword [rbp+16]
    push qword [rbp-448]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BaseAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L151
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L151:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BASE_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>    add rsp, 8
    mov [rbp-456], rax
    push qword [rbp-456]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L152
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L152:
    push qword [rbp+16]
    push qword [rbp-456]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BaseProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L153
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L153:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BASE_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BaseLayerInfo ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L154
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L154:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BASE_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BaseRectangleArrayOfArrays ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L155
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L155:
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-464], rax
    push qword [rbp-464]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L156
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L156:
    push qword [rbp+16]
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BaseGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BaseGDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-472], rax
    push qword [rbp-472]
    push 0
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BaseGroupInterface__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-472]
    push rax
    push qword [rbp-464]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BaseAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BaseProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BaseLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_BaseRectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDRotationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDCustomGameLayerFactory__new_10 ; jsig IIIIIIIIII&gt;I
    add rsp, 80
    push rax
    call f_GD0SpecialAnimationGDResources__uset_BaseGDGameLayerFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L157
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L157:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_EnemyGDGameLayerFactoryList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_Invader1GDGameLayerFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_1__hO ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L158
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L158:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_EnemyGDGameLayerFactoryList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_Invader2GDGameLayerFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_1__hO ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L159
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L159:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_EnemyGDGameLayerFactoryList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_Invader3GDGameLayerFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_1__hO ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L160
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L160:
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGDResources__uget_commonStrings ; jsig I&gt;I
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
    jz .L161
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L161:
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
f_GD0SpecialAnimationGDResources__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0SpecialAnimationGDResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0SpecialAnimationGDResources
    push jsize_GD0SpecialAnimationGDResources
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0SpecialAnimationGDResources__init_0 ; jsig I&gt;I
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

; jclass GD0SpecialAnimationGDResources_1 extends GDCustomGameLayerFactory
; jfield GD0SpecialAnimationGDResources_1 jouter c_ScoreTEXTCustomTextAnimationFactory c_scale pointFactory
; jreflect GD0SpecialAnimationGDResources_1 pointFactory:18:PointFactory
; jfref GD0SpecialAnimationGDResources_1 jouter:GD0SpecialAnimationGDResources pointFactory:PointFactory
; jprim GD0SpecialAnimationGDResources_1 c_scale
; jfref GD0SpecialAnimationGDResources_1 c_ScoreTEXTCustomTextAnimationFactory:CustomTextAnimationFactory
; jouter GD0SpecialAnimationGDResources_1 GD0SpecialAnimationGDResources
f_GD0SpecialAnimationGDResources_1__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    xor eax, eax
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationGDResources_1__initFields: ; jsig I&gt;I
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
    call f_GD0SpecialAnimationGDResources_1__uset_pointFactory ; jsig II&gt;I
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
f_GD0SpecialAnimationGDResources_1__new_13: ; jsig IIIIIIIIIIIII&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDCustomGameLayerFactory__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0SpecialAnimationGDResources_1
    push jsize_GD0SpecialAnimationGDResources_1
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+112]
    call f_GD0SpecialAnimationGDResources_1__uset_jouter ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+104]
    call f_GD0SpecialAnimationGDResources_1__uset_c_ScoreTEXTCustomTextAnimationFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+96]
    call f_GD0SpecialAnimationGDResources_1__uset_c_scale ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>    add rsp, 16
    push qword [rbp-16]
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
    call f_GDCustomGameLayerFactory__init_10 ; jsig IIIIIIIIIII&gt;I
    add rsp, 88
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-16]
    call f_GD0SpecialAnimationGDResources_1__initFields ; jsig I&gt;I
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
f_GD0SpecialAnimationGDResources_1__m_init_3__pODD__xGDObject_float_float: ; jsig IIII&gt;I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_1__uget_animationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_CustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_1__uget_c_ScoreTEXTCustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_1__uget_c_scale ; jsig I&gt;I
    add rsp, 8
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
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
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
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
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
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_1__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_1__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_1__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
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
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

; jclass GD0SpecialAnimationGDResources_2 extends GDCustomGameLayerFactory
; jfield GD0SpecialAnimationGDResources_2 jouter c_ScoreNUMCustomTextAnimationFactory c_scale pointFactory
; jreflect GD0SpecialAnimationGDResources_2 pointFactory:18:PointFactory
; jfref GD0SpecialAnimationGDResources_2 jouter:GD0SpecialAnimationGDResources pointFactory:PointFactory
; jprim GD0SpecialAnimationGDResources_2 c_scale
; jfref GD0SpecialAnimationGDResources_2 c_ScoreNUMCustomTextAnimationFactory:CustomTextAnimationFactory
; jouter GD0SpecialAnimationGDResources_2 GD0SpecialAnimationGDResources
f_GD0SpecialAnimationGDResources_2__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    xor eax, eax
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationGDResources_2__initFields: ; jsig I&gt;I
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
    call f_GD0SpecialAnimationGDResources_2__uset_pointFactory ; jsig II&gt;I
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
f_GD0SpecialAnimationGDResources_2__new_13: ; jsig IIIIIIIIIIIII&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDCustomGameLayerFactory__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0SpecialAnimationGDResources_2
    push jsize_GD0SpecialAnimationGDResources_2
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+112]
    call f_GD0SpecialAnimationGDResources_2__uset_jouter ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+104]
    call f_GD0SpecialAnimationGDResources_2__uset_c_ScoreNUMCustomTextAnimationFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+96]
    call f_GD0SpecialAnimationGDResources_2__uset_c_scale ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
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
    call f_GDCustomGameLayerFactory__init_10 ; jsig IIIIIIIIIII&gt;I
    add rsp, 88
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-16]
    call f_GD0SpecialAnimationGDResources_2__initFields ; jsig I&gt;I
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
f_GD0SpecialAnimationGDResources_2__m_init_3__pODD__xGDObject_float_float: ; jsig IIII&gt;I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_2__uget_animationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_CustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_2__uget_c_ScoreNUMCustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_2__uget_c_scale ; jsig I&gt;I
    add rsp, 8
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
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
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
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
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
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_2__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_2__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_2__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>    add rsp, 8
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
    push qword [rbp-48]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

; jclass GD0SpecialAnimationGDResources_3 extends GDCustomGameLayerFactory
; jfield GD0SpecialAnimationGDResources_3 jouter c_CountCustomTextAnimationFactory c_scale pointFactory
; jreflect GD0SpecialAnimationGDResources_3 pointFactory:18:PointFactory
; jfref GD0SpecialAnimationGDResources_3 jouter:GD0SpecialAnimationGDResources pointFactory:PointFactory
; jprim GD0SpecialAnimationGDResources_3 c_scale
; jfref GD0SpecialAnimationGDResources_3 c_CountCustomTextAnimationFactory:CustomTextAnimationFactory
; jouter GD0SpecialAnimationGDResources_3 GD0SpecialAnimationGDResources
f_GD0SpecialAnimationGDResources_3__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    xor eax, eax
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationGDResources_3__initFields: ; jsig I&gt;I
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
    call f_GD0SpecialAnimationGDResources_3__uset_pointFactory ; jsig II&gt;I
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
f_GD0SpecialAnimationGDResources_3__new_13: ; jsig IIIIIIIIIIIII&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDCustomGameLayerFactory__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0SpecialAnimationGDResources_3
    push jsize_GD0SpecialAnimationGDResources_3
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+112]
    call f_GD0SpecialAnimationGDResources_3__uset_jouter ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+104]
    call f_GD0SpecialAnimationGDResources_3__uset_c_CountCustomTextAnimationFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+96]
    call f_GD0SpecialAnimationGDResources_3__uset_c_scale ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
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
    call f_GDCustomGameLayerFactory__init_10 ; jsig IIIIIIIIIII&gt;I
    add rsp, 88
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-16]
    call f_GD0SpecialAnimationGDResources_3__initFields ; jsig I&gt;I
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
f_GD0SpecialAnimationGDResources_3__m_init_3__pODD__xGDObject_float_float: ; jsig IIII&gt;I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_3__uget_animationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_CustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_3__uget_c_CountCustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_3__uget_c_scale ; jsig I&gt;I
    add rsp, 8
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
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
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
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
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
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_3__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_3__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_3__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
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
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

; jclass GD0SpecialAnimationGDResources_4 extends GDCustomGameLayerFactory
; jfield GD0SpecialAnimationGDResources_4 jouter c_BombTextNUMCustomTextAnimationFactory c_scale pointFactory
; jreflect GD0SpecialAnimationGDResources_4 pointFactory:18:PointFactory
; jfref GD0SpecialAnimationGDResources_4 jouter:GD0SpecialAnimationGDResources pointFactory:PointFactory
; jprim GD0SpecialAnimationGDResources_4 c_scale
; jfref GD0SpecialAnimationGDResources_4 c_BombTextNUMCustomTextAnimationFactory:CustomTextAnimationFactory
; jouter GD0SpecialAnimationGDResources_4 GD0SpecialAnimationGDResources
f_GD0SpecialAnimationGDResources_4__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    xor eax, eax
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationGDResources_4__initFields: ; jsig I&gt;I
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
    call f_GD0SpecialAnimationGDResources_4__uset_pointFactory ; jsig II&gt;I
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
f_GD0SpecialAnimationGDResources_4__new_13: ; jsig IIIIIIIIIIIII&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDCustomGameLayerFactory__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0SpecialAnimationGDResources_4
    push jsize_GD0SpecialAnimationGDResources_4
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+112]
    call f_GD0SpecialAnimationGDResources_4__uset_jouter ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+104]
    call f_GD0SpecialAnimationGDResources_4__uset_c_BombTextNUMCustomTextAnimationFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+96]
    call f_GD0SpecialAnimationGDResources_4__uset_c_scale ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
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
    call f_GDCustomGameLayerFactory__init_10 ; jsig IIIIIIIIIII&gt;I
    add rsp, 88
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-16]
    call f_GD0SpecialAnimationGDResources_4__initFields ; jsig I&gt;I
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
f_GD0SpecialAnimationGDResources_4__m_init_3__pODD__xGDObject_float_float: ; jsig IIII&gt;I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_4__uget_animationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_CustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_4__uget_c_BombTextNUMCustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_4__uget_c_scale ; jsig I&gt;I
    add rsp, 8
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
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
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
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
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
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_4__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_4__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GD0SpecialAnimationGDResources_4__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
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
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>;objectsGroupsAsString=,
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD1SpecialAnimationGDResources extends SpecialAnimation
; jfield GD1SpecialAnimationGDResources pointFactory basicColorUtil smallBasicColorCacheFactory globals specialAnimationResources animationInterfaceFactoryInterfaceFactory BackgroundAnimationInterfaceFactoryInterfaceArray BackgroundProceduralAnimationInterfaceFactoryInterfaceArray BackgroundLayerInfo BackgroundRectangleArrayOfArrays TitleAnimationInterfaceFactoryInterfaceArray TitleProceduralAnimationInterfaceFactoryInterfaceArray TitleLayerInfo TitleRectangleArrayOfArrays Instruction1AnimationInterfaceFactoryInterfaceArray Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray Instruction1LayerInfo Instruction1RectangleArrayOfArrays Instruction2AnimationInterfaceFactoryInterfaceArray Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray Instruction2LayerInfo Instruction2RectangleArrayOfArrays Instruction1bAnimationInterfaceFactoryInterfaceArray Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray Instruction1bLayerInfo Instruction1bRectangleArrayOfArrays BackgroundGDGameLayerFactory TitleGDGameLayerFactory Instruction1GDGameLayerFactory Instruction2GDGameLayerFactory Instruction1bGDGameLayerFactory
; jreflect GD1SpecialAnimationGDResources pointFactory:18:PointFactory basicColorUtil:18:BasicColorUtil smallBasicColorCacheFactory:18:SmallBasicColorCacheFactory globals:18:GD1SpecialAnimationGlobals specialAnimationResources:18:GD1SpecialAnimationResources animationInterfaceFactoryInterfaceFactory:18:GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory BackgroundAnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] BackgroundProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] BackgroundLayerInfo:17:Rectangle BackgroundRectangleArrayOfArrays:17:Rectangle[][] TitleAnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] TitleProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] TitleLayerInfo:17:Rectangle TitleRectangleArrayOfArrays:17:Rectangle[][] Instruction1AnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] Instruction1LayerInfo:17:Rectangle Instruction1RectangleArrayOfArrays:17:Rectangle[][] Instruction2AnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] Instruction2LayerInfo:17:Rectangle Instruction2RectangleArrayOfArrays:17:Rectangle[][] Instruction1bAnimationInterfaceFactoryInterfaceArray:17:AnimationInterfaceFactoryInterface[] Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray:17:BasicAnimationInterfaceFactoryInterface[] Instruction1bLayerInfo:17:Rectangle Instruction1bRectangleArrayOfArrays:17:Rectangle[][] BackgroundGDGameLayerFactory:1:GDGameLayerFactory TitleGDGameLayerFactory:1:GDGameLayerFactory Instruction1GDGameLayerFactory:1:GDGameLayerFactory Instruction2GDGameLayerFactory:1:GDGameLayerFactory Instruction1bGDGameLayerFactory:1:GDGameLayerFactory
; jfref GD1SpecialAnimationGDResources pointFactory:PointFactory basicColorUtil:BasicColorUtil smallBasicColorCacheFactory:SmallBasicColorCacheFactory globals:GD1SpecialAnimationGlobals specialAnimationResources:GD1SpecialAnimationResources animationInterfaceFactoryInterfaceFactory:GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory BackgroundAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] BackgroundProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] BackgroundLayerInfo:Rectangle BackgroundRectangleArrayOfArrays:Rectangle[][] TitleAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] TitleProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] TitleLayerInfo:Rectangle TitleRectangleArrayOfArrays:Rectangle[][] Instruction1AnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] Instruction1LayerInfo:Rectangle Instruction1RectangleArrayOfArrays:Rectangle[][] Instruction2AnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] Instruction2LayerInfo:Rectangle Instruction2RectangleArrayOfArrays:Rectangle[][] Instruction1bAnimationInterfaceFactoryInterfaceArray:AnimationInterfaceFactoryInterface[] Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray:BasicAnimationInterfaceFactoryInterface[] Instruction1bLayerInfo:Rectangle Instruction1bRectangleArrayOfArrays:Rectangle[][] BackgroundGDGameLayerFactory:GDGameLayerFactory TitleGDGameLayerFactory:GDGameLayerFactory Instruction1GDGameLayerFactory:GDGameLayerFactory Instruction2GDGameLayerFactory:GDGameLayerFactory Instruction1bGDGameLayerFactory:GDGameLayerFactory
section .data
g_GD1SpecialAnimationGDResources__sinit: dq 0
g_GD1SpecialAnimationGDResources__sv_instance: dq 0
section .text
f_GD1SpecialAnimationGDResources__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD1SpecialAnimationGDResources__clinit ; jsig &gt;I
    push qword [g_GD1SpecialAnimationGDResources__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationGDResources__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD1SpecialAnimationGDResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD1SpecialAnimationGDResources__sv_instance]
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
f_GD1SpecialAnimationGDResources__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD1SpecialAnimationGDResources__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD1SpecialAnimationGDResources__sinit], 1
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
    lea rax, [g_GD1SpecialAnimationGDResources__sv_instance]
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
f_GD1SpecialAnimationGDResources__initFields: ; jsig I&gt;I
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
    call f_GD1SpecialAnimationGDResources__uset_pointFactory ; jsig II&gt;I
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
    call f_BasicColorUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGDResources__uset_basicColorUtil ; jsig II&gt;I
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
    call f_SmallBasicColorCacheFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGDResources__uset_smallBasicColorCacheFactory ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGDResources__uset_globals ; jsig II&gt;I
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
    call f_GD1SpecialAnimationResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGDResources__uset_specialAnimationResources ; jsig II&gt;I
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
    call f_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGDResources__uset_animationInterfaceFactoryInterfaceFactory ; jsig II&gt;I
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
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGDResources__uset_BackgroundGDGameLayerFactory ; jsig II&gt;I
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
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGDResources__uset_TitleGDGameLayerFactory ; jsig II&gt;I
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGDResources__uset_Instruction1GDGameLayerFactory ; jsig II&gt;I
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
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGDResources__uset_Instruction2GDGameLayerFactory ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_NullGDGameLayerFactory__sget_NULL_GD_GAME_LAYER_FACTORY ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGDResources__uset_Instruction1bGDGameLayerFactory ; jsig II&gt;I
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
f_GD1SpecialAnimationGDResources__s_getInstanceOrCreate_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD1SpecialAnimationGDResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD1SpecialAnimationGDResources__sget_instance ; jsig &gt;I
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
    call f_GD1SpecialAnimationGDResources__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGDResources__sset_instance ; jsig I&gt;I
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
    call f_GD1SpecialAnimationGDResources__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD1SpecialAnimationGDResources ; jsig I&gt;I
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
f_GD1SpecialAnimationGDResources__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD1SpecialAnimationGDResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD1SpecialAnimationGDResources__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD1SpecialAnimationGDResources ; jsig I&gt;I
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
f_GD1SpecialAnimationGDResources__init_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 208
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
    call f_GD1SpecialAnimationGDResources__initFields ; jsig I&gt;I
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
    call f_GD1SpecialAnimationGDResources__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_commonStrings ; jsig I&gt;I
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
    call f_GDConfig__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD1LayoutUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getScaleThreed_1__hD__xfloat ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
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
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jm_init_1__hI__xint ; jsig II&gt;I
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
    xor eax, eax
    mov [rbp-24], rax
    xor eax, eax
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    xor eax, eax
    mov [rbp-48], rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    push qword [rbp+16]
    push qword [rbp-56]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGDResources__uset_BackgroundAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-64]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGDResources__uset_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD1SpecialAnimationGDResources__uset_BackgroundLayerInfo ; jsig II&gt;I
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD1SpecialAnimationGDResources__uset_BackgroundRectangleArrayOfArrays ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>    add rsp, 8
    test rax, rax
    jz .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp+16]
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
    push 0
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGroupInterface__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-80]
    push rax
    push qword [rbp-72]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_BackgroundAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_BackgroundLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_BackgroundRectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDRotationBehaviorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDCustomGameLayerFactory__new_10 ; jsig IIIIIIIIII&gt;I
    add rsp, 80
    push rax
    call f_GD1SpecialAnimationGDResources__uset_BackgroundGDGameLayerFactory ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TITLE_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-80]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGDResources__uset_TitleAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TITLE_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-88]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGDResources__uset_TitleProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TITLE_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD1SpecialAnimationGDResources__uset_TitleLayerInfo ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TITLE_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD1SpecialAnimationGDResources__uset_TitleRectangleArrayOfArrays ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L20:
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_basicColorUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push 255
    push 178
    push 0
    push 0
    call f_jm_getARGB_4__hIIII ; jsig IIIII&gt;I
    add rsp, 40
    push rax
    call f_jasg ; jsig II&gt;I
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
    push qword [rbp-40]
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_smallBasicColorCacheFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_getAndOrCreate_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_lset ; jsig III&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_TitleAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_CustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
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
    push qword [rbp-104]
    push qword [rbp-32]
    call f_jsetf_basicColor ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_TitleLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setWidth_1__hI__xint ; jsig II&gt;I
    add rsp, 16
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
    call f_GD1SpecialAnimationGDResources__uget_TitleLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-104]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setHeight_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>    test rax, rax
    jz .L26
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L26:
    push qword [rbp+16]
    push qword [rbp+16]
    push qword [rbp-104]
    push qword [rbp-16]
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleGDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-112]
    push 0
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleGroupInterface__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-112]
    push rax
    push qword [rbp-96]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_TitleAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_TitleProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_TitleLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_TitleRectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDAnimationBehaviorBaseFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGDResources_1__new_13 ; jsig IIIIIIIIIIIII&gt;I
    add rsp, 104
    push rax
    call f_GD1SpecialAnimationGDResources__uset_TitleGDGameLayerFactory ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION1_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-112]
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
    push qword [rbp-112]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGDResources__uset_Instruction1AnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-120]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGDResources__uset_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION1_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD1SpecialAnimationGDResources__uset_Instruction1LayerInfo ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION1_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD1SpecialAnimationGDResources__uset_Instruction1RectangleArrayOfArrays ; jsig II&gt;I
    add rsp, 16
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-128], rax
    push qword [rbp-128]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_basicColorUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push 255
    push 250
    push 251
    push 133
    call f_jm_getARGB_4__hIIII ; jsig IIIII&gt;I
    add rsp, 40
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp-40]
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_smallBasicColorCacheFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_getAndOrCreate_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    call f_GD1SpecialAnimationGDResources__uget_Instruction1AnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_CustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
    mov [rbp-136], rax
    push qword [rbp-136]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-136]
    push qword [rbp-32]
    call f_jsetf_basicColor ; jsig II&gt;I
    add rsp, 16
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
    call f_GD1SpecialAnimationGDResources__uget_Instruction1LayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-136]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setWidth_1__hI__xint ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_Instruction1LayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-136]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setHeight_1__hI__xint ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp-136]
    push qword [rbp-16]
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1GDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-144]
    push 0
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1GroupInterface__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-144]
    push rax
    push qword [rbp-128]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_Instruction1AnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_Instruction1LayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_Instruction1RectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDAnimationBehaviorBaseFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGDResources_2__new_13 ; jsig IIIIIIIIIIIII&gt;I
    add rsp, 104
    push rax
    call f_GD1SpecialAnimationGDResources__uset_Instruction1GDGameLayerFactory ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION2_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-144]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-144]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGDResources__uset_Instruction2AnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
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
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-152]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+16]
    push qword [rbp-152]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGDResources__uset_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION2_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD1SpecialAnimationGDResources__uset_Instruction2LayerInfo ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION2_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD1SpecialAnimationGDResources__uset_Instruction2RectangleArrayOfArrays ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-160], rax
    push qword [rbp-160]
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
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_basicColorUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push 255
    push 145
    push 218
    push 76
    call f_jm_getARGB_4__hIIII ; jsig IIIII&gt;I
    add rsp, 40
    push rax
    call f_jasg ; jsig II&gt;I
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
    push qword [rbp-40]
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_smallBasicColorCacheFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_getAndOrCreate_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_lset ; jsig III&gt;I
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
    call f_GD1SpecialAnimationGDResources__uget_Instruction2AnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_CustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-168]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-168]
    push qword [rbp-32]
    call f_jsetf_basicColor ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGDResources__uget_Instruction2LayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-168]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setWidth_1__hI__xint ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGDResources__uget_Instruction2LayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-168]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setHeight_1__hI__xint ; jsig II&gt;I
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
    push qword [rbp+16]
    push qword [rbp-168]
    push qword [rbp-16]
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_Instruction2GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2GDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-176], rax
    push qword [rbp-176]
    push 0
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2GroupInterface__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-176]
    push rax
    push qword [rbp-160]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_Instruction2AnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_Instruction2LayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_Instruction2RectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDAnimationBehaviorBaseFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGDResources_3__new_13 ; jsig IIIIIIIIIIIII&gt;I
    add rsp, 104
    push rax
    call f_GD1SpecialAnimationGDResources__uset_Instruction2GDGameLayerFactory ; jsig II&gt;I
    add rsp, 16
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
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION1B_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_AnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+16]
    push qword [rbp-176]
    call f_jm_getAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGDResources__uset_Instruction1bAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
    add rsp, 16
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
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getBasicAnimationInterfaceFactoryInstance_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_BaseAnimationInterfaceFactoryInterfaceComposite ; jsig I&gt;I
    add rsp, 8
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-184]
    call f_jm_getBasicAnimationInterfaceFactoryInterfaceArray_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_JArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGDResources__uset_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION1B_RECTANGLE_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangle_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD1SpecialAnimationGDResources__uset_Instruction1bLayerInfo ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_animationInterfaceFactoryInterfaceFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_specialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION1B_ANIMATION_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getRectangleArrayOfArrays_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD1SpecialAnimationGDResources__uset_Instruction1bRectangleArrayOfArrays ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-192], rax
    push qword [rbp-192]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_basicColorUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push 255
    push 250
    push 251
    push 133
    call f_jm_getARGB_4__hIIII ; jsig IIIII&gt;I
    add rsp, 40
    push rax
    call f_jasg ; jsig II&gt;I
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
    push qword [rbp-40]
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_smallBasicColorCacheFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_getAndOrCreate_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    call f_GD1SpecialAnimationGDResources__uget_Instruction1bAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_CustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
    mov [rbp-200], rax
    push qword [rbp-200]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-200]
    push qword [rbp-32]
    call f_jsetf_basicColor ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGDResources__uget_Instruction1bLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-200]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-16]
    movq xmm0, rax
    movq xmm1, rcx
    divsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setWidth_1__hI__xint ; jsig II&gt;I
    add rsp, 16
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
    call f_GD1SpecialAnimationGDResources__uget_Instruction1bLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-200]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setHeight_1__hI__xint ; jsig II&gt;I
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
    push qword [rbp+16]
    push qword [rbp+16]
    push qword [rbp-200]
    push qword [rbp-16]
    call f_NullAnimationFactory__s_getFactoryInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bGDGameLayerDestroyedList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-208], rax
    push qword [rbp-208]
    push 0
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bGroupInterface__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-208]
    push rax
    push qword [rbp-192]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_Instruction1bAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_Instruction1bLayerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_Instruction1bRectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDAnimationBehaviorBaseFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGDResources_4__new_13 ; jsig IIIIIIIIIIIII&gt;I
    add rsp, 104
    push rax
    call f_GD1SpecialAnimationGDResources__uset_Instruction1bGDGameLayerFactory ; jsig II&gt;I
    add rsp, 16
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
    call f_GD1SpecialAnimationGDResources__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGDResources__uget_commonStrings ; jsig I&gt;I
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
    jz .L70
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L70:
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
f_GD1SpecialAnimationGDResources__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD1SpecialAnimationGDResources__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1SpecialAnimationGDResources
    push jsize_GD1SpecialAnimationGDResources
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD1SpecialAnimationGDResources__init_0 ; jsig I&gt;I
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

; jclass GD1SpecialAnimationGDResources_1 extends GDCustomGameLayerFactory
; jfield GD1SpecialAnimationGDResources_1 jouter c_TitleCustomTextAnimationFactory c_scale pointFactory
; jreflect GD1SpecialAnimationGDResources_1 pointFactory:18:PointFactory
; jfref GD1SpecialAnimationGDResources_1 jouter:GD1SpecialAnimationGDResources pointFactory:PointFactory
; jprim GD1SpecialAnimationGDResources_1 c_scale
; jfref GD1SpecialAnimationGDResources_1 c_TitleCustomTextAnimationFactory:CustomTextAnimationFactory
; jouter GD1SpecialAnimationGDResources_1 GD1SpecialAnimationGDResources
f_GD1SpecialAnimationGDResources_1__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    xor eax, eax
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationGDResources_1__initFields: ; jsig I&gt;I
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
    call f_GD1SpecialAnimationGDResources_1__uset_pointFactory ; jsig II&gt;I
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
f_GD1SpecialAnimationGDResources_1__new_13: ; jsig IIIIIIIIIIIII&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDCustomGameLayerFactory__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1SpecialAnimationGDResources_1
    push jsize_GD1SpecialAnimationGDResources_1
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+112]
    call f_GD1SpecialAnimationGDResources_1__uset_jouter ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+104]
    call f_GD1SpecialAnimationGDResources_1__uset_c_TitleCustomTextAnimationFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+96]
    call f_GD1SpecialAnimationGDResources_1__uset_c_scale ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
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
    call f_GDCustomGameLayerFactory__init_10 ; jsig IIIIIIIIIII&gt;I
    add rsp, 88
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-16]
    call f_GD1SpecialAnimationGDResources_1__initFields ; jsig I&gt;I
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
f_GD1SpecialAnimationGDResources_1__m_init_3__pODD__xGDObject_float_float: ; jsig IIII&gt;I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_1__uget_animationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_CustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_1__uget_c_TitleCustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_1__uget_c_scale ; jsig I&gt;I
    add rsp, 8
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
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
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
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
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
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_1__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_1__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_1__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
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
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

; jclass GD1SpecialAnimationGDResources_2 extends GDCustomGameLayerFactory
; jfield GD1SpecialAnimationGDResources_2 jouter c_Instruction1CustomTextAnimationFactory c_scale pointFactory
; jreflect GD1SpecialAnimationGDResources_2 pointFactory:18:PointFactory
; jfref GD1SpecialAnimationGDResources_2 jouter:GD1SpecialAnimationGDResources pointFactory:PointFactory
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>; jprim GD1SpecialAnimationGDResources_2 c_scale
; jfref GD1SpecialAnimationGDResources_2 c_Instruction1CustomTextAnimationFactory:CustomTextAnimationFactory
; jouter GD1SpecialAnimationGDResources_2 GD1SpecialAnimationGDResources
f_GD1SpecialAnimationGDResources_2__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    xor eax, eax
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationGDResources_2__initFields: ; jsig I&gt;I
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
    call f_GD1SpecialAnimationGDResources_2__uset_pointFactory ; jsig II&gt;I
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
f_GD1SpecialAnimationGDResources_2__new_13: ; jsig IIIIIIIIIIIII&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDCustomGameLayerFactory__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1SpecialAnimationGDResources_2
    push jsize_GD1SpecialAnimationGDResources_2
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+112]
    call f_GD1SpecialAnimationGDResources_2__uset_jouter ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+104]
    call f_GD1SpecialAnimationGDResources_2__uset_c_Instruction1CustomTextAnimationFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+96]
    call f_GD1SpecialAnimationGDResources_2__uset_c_scale ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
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
    call f_GDCustomGameLayerFactory__init_10 ; jsig IIIIIIIIIII&gt;I
    add rsp, 88
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-16]
    call f_GD1SpecialAnimationGDResources_2__initFields ; jsig I&gt;I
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
f_GD1SpecialAnimationGDResources_2__m_init_3__pODD__xGDObject_float_float: ; jsig IIII&gt;I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_2__uget_animationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_CustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_2__uget_c_Instruction1CustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_2__uget_c_scale ; jsig I&gt;I
    add rsp, 8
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
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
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
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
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
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_2__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_2__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_2__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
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
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

; jclass GD1SpecialAnimationGDResources_3 extends GDCustomGameLayerFactory
; jfield GD1SpecialAnimationGDResources_3 jouter c_Instruction2CustomTextAnimationFactory c_scale pointFactory
; jreflect GD1SpecialAnimationGDResources_3 pointFactory:18:PointFactory
; jfref GD1SpecialAnimationGDResources_3 jouter:GD1SpecialAnimationGDResources pointFactory:PointFactory
; jprim GD1SpecialAnimationGDResources_3 c_scale
; jfref GD1SpecialAnimationGDResources_3 c_Instruction2CustomTextAnimationFactory:CustomTextAnimationFactory
; jouter GD1SpecialAnimationGDResources_3 GD1SpecialAnimationGDResources
f_GD1SpecialAnimationGDResources_3__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    xor eax, eax
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationGDResources_3__initFields: ; jsig I&gt;I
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
    call f_GD1SpecialAnimationGDResources_3__uset_pointFactory ; jsig II&gt;I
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
f_GD1SpecialAnimationGDResources_3__new_13: ; jsig IIIIIIIIIIIII&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDCustomGameLayerFactory__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1SpecialAnimationGDResources_3
    push jsize_GD1SpecialAnimationGDResources_3
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+112]
    call f_GD1SpecialAnimationGDResources_3__uset_jouter ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+104]
    call f_GD1SpecialAnimationGDResources_3__uset_c_Instruction2CustomTextAnimationFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+96]
    call f_GD1SpecialAnimationGDResources_3__uset_c_scale ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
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
    call f_GDCustomGameLayerFactory__init_10 ; jsig IIIIIIIIIII&gt;I
    add rsp, 88
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-16]
    call f_GD1SpecialAnimationGDResources_3__initFields ; jsig I&gt;I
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
f_GD1SpecialAnimationGDResources_3__m_init_3__pODD__xGDObject_float_float: ; jsig IIII&gt;I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_3__uget_animationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_CustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_3__uget_c_Instruction2CustomTextAnimationFactory ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_3__uget_c_scale ; jsig I&gt;I
    add rsp, 8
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
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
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
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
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
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_3__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_3__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_3__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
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
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

; jclass GD1SpecialAnimationGDResources_4 extends GDCustomGameLayerFactory
; jfield GD1SpecialAnimationGDResources_4 jouter c_Instruction1bCustomTextAnimationFactory c_scale pointFactory
; jreflect GD1SpecialAnimationGDResources_4 pointFactory:18:PointFactory
; jfref GD1SpecialAnimationGDResources_4 jouter:GD1SpecialAnimationGDResources pointFactory:PointFactory
; jprim GD1SpecialAnimationGDResources_4 c_scale
; jfref GD1SpecialAnimationGDResources_4 c_Instruction1bCustomTextAnimationFactory:CustomTextAnimationFactory
; jouter GD1SpecialAnimationGDResources_4 GD1SpecialAnimationGDResources
f_GD1SpecialAnimationGDResources_4__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    xor eax, eax
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationGDResources_4__initFields: ; jsig I&gt;I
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
    call f_GD1SpecialAnimationGDResources_4__uset_pointFactory ; jsig II&gt;I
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
f_GD1SpecialAnimationGDResources_4__new_13: ; jsig IIIIIIIIIIIII&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDCustomGameLayerFactory__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1SpecialAnimationGDResources_4
    push jsize_GD1SpecialAnimationGDResources_4
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+112]
    call f_GD1SpecialAnimationGDResources_4__uset_jouter ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+104]
    call f_GD1SpecialAnimationGDResources_4__uset_c_Instruction1bCustomTextAnimationFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+96]
    call f_GD1SpecialAnimationGDResources_4__uset_c_scale ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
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
    call f_GDCustomGameLayerFactory__init_10 ; jsig IIIIIIIIIII&gt;I
    add rsp, 88
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-16]
    call f_GD1SpecialAnimationGDResources_4__initFields ; jsig I&gt;I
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
f_GD1SpecialAnimationGDResources_4__m_init_3__pODD__xGDObject_float_float: ; jsig IIII&gt;I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_4__uget_animationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_CustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-16]
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_4__uget_c_Instruction1bCustomTextAnimationFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    push rax
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_4__uget_c_scale ; jsig I&gt;I
    add rsp, 8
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
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_width__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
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
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_height__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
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
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_4__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_4__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GD1SpecialAnimationGDResources_4__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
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
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp-8]
    push qword [rbp-48]
    call f_jr_fret ; jsig II&gt;I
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
