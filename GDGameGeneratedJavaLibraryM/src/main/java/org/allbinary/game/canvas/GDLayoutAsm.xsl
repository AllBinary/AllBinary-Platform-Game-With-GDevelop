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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/><xsl:call-template name="fragment31"/><xsl:call-template name="fragment32"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayout</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;layoutName=Phase1
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD0SpecialAnimation extends GDSpecialAnimation
; jfield GD0SpecialAnimation nullUtil arrayUtil pointFactory rectangleCollisionUtil gameTickTimeDelayHelper gdNodeStatsFactory stringBuilder gdNodes gdUtil gameGlobals gdExtensionGDNodes gdGlobalsSpecialAnimation globals builder touchMotionGestureFactory clear
; jreflect GD0SpecialAnimation nullUtil:18:NullUtil arrayUtil:18:ArrayUtil pointFactory:18:PointFactory rectangleCollisionUtil:18:RectangleCollisionUtil gameTickTimeDelayHelper:18:GameTickTimeDelayHelper gdNodeStatsFactory:18:BaseGDNodeStats stringBuilder:18:StringMaker gdNodes:18:GDNodes gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals gdExtensionGDNodes:18:GDExtensionGDNodes gdGlobalsSpecialAnimation:18:GDGlobalsSpecialAnimation globals:18:GD0SpecialAnimationGlobals builder:18:GD0SpecialAnimationBuilder touchMotionGestureFactory:18:TouchMotionGestureFactory clear:2:boolean
; jprim GD0SpecialAnimation clear
; jfref GD0SpecialAnimation nullUtil:NullUtil arrayUtil:ArrayUtil pointFactory:PointFactory rectangleCollisionUtil:RectangleCollisionUtil gameTickTimeDelayHelper:GameTickTimeDelayHelper gdNodeStatsFactory:BaseGDNodeStats stringBuilder:StringMaker gdNodes:GDNodes gdUtil:GDUtil gameGlobals:GDGameGlobals gdExtensionGDNodes:GDExtensionGDNodes gdGlobalsSpecialAnimation:GDGlobalsSpecialAnimation globals:GD0SpecialAnimationGlobals builder:GD0SpecialAnimationBuilder touchMotionGestureFactory:TouchMotionGestureFactory
section .data
g_GD0SpecialAnimation__sinit: dq 0
g_GD0SpecialAnimation__sv_instance: dq 0
section .text
f_GD0SpecialAnimation__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD0SpecialAnimation__clinit ; jsig &gt;I
    push qword [g_GD0SpecialAnimation__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimation__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD0SpecialAnimation__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD0SpecialAnimation__sv_instance]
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
f_GD0SpecialAnimation__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0SpecialAnimation__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0SpecialAnimation__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_GDSpecialAnimation__clinit ; jsig &gt;I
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
    lea rax, [g_GD0SpecialAnimation__sv_instance]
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
f_GD0SpecialAnimation__initFields: ; jsig I&gt;I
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
    call f_NullUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimation__uset_nullUtil ; jsig II&gt;I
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
    call f_ArrayUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimation__uset_arrayUtil ; jsig II&gt;I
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
    call f_PointFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimation__uset_pointFactory ; jsig II&gt;I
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
    call f_RectangleCollisionUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimation__uset_rectangleCollisionUtil ; jsig II&gt;I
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
    call f_GameTickTimeDelayHelperFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimation__uset_gameTickTimeDelayHelper ; jsig II&gt;I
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
    call f_GDNodeStatsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimation__uset_gdNodeStatsFactory ; jsig II&gt;I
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
    call f_StringMaker__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimation__uset_stringBuilder ; jsig II&gt;I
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
    call f_GDNodeUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    push 0
    call f_jm_getOrCreateInstance_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimation__uset_gdNodes ; jsig II&gt;I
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
    call f_GDUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimation__uset_gdUtil ; jsig II&gt;I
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
    call f_GDGameGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimation__uset_gameGlobals ; jsig II&gt;I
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
    call f_GDExtensionGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimation__uset_gdExtensionGDNodes ; jsig II&gt;I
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
    call f_GDGlobalsSpecialAnimation__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimation__uset_gdGlobalsSpecialAnimation ; jsig II&gt;I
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
    call f_TouchMotionGestureFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimation__uset_touchMotionGestureFactory ; jsig II&gt;I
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
    push 0
    call f_GD0SpecialAnimation__uset_clear ; jsig II&gt;I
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
f_GD0SpecialAnimation__s_getInstance_2__pOO: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 48
    call f_GD0SpecialAnimation__clinit ; jsig &gt;I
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
    call f_ABToGBUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-32], rax
    push qword [rbp-32]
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
    push qword [rbp-16]
    call f_jsetf_abCanvas ; jsig II&gt;I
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
    push qword [rbp-32]
    push qword [rbp-24]
    call f_jsetf_allBinaryGameLayerManager ; jsig II&gt;I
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
    push qword [rbp-8]
    call f_GD0SpecialAnimation__sget_instance ; jsig &gt;I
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    add rsp, 16
    test rax, rax
    jz .L4
    call f_GD0SpecialAnimation__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimation__sset_instance ; jsig I&gt;I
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
    jmp .L6
.L4:
    cmp qword [g_jexc], 0
    je .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L8
.L7:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-40], rax
    call f_GD0SpecialAnimation__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0SpecialAnimation ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-48]
    call f_jm_reinitInstances_0 ; jsig I&gt;I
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
    push qword [rbp-40]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L8:
.L6:
    push qword [rbp-8]
    call f_GD0SpecialAnimation__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0SpecialAnimation ; jsig I&gt;I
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
f_GD0SpecialAnimation__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0SpecialAnimation__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0SpecialAnimation__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0SpecialAnimation ; jsig I&gt;I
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
f_GD0SpecialAnimation__init_0: ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GDSpecialAnimation__init_0 ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimation__initFields ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hUOS ; jsig IIII&gt;I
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
    call f_GD0LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD0LayoutUtil ; jsig I&gt;I
    add rsp, 8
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
    mov rax, 1
    mov [rbp-24], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-32], rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdNodeStatsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__s_getInstanceOrCreate_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimation__uset_globals ; jsig II&gt;I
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
    call f_GD0GDObjectsFactory__s_getInstanceOrCreate_0 ; jsig &gt;I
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
    call f_GD0SpecialAnimationBuilder__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimation__uset_builder ; jsig II&gt;I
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
    call f_GD0SpecialAnimation__uget_gdNodeStatsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_stringBuilder ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_jm_log_2__hOO ; jsig III&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hUOS ; jsig IIII&gt;I
    add rsp, 32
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
f_GD0SpecialAnimation__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0SpecialAnimation__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0SpecialAnimation
    push jsize_GD0SpecialAnimation
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0SpecialAnimation__init_0 ; jsig I&gt;I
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
f_GD0SpecialAnimation__m_processMotionEvents_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 88
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_motionEventListOfList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_processingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp-16]
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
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
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    xor eax, eax
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-56], rax
    xor eax, eax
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
    cmp rax, [rbp-24]
    jl .L6
    jmp .L4
.L6:
    push qword [rbp-40]
    lea rax, [rbp-32]
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_MotionGestureEvent ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-56]
    lea rax, [rbp-48]
    push rax
    push qword [rbp-32]
    call f_jm_getMotionGesture_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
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
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_touchMotionGestureFactory ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_PRESSED ; jsig I&gt;I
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
    jz .L9
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jsetf_lastMotionGestureInput__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig II&gt;I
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
    mov qword [rbp-64], 1
    jmp .L11
.L9:
    cmp qword [g_jexc], 0
    je .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L13
.L12:
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_touchMotionGestureFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RELEASED ; jsig I&gt;I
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
    jz .L14
    cmp qword [rbp-64], 0
    jz .L15
    mov rax, [rbp-72]
    mov [rbp-24], rax
    jmp .L4
.L15:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jsetf_lastMotionGestureInput__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig II&gt;I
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
    jmp .L17
.L14:
    cmp qword [g_jexc], 0
    je .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L18:
.L17:
.L13:
.L11:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_lastPointGDNode__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_lastMotionGestureInput__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_processMotion_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_mouseButtonGDNode_19564__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_lastMotionGestureInput__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_processMotion_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_touchMotionGestureFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RELEASED ; jsig I&gt;I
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
    jz .L21
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_mouseButtonGDNode_19564__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_processReleased_0 ; jsig I&gt;I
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
    jmp .L23
.L21:
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L24:
.L23:
    jmp .L3
.L4:
    xor eax, eax
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L25:
    cmp qword [rbp-80], 0
    jnz .L27
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
.L27:
    mov qword [rbp-80], 0
    mov rax, [rbp-72]
    cmp rax, [rbp-24]
    jl .L28
    jmp .L26
.L28:
    push qword [rbp-16]
    push 0
    call f_jm_removeAt_1__hI__xint ; jsig II&gt;I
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
    jmp .L25
.L26:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_scrollingMotionEventListOfList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_processingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-72]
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
    lea rax, [rbp-24]
    push rax
    push qword [rbp-72]
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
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
    mov qword [rbp-64], 0
    xor eax, eax
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L32:
    cmp qword [rbp-88], 0
    jnz .L34
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L34:
    mov qword [rbp-88], 0
    mov rax, [rbp-80]
    cmp rax, [rbp-24]
    jl .L35
    jmp .L33
.L35:
    push qword [rbp-40]
    lea rax, [rbp-32]
    push rax
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_MotionGestureEvent ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-56]
    lea rax, [rbp-48]
    push rax
    push qword [rbp-32]
    call f_jm_getMotionGesture_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_touchMotionGestureFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PRESSED ; jsig I&gt;I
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
    jz .L38
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jsetf_lastMotionGestureInput__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig II&gt;I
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
    mov qword [rbp-64], 1
    jmp .L40
.L38:
    cmp qword [g_jexc], 0
    je .L41
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L42
.L41:
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_touchMotionGestureFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RELEASED ; jsig I&gt;I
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
    jz .L43
    cmp qword [rbp-64], 0
    jz .L44
    mov rax, [rbp-80]
    mov [rbp-24], rax
    jmp .L33
.L44:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jsetf_lastScrollingMotionGestureInput__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig II&gt;I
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
    jmp .L46
.L43:
    cmp qword [g_jexc], 0
    je .L47
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L47:
.L46:
.L42:
.L40:
    jmp .L32
.L33:
    xor eax, eax
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L48:
    cmp qword [rbp-88], 0
    jnz .L50
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L50:
    mov qword [rbp-88], 0
    mov rax, [rbp-80]
    cmp rax, [rbp-24]
    jl .L51
    jmp .L49
.L51:
    push qword [rbp-72]
    push 0
    call f_jm_removeAt_1__hI__xint ; jsig II&gt;I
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
    jmp .L48
.L49:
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
f_GD0SpecialAnimation__m_process_0: ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    push rbp
    mov rbp, rsp
    sub rsp, 88
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-16], rax
.L1:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_loop_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_processingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jsetf_processingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jsetf_inUseMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    jmp .L7
.L4:
    cmp qword [g_jexc], 0
    je .L8
    jmp .L2
    jmp .L9
.L8:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jsetf_processingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    jmp .L2
.L10:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jsetf_inUseMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L2
.L11:
.L9:
.L7:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_processingScrollingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jsetf_processingScrollingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L2
.L13:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jsetf_inUseScrollingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    jmp .L15
.L12:
    cmp qword [g_jexc], 0
    je .L16
    jmp .L2
    jmp .L17
.L16:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jsetf_processingScrollingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L2
.L18:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jsetf_inUseScrollingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L2
.L19:
.L17:
.L15:
    push qword [rbp+16]
    call f_jm_processMotionEvents_0__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimation ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L2
.L20:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L2
.L21:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdGlobalsSpecialAnimation ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    jmp .L2
.L22:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    jmp .L2
.L23:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L24
    jmp .L2
.L24:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18188__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L25
    jmp .L2
.L25:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18241__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L26
    jmp .L2
.L26:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18301__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L27
    jmp .L2
.L27:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18375__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L28
    jmp .L2
.L28:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19236__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L29
    jmp .L2
.L29:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19296__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L30
    jmp .L2
.L30:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19356__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L31
    jmp .L2
.L31:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19416__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L32
    jmp .L2
.L32:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19476__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L33
    jmp .L2
.L33:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L34
    jmp .L2
.L34:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19559__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L35
    jmp .L2
.L35:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19883__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L36
    jmp .L2
.L36:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19906__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L37
    jmp .L2
.L37:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19968__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L38
    jmp .L2
.L38:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20030__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L39
    jmp .L2
.L39:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20121__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L40
    jmp .L2
.L40:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20144__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L41
    jmp .L2
.L41:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20258__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L42
    jmp .L2
.L42:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20354__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L43
    jmp .L2
.L43:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20432__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L44
    jmp .L2
.L44:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20497__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L45
    jmp .L2
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>.L45:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20520__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L46
    jmp .L2
.L46:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20603__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L47
    jmp .L2
.L47:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20699__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L48
    jmp .L2
.L48:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20722__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L49
    jmp .L2
.L49:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20805__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L50
    jmp .L2
.L50:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20877__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L51
    jmp .L2
.L51:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20991__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L52
    jmp .L2
.L52:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21014__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L53
    jmp .L2
.L53:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21072__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L54
    jmp .L2
.L54:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21095__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L55
    jmp .L2
.L55:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L56
    jmp .L2
.L56:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21172__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L57
    jmp .L2
.L57:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21241__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L58
    jmp .L2
.L58:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21267__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L59
    jmp .L2
.L59:
    xor eax, eax
    mov [rbp-24], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader1GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L60
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader1GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L61
    jmp .L2
.L61:
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L62:
    cmp qword [rbp-64], 0
    jnz .L64
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L64:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L65
    jmp .L63
.L65:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader1GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L66
    jmp .L2
.L66:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L67
    jmp .L2
.L67:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L68
    jmp .L2
.L68:
    jmp .L62
.L63:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L69
.L60:
    cmp qword [g_jexc], 0
    je .L70
    jmp .L2
.L70:
.L69:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader2GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L71
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader2GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L72
    jmp .L2
.L72:
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L73:
    cmp qword [rbp-64], 0
    jnz .L75
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L75:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L76
    jmp .L74
.L76:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader2GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L77
    jmp .L2
.L77:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L78
    jmp .L2
.L78:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L79
    jmp .L2
.L79:
    jmp .L73
.L74:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L80
.L71:
    cmp qword [g_jexc], 0
    je .L81
    jmp .L2
.L81:
.L80:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader3GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L82
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader3GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L83
    jmp .L2
.L83:
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L84:
    cmp qword [rbp-64], 0
    jnz .L86
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L86:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L87
    jmp .L85
.L87:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader3GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L88
    jmp .L2
.L88:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L89
    jmp .L2
.L89:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L90
    jmp .L2
.L90:
    jmp .L84
.L85:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L91
.L82:
    cmp qword [g_jexc], 0
    je .L92
    jmp .L2
.L92:
.L91:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ShipGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L93
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ShipGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L94
    jmp .L2
.L94:
    xor eax, eax
    mov [rbp-40], rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L95:
    cmp qword [rbp-64], 0
    jnz .L97
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L97:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L98
    jmp .L96
.L98:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ShipGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L99
    jmp .L2
.L99:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L100
    jmp .L2
.L100:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L101
    jmp .L2
.L101:
    jmp .L95
.L96:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L102
.L93:
    cmp qword [g_jexc], 0
    je .L103
    jmp .L2
.L103:
.L102:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L104
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L105
    jmp .L2
.L105:
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L106:
    cmp qword [rbp-64], 0
    jnz .L108
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L108:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L109
    jmp .L107
.L109:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L110
    jmp .L2
.L110:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L111
    jmp .L2
.L111:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L112
    jmp .L2
.L112:
    jmp .L106
.L107:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L113
.L104:
    cmp qword [g_jexc], 0
    je .L114
    jmp .L2
.L114:
.L113:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BulletGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L115
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L116
    jmp .L2
.L116:
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BulletGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L117
    jmp .L2
.L117:
    xor eax, eax
    mov [rbp-48], rax
    mov rax, 1
    mov [rbp-56], rax
.L118:
    cmp qword [rbp-56], 0
    jnz .L120
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    mov [rbp-48], rax
.L120:
    mov qword [rbp-56], 0
    mov rax, [rbp-48]
    cmp rax, [rbp-24]
    jl .L121
    jmp .L119
.L121:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_destroyOutsideBehavior__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BulletGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_graphics__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_3__hOIO ; jsig IIII&gt;I
    add rsp, 32
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L122
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BulletGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_add_1__hO ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L123
    jmp .L2
.L123:
    jmp .L124
.L122:
    cmp qword [g_jexc], 0
    je .L125
    jmp .L2
.L125:
.L124:
    jmp .L118
.L119:
    xor eax, eax
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-56], rax
    xor eax, eax
    mov [rbp-64], rax
    mov rax, 1
    mov [rbp-72], rax
.L126:
    cmp qword [rbp-72], 0
    jnz .L128
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    mov [rbp-64], rax
.L128:
    mov qword [rbp-72], 0
    push qword [rbp-8]
    mov rax, [rbp-64]
    push rax
    push qword [rbp-40]
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jnz .L129
    jmp .L127
.L129:
    push qword [rbp-56]
    lea rax, [rbp-48]
    push rax
    push qword [rbp-40]
    push qword [rbp-64]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L130
    jmp .L2
.L130:
    push qword [rbp-48]
    push 1
    call f_jm_setDestroyed_1__hZ__xboolean ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L131
    jmp .L2
.L131:
    jmp .L126
.L127:
    cmp qword [g_jexc], 0
    je .L132
    jmp .L2
.L132:
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BulletGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L133
    jmp .L2
.L133:
    xor eax, eax
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-72], rax
    xor eax, eax
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L134:
    cmp qword [rbp-88], 0
    jnz .L136
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L136:
    mov qword [rbp-88], 0
    mov rax, [rbp-80]
    cmp rax, [rbp-24]
    jl .L137
    jmp .L135
.L137:
    push qword [rbp-72]
    lea rax, [rbp-64]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BulletGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L138
    jmp .L2
.L138:
    push qword [rbp-64]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L139
    jmp .L2
.L139:
    push qword [rbp-64]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L140
    jmp .L2
.L140:
    jmp .L134
.L135:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L141
.L115:
    cmp qword [g_jexc], 0
    je .L142
    jmp .L2
.L142:
.L141:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LeftGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L143
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LeftGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L144
    jmp .L2
.L144:
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L145:
    cmp qword [rbp-64], 0
    jnz .L147
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L147:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L148
    jmp .L146
.L148:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LeftGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L149
    jmp .L2
.L149:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L150
    jmp .L2
.L150:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L151
    jmp .L2
.L151:
    jmp .L145
.L146:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L152
.L143:
    cmp qword [g_jexc], 0
    je .L153
    jmp .L2
.L153:
.L152:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RightGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L154
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RightGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L155
    jmp .L2
.L155:
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L156:
    cmp qword [rbp-64], 0
    jnz .L158
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L158:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L159
    jmp .L157
.L159:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RightGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L160
    jmp .L2
.L160:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L161
    jmp .L2
.L161:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L162
    jmp .L2
.L162:
    jmp .L156
.L157:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L163
.L154:
    cmp qword [g_jexc], 0
    je .L164
    jmp .L2
.L164:
.L163:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FireGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L165
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FireGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L166
    jmp .L2
.L166:
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L167:
    cmp qword [rbp-64], 0
    jnz .L169
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L169:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L170
    jmp .L168
.L170:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FireGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L171
    jmp .L2
.L171:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L172
    jmp .L2
.L172:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L173
    jmp .L2
.L173:
    jmp .L167
.L168:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L174
.L165:
    cmp qword [g_jexc], 0
    je .L175
    jmp .L2
.L175:
.L174:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L176
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L177
    jmp .L2
.L177:
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L178:
    cmp qword [rbp-64], 0
    jnz .L180
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L180:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L181
    jmp .L179
.L181:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L182
    jmp .L2
.L182:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L183
    jmp .L2
.L183:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L184
    jmp .L2
.L184:
    jmp .L178
.L179:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L185
.L176:
    cmp qword [g_jexc], 0
    je .L186
    jmp .L2
.L186:
.L185:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L187
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L188
    jmp .L2
.L188:
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L189:
    cmp qword [rbp-64], 0
    jnz .L191
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L191:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L192
    jmp .L190
.L192:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L193
    jmp .L2
.L193:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L194
    jmp .L2
.L194:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L195
    jmp .L2
.L195:
    jmp .L189
.L190:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L196
.L187:
    cmp qword [g_jexc], 0
    je .L197
    jmp .L2
.L197:
.L196:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFOGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L198
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L199
    jmp .L2
.L199:
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFOGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L200
    jmp .L2
.L200:
    xor eax, eax
    mov [rbp-48], rax
    mov rax, 1
    mov [rbp-56], rax
.L201:
    cmp qword [rbp-56], 0
    jnz .L203
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    mov [rbp-48], rax
.L203:
    mov qword [rbp-56], 0
    mov rax, [rbp-48]
    cmp rax, [rbp-24]
    jl .L204
    jmp .L202
.L204:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_destroyOutsideBehavior__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFOGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_graphics__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_3__hOIO ; jsig IIII&gt;I
    add rsp, 32
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L205
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFOGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_add_1__hO ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L206
    jmp .L2
.L206:
    jmp .L207
.L205:
    cmp qword [g_jexc], 0
    je .L208
    jmp .L2
.L208:
.L207:
    jmp .L201
.L202:
    xor eax, eax
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-56], rax
    xor eax, eax
    mov [rbp-64], rax
    mov rax, 1
    mov [rbp-72], rax
.L209:
    cmp qword [rbp-72], 0
    jnz .L211
    mov rax, [rbp-64]
    add rax, 1
    movsxd rax, eax
    mov [rbp-64], rax
.L211:
    mov qword [rbp-72], 0
    push qword [rbp-8]
    mov rax, [rbp-64]
    push rax
    push qword [rbp-40]
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setl al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jnz .L212
    jmp .L210
.L212:
    push qword [rbp-56]
    lea rax, [rbp-48]
    push rax
    push qword [rbp-40]
    push qword [rbp-64]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L213
    jmp .L2
.L213:
    push qword [rbp-48]
    push 1
    call f_jm_setDestroyed_1__hZ__xboolean ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L214
    jmp .L2
.L214:
    jmp .L209
.L210:
    cmp qword [g_jexc], 0
    je .L215
    jmp .L2
.L215:
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFOGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L216
    jmp .L2
.L216:
    xor eax, eax
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-72], rax
    xor eax, eax
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L217:
    cmp qword [rbp-88], 0
    jnz .L219
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L219:
    mov qword [rbp-88], 0
    mov rax, [rbp-80]
    cmp rax, [rbp-24]
    jl .L220
    jmp .L218
.L220:
    push qword [rbp-72]
    lea rax, [rbp-64]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFOGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L221
    jmp .L2
.L221:
    push qword [rbp-64]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L222
    jmp .L2
.L222:
    push qword [rbp-64]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L223
    jmp .L2
.L223:
    jmp .L217
.L218:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L224
.L198:
    cmp qword [g_jexc], 0
    je .L225
    jmp .L2
.L225:
.L224:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L226
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L227
    jmp .L2
.L227:
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L228:
    cmp qword [rbp-64], 0
    jnz .L230
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L230:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L231
    jmp .L229
.L231:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L232
    jmp .L2
.L232:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L233
    jmp .L2
.L233:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L234
    jmp .L2
.L234:
    jmp .L228
.L229:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L235
.L226:
    cmp qword [g_jexc], 0
    je .L236
    jmp .L2
.L236:
.L235:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L237
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L238
    jmp .L2
.L238:
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L239:
    cmp qword [rbp-64], 0
    jnz .L241
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L241:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L242
    jmp .L240
.L242:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L243
    jmp .L2
.L243:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L244
    jmp .L2
.L244:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L245
    jmp .L2
.L245:
    jmp .L239
.L240:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L246
.L237:
    cmp qword [g_jexc], 0
    je .L247
    jmp .L2
.L247:
.L246:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L248
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L249
    jmp .L2
.L249:
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L250:
    cmp qword [rbp-64], 0
    jnz .L252
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L252:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L253
    jmp .L251
.L253:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L254
    jmp .L2
.L254:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L255
    jmp .L2
.L255:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L256
    jmp .L2
.L256:
    jmp .L250
.L251:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L257
.L248:
    cmp qword [g_jexc], 0
    je .L258
    jmp .L2
.L258:
.L257:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BaseGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L259
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BaseGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L260
    jmp .L2
.L260:
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L261:
    cmp qword [rbp-64], 0
    jnz .L263
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L263:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L264
    jmp .L262
.L264:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BaseGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L265
    jmp .L2
.L265:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L266
    jmp .L2
.L266:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L267
    jmp .L2
.L267:
    jmp .L261
.L262:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L268
.L259:
    cmp qword [g_jexc], 0
    je .L269
    jmp .L2
.L269:
.L268:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gameTickTimeDelayHelper ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_startTime ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_lastStartTime ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L270
    jmp .L2
.L270:
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L271
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L271
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>    call f_GD0SpecialAnimation__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PROCESS ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hUOUO ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L272
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L272:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L271:
    cmp qword [g_jexc], 0
    je .L273
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L273:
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
f_GD0SpecialAnimation__m_paint_3__pOII__xGraphics_int_int: ; jsig IIII&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 40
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
    call f_BasicColorSetUtil__s_getInstance_0 ; jsig &gt;I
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
    push qword [rbp-40]
    push qword [rbp-16]
    call f_BasicColorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_RED ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicColorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_RED ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_intValue_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setBasicColorP3_3__hOUU ; jsig IIII&gt;I
    add rsp, 32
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
    push qword [rbp+40]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_textObjectText5_2__hII__xint_int__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimation ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_textObjectText6_2__hII__xint_int__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimation ; jsig III&gt;I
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
    push qword [rbp+40]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_textObjectText7_2__hII__xint_int__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimation ; jsig III&gt;I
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
    push qword [rbp+40]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_textObjectText8_2__hII__xint_int__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimation ; jsig III&gt;I
    add rsp, 24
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
f_GD0SpecialAnimation__m_textObjectText5_2__pII: ; jsig III&gt;I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountRectangleList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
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
    cmp qword [rbp-32], 0
    je .L2
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-48]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_Count ; jsig I&gt;I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    mov rax, [rbp-16]
    push rax
    push qword [rbp-56]
    call f_jgetf_xP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-64], rax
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
    mov rax, [rbp-24]
    push rax
    push qword [rbp-56]
    call f_jgetf_yP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-72], rax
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
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_graphics__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_Width_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_graphics__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_Height_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountRectangleList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_add_1__hO__xRectangle ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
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
f_GD0SpecialAnimation__m_textObjectText6_2__pII: ; jsig III&gt;I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMRectangleList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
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
    cmp qword [rbp-32], 0
    je .L2
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-48]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>    push rax
    call f_jcast_ScoreNUM ; jsig I&gt;I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    mov rax, [rbp-16]
    push rax
    push qword [rbp-56]
    call f_jgetf_xP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-64], rax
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
    mov rax, [rbp-24]
    push rax
    push qword [rbp-56]
    call f_jgetf_yP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-72], rax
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
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_graphics__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_Width_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_graphics__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_Height_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMRectangleList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_add_1__hO__xRectangle ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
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
f_GD0SpecialAnimation__m_textObjectText7_2__pII: ; jsig III&gt;I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTRectangleList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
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
    cmp qword [rbp-32], 0
    je .L2
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-48]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_ScoreTEXT ; jsig I&gt;I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    mov rax, [rbp-16]
    push rax
    push qword [rbp-56]
    call f_jgetf_xP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-64], rax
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
    mov rax, [rbp-24]
    push rax
    push qword [rbp-56]
    call f_jgetf_yP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-72], rax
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
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_graphics__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_Width_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_graphics__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_Height_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTRectangleList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_add_1__hO__xRectangle ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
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
f_GD0SpecialAnimation__m_textObjectText8_2__pII: ; jsig III&gt;I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMRectangleList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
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
    cmp qword [rbp-32], 0
    je .L2
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-48]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_BombTextNUM ; jsig I&gt;I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    mov rax, [rbp-16]
    push rax
    push qword [rbp-56]
    call f_jgetf_xP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-64], rax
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
    mov rax, [rbp-24]
    push rax
    push qword [rbp-56]
    call f_jgetf_yP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-72], rax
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
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_graphics__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_Width_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_graphics__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_Height_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp+32]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMRectangleList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_add_1__hO__xRectangle ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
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
f_GD0SpecialAnimation__m_open_0: ; jsig I&gt;I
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
    call f_BasicMotionGesturesHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_eventListenerInterfaceLastPoint__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addListenerInterface_1__hO ; jsig II&gt;I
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
    call f_MovedMotionGesturesHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_eventListenerInterfaceLastPoint__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addListenerInterface_1__hO ; jsig II&gt;I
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
    call f_ScrolledMotionGesturesHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_eventListenerInterfaceLastPoint__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addListenerInterface_1__hO ; jsig II&gt;I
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
    call f_GDFormInputProcessor__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_open_0 ; jsig I&gt;I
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
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimation__m_close_0: ; jsig I&gt;I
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
    call f_GDFormInputProcessor__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_close_0 ; jsig I&gt;I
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
    call f_MovedMotionGesturesHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_eventListenerInterfaceLastPoint__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_removeListener_1__hO ; jsig II&gt;I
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
    call f_BasicMotionGesturesHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_eventListenerInterfaceLastPoint__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_removeListener_1__hO ; jsig II&gt;I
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
    call f_ScrolledMotionGesturesHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_eventListenerInterfaceLastPoint__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_removeListener_1__hO ; jsig II&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_motionEventListOfList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    mov [rbp-16], rax
    push qword [rbp-16]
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
    push qword [rbp-16]
    call f_jr_alen ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    xor eax, eax
    mov [rbp-40], rax
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-48], rax
    mov rax, 1
    mov [rbp-56], rax
.L7:
    push qword [rbp-48]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [rbp-56], 0
    jnz .L9
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
.L9:
    mov qword [rbp-56], 0
    mov rax, [rbp-40]
    cmp rax, [rbp-24]
    jl .L10
    jmp .L8
.L10:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-64], rax
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-72]
    call f_jm_clear_0 ; jsig I&gt;I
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
    push qword [rbp-64]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L7
.L8:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_touchMotionGestureFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NO_MOTION ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_lastMotionGestureInput__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig II&gt;I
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
; jstr cfd8ff9df2639f00921c 46 84 104 105 115 32 108 97 121 111 117 116 32 115 104 111 117 108 100 32 110 111 116 32 98 101 32 116 104 101 32 104 105 103 104 115 99 111 114 101 32 108 97 121 111 117 116
f_GD0SpecialAnimation__m_reinitInstances_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 64
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_clear ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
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
    call f_ABToGBUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-16], rax
    push qword [rbp-16]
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
    push qword [rbp-16]
    call f_jgetf_allBinaryGameLayerManager ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    xor eax, eax
    mov [rbp-32], rax
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ShipGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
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
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L6:
    cmp qword [rbp-64], 0
    jnz .L8
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L8:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-32]
    jl .L9
    jmp .L7
.L9:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ShipGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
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
    push qword [rbp-40]
    call f_jm_getDimensionalBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getAnimationBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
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
    push qword [rbp-40]
    push qword [rbp-24]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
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
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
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
    jmp .L6
.L7:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ShipGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ShipGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addAllList_1__hO ; jsig II&gt;I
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
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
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
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L17:
    cmp qword [rbp-64], 0
    jnz .L19
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L19:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-32]
    jl .L20
    jmp .L18
.L20:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    call f_jm_getDimensionalBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getAnimationBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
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
    push qword [rbp-40]
    push qword [rbp-24]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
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
    jmp .L17
.L18:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addAllList_1__hO ; jsig II&gt;I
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
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LeftGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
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
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L28:
    cmp qword [rbp-64], 0
    jnz .L30
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L30:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-32]
    jl .L31
    jmp .L29
.L31:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LeftGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L32
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>    add rsp, 16
    jmp .ret
.L32:
    push qword [rbp-40]
    call f_jm_getDimensionalBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getAnimationBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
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
    push qword [rbp-40]
    push qword [rbp-24]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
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
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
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
    jmp .L28
.L29:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LeftGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LeftGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addAllList_1__hO ; jsig II&gt;I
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
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RightGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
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
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L39:
    cmp qword [rbp-64], 0
    jnz .L41
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L41:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-32]
    jl .L42
    jmp .L40
.L42:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RightGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-40]
    call f_jm_getDimensionalBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getAnimationBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-40]
    push qword [rbp-24]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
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
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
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
    jmp .L39
.L40:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RightGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RightGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addAllList_1__hO ; jsig II&gt;I
    add rsp, 16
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
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FireGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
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
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L50:
    cmp qword [rbp-64], 0
    jnz .L52
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L52:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-32]
    jl .L53
    jmp .L51
.L53:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FireGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-40]
    call f_jm_getDimensionalBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getAnimationBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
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
    push qword [rbp-40]
    push qword [rbp-24]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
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
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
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
    jmp .L50
.L51:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FireGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FireGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addAllList_1__hO ; jsig II&gt;I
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
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>.L60:
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L61:
    cmp qword [rbp-64], 0
    jnz .L63
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L63:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-32]
    jl .L64
    jmp .L62
.L64:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-40]
    call f_jm_getDimensionalBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getAnimationBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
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
    push qword [rbp-40]
    push qword [rbp-24]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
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
    jmp .L61
.L62:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addAllList_1__hO ; jsig II&gt;I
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
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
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
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L72:
    cmp qword [rbp-64], 0
    jnz .L74
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L74:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-32]
    jl .L75
    jmp .L73
.L75:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-40]
    call f_jm_getDimensionalBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getAnimationBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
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
    push qword [rbp-40]
    push qword [rbp-24]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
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
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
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
    jmp .L72
.L73:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addAllList_1__hO ; jsig II&gt;I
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
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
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
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L83:
    cmp qword [rbp-64], 0
    jnz .L85
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L85:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-32]
    jl .L86
    jmp .L84
.L86:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-40]
    call f_jm_getDimensionalBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getAnimationBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-40]
    push qword [rbp-24]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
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
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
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
    jmp .L83
.L84:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_CountGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addAllList_1__hO ; jsig II&gt;I
    add rsp, 16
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
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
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
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L94:
    cmp qword [rbp-64], 0
    jnz .L96
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L96:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-32]
    jl .L97
    jmp .L95
.L97:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-40]
    call f_jm_getDimensionalBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getAnimationBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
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
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-40]
    push qword [rbp-24]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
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
    jmp .L94
.L95:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addAllList_1__hO ; jsig II&gt;I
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
    call f_GD0SpecialAnimation__uget_builder ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_build_0 ; jsig I&gt;I
    add rsp, 8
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
    call f_GD0SpecialAnimation__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_cfd8ff9df2639f00921c]
    shr rax, 3
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PROCESS ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOU ; jsig IIII&gt;I
    add rsp, 32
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jsetf_highscoreSubmissionComplete__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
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
    push 0
    call f_GD0SpecialAnimation__uset_clear ; jsig II&gt;I
    add rsp, 16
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
f_GD0SpecialAnimation__m_reset_0: ; jsig I&gt;I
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
    push 1
    call f_GD0SpecialAnimation__uset_clear ; jsig II&gt;I
    add rsp, 16
    call f_GDFormInputProcessor__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader1GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader1CacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader2GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader2CacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader3GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Invader3CacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ShipGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ShipCacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundCacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
    add rsp, 8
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BulletGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BulletCacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LeftGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LeftCacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RightGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RightCacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
    add rsp, 8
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FireGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FireCacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
    add rsp, 8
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTRectangleList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
    add rsp, 8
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTCacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMRectangleList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMCacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
    add rsp, 8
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFOGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
    add rsp, 8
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_UFOCacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
    add rsp, 8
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombCacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
    add rsp, 8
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountRectangleList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L31
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L31:
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountCacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMRectangleList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMCacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
    add rsp, 8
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BaseGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BaseCacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_gdNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
f_GD0SpecialAnimation__m_getGlobals_0: ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimation__uget_globals ; jsig I&gt;I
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

</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>;layoutName=Title
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD1SpecialAnimation extends GDSpecialAnimation
; jfield GD1SpecialAnimation nullUtil arrayUtil pointFactory rectangleCollisionUtil gameTickTimeDelayHelper gdNodeStatsFactory stringBuilder gdNodes gdUtil gameGlobals gdExtensionGDNodes gdGlobalsSpecialAnimation globals builder touchMotionGestureFactory clear
; jreflect GD1SpecialAnimation nullUtil:18:NullUtil arrayUtil:18:ArrayUtil pointFactory:18:PointFactory rectangleCollisionUtil:18:RectangleCollisionUtil gameTickTimeDelayHelper:18:GameTickTimeDelayHelper gdNodeStatsFactory:18:BaseGDNodeStats stringBuilder:18:StringMaker gdNodes:18:GDNodes gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals gdExtensionGDNodes:18:GDExtensionGDNodes gdGlobalsSpecialAnimation:18:GDGlobalsSpecialAnimation globals:18:GD1SpecialAnimationGlobals builder:18:GD1SpecialAnimationBuilder touchMotionGestureFactory:18:TouchMotionGestureFactory clear:2:boolean
; jprim GD1SpecialAnimation clear
; jfref GD1SpecialAnimation nullUtil:NullUtil arrayUtil:ArrayUtil pointFactory:PointFactory rectangleCollisionUtil:RectangleCollisionUtil gameTickTimeDelayHelper:GameTickTimeDelayHelper gdNodeStatsFactory:BaseGDNodeStats stringBuilder:StringMaker gdNodes:GDNodes gdUtil:GDUtil gameGlobals:GDGameGlobals gdExtensionGDNodes:GDExtensionGDNodes gdGlobalsSpecialAnimation:GDGlobalsSpecialAnimation globals:GD1SpecialAnimationGlobals builder:GD1SpecialAnimationBuilder touchMotionGestureFactory:TouchMotionGestureFactory
section .data
g_GD1SpecialAnimation__sinit: dq 0
g_GD1SpecialAnimation__sv_instance: dq 0
section .text
f_GD1SpecialAnimation__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD1SpecialAnimation__clinit ; jsig &gt;I
    push qword [g_GD1SpecialAnimation__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimation__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD1SpecialAnimation__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD1SpecialAnimation__sv_instance]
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
f_GD1SpecialAnimation__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD1SpecialAnimation__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD1SpecialAnimation__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_GDSpecialAnimation__clinit ; jsig &gt;I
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
    lea rax, [g_GD1SpecialAnimation__sv_instance]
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
f_GD1SpecialAnimation__initFields: ; jsig I&gt;I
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
    call f_NullUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimation__uset_nullUtil ; jsig II&gt;I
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
    call f_ArrayUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimation__uset_arrayUtil ; jsig II&gt;I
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
    call f_PointFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimation__uset_pointFactory ; jsig II&gt;I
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
    call f_RectangleCollisionUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimation__uset_rectangleCollisionUtil ; jsig II&gt;I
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
    call f_GameTickTimeDelayHelperFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimation__uset_gameTickTimeDelayHelper ; jsig II&gt;I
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
    call f_GDNodeStatsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimation__uset_gdNodeStatsFactory ; jsig II&gt;I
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
    call f_StringMaker__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimation__uset_stringBuilder ; jsig II&gt;I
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
    call f_GDNodeUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    push 1
    call f_jm_getOrCreateInstance_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD1SpecialAnimation__uset_gdNodes ; jsig II&gt;I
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
    call f_GDUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimation__uset_gdUtil ; jsig II&gt;I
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
    call f_GDGameGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimation__uset_gameGlobals ; jsig II&gt;I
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
    call f_GDExtensionGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimation__uset_gdExtensionGDNodes ; jsig II&gt;I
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
    call f_GDGlobalsSpecialAnimation__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimation__uset_gdGlobalsSpecialAnimation ; jsig II&gt;I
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
    call f_TouchMotionGestureFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimation__uset_touchMotionGestureFactory ; jsig II&gt;I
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
    push 0
    call f_GD1SpecialAnimation__uset_clear ; jsig II&gt;I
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
f_GD1SpecialAnimation__s_getInstance_2__pOO: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 48
    call f_GD1SpecialAnimation__clinit ; jsig &gt;I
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
    call f_ABToGBUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-32], rax
    push qword [rbp-32]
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
    push qword [rbp-16]
    call f_jsetf_abCanvas ; jsig II&gt;I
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
    push qword [rbp-32]
    push qword [rbp-24]
    call f_jsetf_allBinaryGameLayerManager ; jsig II&gt;I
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
    push qword [rbp-8]
    call f_GD1SpecialAnimation__sget_instance ; jsig &gt;I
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>    add rsp, 16
    test rax, rax
    jz .L4
    call f_GD1SpecialAnimation__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimation__sset_instance ; jsig I&gt;I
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
    jmp .L6
.L4:
    cmp qword [g_jexc], 0
    je .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L8
.L7:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-40], rax
    call f_GD1SpecialAnimation__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD1SpecialAnimation ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-48]
    call f_jm_reinitInstances_0 ; jsig I&gt;I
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
    push qword [rbp-40]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L8:
.L6:
    push qword [rbp-8]
    call f_GD1SpecialAnimation__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD1SpecialAnimation ; jsig I&gt;I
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
f_GD1SpecialAnimation__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD1SpecialAnimation__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD1SpecialAnimation__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD1SpecialAnimation ; jsig I&gt;I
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
f_GD1SpecialAnimation__init_0: ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GDSpecialAnimation__init_0 ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimation__initFields ; jsig I&gt;I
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
    call f_GD1SpecialAnimation__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hUOS ; jsig IIII&gt;I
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
    call f_GD1LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD1LayoutUtil ; jsig I&gt;I
    add rsp, 8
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
    mov rax, 1
    mov [rbp-24], rax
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
    mov [rbp-32], rax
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
    call f_GD1SpecialAnimation__uget_gdNodeStatsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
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
    call f_GD1SpecialAnimationGlobals__s_getInstanceOrCreate_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimation__uset_globals ; jsig II&gt;I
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
    call f_GD1GDObjectsFactory__s_getInstanceOrCreate_0 ; jsig &gt;I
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
    call f_GD1SpecialAnimationBuilder__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimation__uset_builder ; jsig II&gt;I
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
    call f_GD1SpecialAnimation__uget_gdNodeStatsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_stringBuilder ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_jm_log_2__hOO ; jsig III&gt;I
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
    call f_GD1SpecialAnimation__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hUOS ; jsig IIII&gt;I
    add rsp, 32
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
f_GD1SpecialAnimation__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD1SpecialAnimation__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1SpecialAnimation
    push jsize_GD1SpecialAnimation
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD1SpecialAnimation__init_0 ; jsig I&gt;I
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
f_GD1SpecialAnimation__m_processMotionEvents_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 88
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_motionEventListOfList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_processingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp-16]
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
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
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    xor eax, eax
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-56], rax
    xor eax, eax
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
    cmp rax, [rbp-24]
    jl .L6
    jmp .L4
.L6:
    push qword [rbp-40]
    lea rax, [rbp-32]
    push rax
    push qword [rbp-16]
    push qword [rbp-72]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_MotionGestureEvent ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-56]
    lea rax, [rbp-48]
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>    push rax
    push qword [rbp-32]
    call f_jm_getMotionGesture_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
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
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_touchMotionGestureFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PRESSED ; jsig I&gt;I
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
    jz .L9
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jsetf_lastMotionGestureInput__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig II&gt;I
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
    mov qword [rbp-64], 1
    jmp .L11
.L9:
    cmp qword [g_jexc], 0
    je .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L13
.L12:
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_touchMotionGestureFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RELEASED ; jsig I&gt;I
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
    jz .L14
    cmp qword [rbp-64], 0
    jz .L15
    mov rax, [rbp-72]
    mov [rbp-24], rax
    jmp .L4
.L15:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jsetf_lastMotionGestureInput__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig II&gt;I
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
    jmp .L17
.L14:
    cmp qword [g_jexc], 0
    je .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L18:
.L17:
.L13:
.L11:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_lastPointGDNode__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_lastMotionGestureInput__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_processMotion_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_mouseButtonGDNode_22392__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_lastMotionGestureInput__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_processMotion_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_touchMotionGestureFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RELEASED ; jsig I&gt;I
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
    jz .L21
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_mouseButtonGDNode_22392__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_processReleased_0 ; jsig I&gt;I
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
    jmp .L23
.L21:
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L24:
.L23:
    jmp .L3
.L4:
    xor eax, eax
    mov [rbp-72], rax
    mov rax, 1
    mov [rbp-80], rax
.L25:
    cmp qword [rbp-80], 0
    jnz .L27
    mov rax, [rbp-72]
    add rax, 1
    movsxd rax, eax
    mov [rbp-72], rax
.L27:
    mov qword [rbp-80], 0
    mov rax, [rbp-72]
    cmp rax, [rbp-24]
    jl .L28
    jmp .L26
.L28:
    push qword [rbp-16]
    push 0
    call f_jm_removeAt_1__hI__xint ; jsig II&gt;I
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
    jmp .L25
.L26:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_scrollingMotionEventListOfList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_processingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-72]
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
    lea rax, [rbp-24]
    push rax
    push qword [rbp-72]
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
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
    mov qword [rbp-64], 0
    xor eax, eax
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L32:
    cmp qword [rbp-88], 0
    jnz .L34
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L34:
    mov qword [rbp-88], 0
    mov rax, [rbp-80]
    cmp rax, [rbp-24]
    jl .L35
    jmp .L33
.L35:
    push qword [rbp-40]
    lea rax, [rbp-32]
    push rax
    push qword [rbp-72]
    push qword [rbp-80]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_MotionGestureEvent ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-56]
    lea rax, [rbp-48]
    push rax
    push qword [rbp-32]
    call f_jm_getMotionGesture_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_touchMotionGestureFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PRESSED ; jsig I&gt;I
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
    jz .L38
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jsetf_lastMotionGestureInput__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig II&gt;I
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
    mov qword [rbp-64], 1
    jmp .L40
.L38:
    cmp qword [g_jexc], 0
    je .L41
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L42
.L41:
    push qword [rbp-8]
    mov rax, [rbp-48]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_touchMotionGestureFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RELEASED ; jsig I&gt;I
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
    jz .L43
    cmp qword [rbp-64], 0
    jz .L44
    mov rax, [rbp-80]
    mov [rbp-24], rax
    jmp .L33
.L44:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jsetf_lastScrollingMotionGestureInput__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig II&gt;I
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
    jmp .L46
.L43:
    cmp qword [g_jexc], 0
    je .L47
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L47:
.L46:
.L42:
.L40:
    jmp .L32
.L33:
    xor eax, eax
    mov [rbp-80], rax
    mov rax, 1
    mov [rbp-88], rax
.L48:
    cmp qword [rbp-88], 0
    jnz .L50
    mov rax, [rbp-80]
    add rax, 1
    movsxd rax, eax
    mov [rbp-80], rax
.L50:
    mov qword [rbp-88], 0
    mov rax, [rbp-80]
    cmp rax, [rbp-24]
    jl .L51
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>    jmp .L49
.L51:
    push qword [rbp-72]
    push 0
    call f_jm_removeAt_1__hI__xint ; jsig II&gt;I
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
    jmp .L48
.L49:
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
f_GD1SpecialAnimation__m_process_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 64
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-16], rax
.L1:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_loop_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_processingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jsetf_processingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jsetf_inUseMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    jmp .L7
.L4:
    cmp qword [g_jexc], 0
    je .L8
    jmp .L2
    jmp .L9
.L8:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jsetf_processingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    jmp .L2
.L10:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jsetf_inUseMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L2
.L11:
.L9:
.L7:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_processingScrollingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jsetf_processingScrollingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L2
.L13:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jsetf_inUseScrollingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    jmp .L15
.L12:
    cmp qword [g_jexc], 0
    je .L16
    jmp .L2
    jmp .L17
.L16:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jsetf_processingScrollingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L2
.L18:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jsetf_inUseScrollingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L2
.L19:
.L17:
.L15:
    push qword [rbp+16]
    call f_jm_processMotionEvents_0__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimation ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L2
.L20:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gdNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L2
.L21:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gdGlobalsSpecialAnimation ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    jmp .L2
.L22:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22250__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    jmp .L2
.L23:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22387__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L24
    jmp .L2
.L24:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22424__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_process_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L25
    jmp .L2
.L25:
    xor eax, eax
    mov [rbp-24], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L26
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L27
    jmp .L2
.L27:
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L28:
    cmp qword [rbp-64], 0
    jnz .L30
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L30:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L31
    jmp .L29
.L31:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L32
    jmp .L2
.L32:
    push qword [rbp-40]
    push qword [rbp+16]
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>    call f_GD1SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L33
    jmp .L2
.L33:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L34
    jmp .L2
.L34:
    jmp .L28
.L29:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L35
.L26:
    cmp qword [g_jexc], 0
    je .L36
    jmp .L2
.L36:
.L35:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L37
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L38
    jmp .L2
.L38:
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L39:
    cmp qword [rbp-64], 0
    jnz .L41
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L41:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L42
    jmp .L40
.L42:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L43
    jmp .L2
.L43:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L44
    jmp .L2
.L44:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L45
    jmp .L2
.L45:
    jmp .L39
.L40:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L46
.L37:
    cmp qword [g_jexc], 0
    je .L47
    jmp .L2
.L47:
.L46:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L48
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L49
    jmp .L2
.L49:
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L50:
    cmp qword [rbp-64], 0
    jnz .L52
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L52:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L53
    jmp .L51
.L53:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L54
    jmp .L2
.L54:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L55
    jmp .L2
.L55:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L56
    jmp .L2
.L56:
    jmp .L50
.L51:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L57
.L48:
    cmp qword [g_jexc], 0
    je .L58
    jmp .L2
.L58:
.L57:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L59
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L60
    jmp .L2
.L60:
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L61:
    cmp qword [rbp-64], 0
    jnz .L63
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L63:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L64
    jmp .L62
.L64:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L65
    jmp .L2
.L65:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L66
    jmp .L2
.L66:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L67
    jmp .L2
.L67:
    jmp .L61
.L62:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L68
.L59:
    cmp qword [g_jexc], 0
    je .L69
    jmp .L2
.L69:
.L68:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L70
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    lea rax, [rbp-24]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L71
    jmp .L2
.L71:
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L72:
    cmp qword [rbp-64], 0
    jnz .L74
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L74:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L75
    jmp .L73
.L75:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L76
    jmp .L2
.L76:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L77
    jmp .L2
.L77:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_animate_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L78
    jmp .L2
.L78:
    jmp .L72
.L73:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L79
.L70:
    cmp qword [g_jexc], 0
    je .L80
    jmp .L2
.L80:
.L79:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gameTickTimeDelayHelper ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_startTime ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_lastStartTime ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L81
    jmp .L2
.L81:
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L82
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L82
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PROCESS ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hUOUO ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L83
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L83:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L82:
    cmp qword [g_jexc], 0
    je .L84
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L84:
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
f_GD1SpecialAnimation__m_paint_3__pOII__xGraphics_int_int: ; jsig IIII&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 40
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
    call f_BasicColorSetUtil__s_getInstance_0 ; jsig &gt;I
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
    push qword [rbp-40]
    push qword [rbp-16]
    call f_BasicColorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_RED ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicColorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_RED ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_intValue_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setBasicColorP3_3__hOUU ; jsig IIII&gt;I
    add rsp, 32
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
    push qword [rbp+40]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_textObjectText1_2__hII__xint_int__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimation ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_textObjectText2_2__hII__xint_int__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimation ; jsig III&gt;I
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
    push qword [rbp+40]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_textObjectText4_2__hII__xint_int__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimation ; jsig III&gt;I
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
    push qword [rbp+40]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_textObjectText5_2__hII__xint_int__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimation ; jsig III&gt;I
    add rsp, 24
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
f_GD1SpecialAnimation__m_textObjectText1_2__pII: ; jsig III&gt;I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleRectangleList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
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
    cmp qword [rbp-32], 0
    je .L2
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_TitleGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-48]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_Title ; jsig I&gt;I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    mov rax, [rbp-16]
    push rax
    push qword [rbp-56]
    call f_jgetf_xP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-64], rax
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
    mov rax, [rbp-24]
    push rax
    push qword [rbp-56]
    call f_jgetf_yP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-72], rax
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
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_graphics__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_Width_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_graphics__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_Height_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleRectangleList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_add_1__hO__xRectangle ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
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
f_GD1SpecialAnimation__m_textObjectText2_2__pII: ; jsig III&gt;I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2RectangleList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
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
    cmp qword [rbp-32], 0
    je .L2
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-48]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_Instruction2 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    mov rax, [rbp-16]
    push rax
    push qword [rbp-56]
    call f_jgetf_xP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-64], rax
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
    mov rax, [rbp-24]
    push rax
    push qword [rbp-56]
    call f_jgetf_yP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-72], rax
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
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_graphics__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_Width_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_graphics__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_Height_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2RectangleList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_add_1__hO__xRectangle ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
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
f_GD1SpecialAnimation__m_textObjectText4_2__pII: ; jsig III&gt;I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1RectangleList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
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
    cmp qword [rbp-32], 0
    je .L2
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-48]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_Instruction1 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
    mov rax, [rbp-16]
    push rax
    push qword [rbp-56]
    call f_jgetf_xP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-64], rax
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
    mov rax, [rbp-24]
    push rax
    push qword [rbp-56]
    call f_jgetf_yP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-72], rax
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
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_graphics__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_Width_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_graphics__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_Height_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1RectangleList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_add_1__hO__xRectangle ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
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
f_GD1SpecialAnimation__m_textObjectText5_2__pII: ; jsig III&gt;I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bRectangleList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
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
    cmp qword [rbp-32], 0
    je .L2
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-48]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_Instruction1b ; jsig I&gt;I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-56]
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
    mov rax, [rbp-16]
    push rax
    push qword [rbp-56]
    call f_jgetf_xP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-64], rax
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
    mov rax, [rbp-24]
    push rax
    push qword [rbp-56]
    call f_jgetf_yP__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    mov [rbp-72], rax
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
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_pointFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-64]
    push qword [rbp-72]
    call f_jm_createXY_2__hII ; jsig III&gt;I
    add rsp, 24
    push rax
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_graphics__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_Width_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-56]
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_graphics__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_Height_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_Rectangle__new_3 ; jsig III&gt;I
    add rsp, 24
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp+32]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bRectangleList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-80]
    call f_jm_add_1__hO__xRectangle ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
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
f_GD1SpecialAnimation__m_open_0: ; jsig I&gt;I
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
    call f_BasicMotionGesturesHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_eventListenerInterfaceLastPoint__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addListenerInterface_1__hO ; jsig II&gt;I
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
    call f_MovedMotionGesturesHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_eventListenerInterfaceLastPoint__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addListenerInterface_1__hO ; jsig II&gt;I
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
    call f_ScrolledMotionGesturesHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_eventListenerInterfaceLastPoint__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addListenerInterface_1__hO ; jsig II&gt;I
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
    call f_GDFormInputProcessor__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_open_0 ; jsig I&gt;I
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
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimation__m_close_0: ; jsig I&gt;I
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
    call f_GDFormInputProcessor__s_getInstance_0 ; jsig &gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>    push rax
    call f_jm_close_0 ; jsig I&gt;I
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
    call f_MovedMotionGesturesHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_eventListenerInterfaceLastPoint__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_removeListener_1__hO ; jsig II&gt;I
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
    call f_BasicMotionGesturesHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_eventListenerInterfaceLastPoint__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_removeListener_1__hO ; jsig II&gt;I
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
    call f_ScrolledMotionGesturesHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_eventListenerInterfaceLastPoint__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_removeListener_1__hO ; jsig II&gt;I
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
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_motionEventListOfList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    mov [rbp-16], rax
    push qword [rbp-16]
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
    push qword [rbp-16]
    call f_jr_alen ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    xor eax, eax
    mov [rbp-40], rax
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-48], rax
    mov rax, 1
    mov [rbp-56], rax
.L7:
    push qword [rbp-48]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [rbp-56], 0
    jnz .L9
    mov rax, [rbp-40]
    add rax, 1
    movsxd rax, eax
    mov [rbp-40], rax
.L9:
    mov qword [rbp-56], 0
    mov rax, [rbp-40]
    cmp rax, [rbp-24]
    jl .L10
    jmp .L8
.L10:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-64], rax
    push qword [rbp-16]
    push qword [rbp-40]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-72]
    call f_jm_clear_0 ; jsig I&gt;I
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
    push qword [rbp-64]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L7
.L8:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_touchMotionGestureFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NO_MOTION ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_lastMotionGestureInput__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig II&gt;I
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
; jstr cfd8ff9df2639f00921c 46 84 104 105 115 32 108 97 121 111 117 116 32 115 104 111 117 108 100 32 110 111 116 32 98 101 32 116 104 101 32 104 105 103 104 115 99 111 114 101 32 108 97 121 111 117 116
f_GD1SpecialAnimation__m_reinitInstances_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 64
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_clear ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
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
.L1:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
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
    call f_ABToGBUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-16], rax
    push qword [rbp-16]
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
    push qword [rbp-16]
    call f_jgetf_allBinaryGameLayerManager ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    xor eax, eax
    mov [rbp-32], rax
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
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
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L6:
    cmp qword [rbp-64], 0
    jnz .L8
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L8:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-32]
    jl .L9
    jmp .L7
.L9:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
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
    push qword [rbp-40]
    call f_jm_getDimensionalBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getAnimationBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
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
    push qword [rbp-40]
    push qword [rbp-24]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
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
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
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
    jmp .L6
.L7:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addAllList_1__hO ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L15:
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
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
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L17:
    cmp qword [rbp-64], 0
    jnz .L19
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L19:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-32]
    jl .L20
    jmp .L18
.L20:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    call f_jm_getDimensionalBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getAnimationBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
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
    push qword [rbp-40]
    push qword [rbp-24]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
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
    jmp .L17
.L18:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addAllList_1__hO ; jsig II&gt;I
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
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1GDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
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
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L28:
    cmp qword [rbp-64], 0
    jnz .L30
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L30:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-32]
    jl .L31
    jmp .L29
.L31:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1GDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-40]
    call f_jm_getDimensionalBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getAnimationBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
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
    push qword [rbp-40]
    push qword [rbp-24]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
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
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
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
    jmp .L28
.L29:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1GDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addAllList_1__hO ; jsig II&gt;I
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
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2GDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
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
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L39:
    cmp qword [rbp-64], 0
    jnz .L41
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L41:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-32]
    jl .L42
    jmp .L40
.L42:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2GDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-40]
    call f_jm_getDimensionalBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getAnimationBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-40]
    push qword [rbp-24]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
</xsl:text>
</xsl:template>

<xsl:template name="fragment31">
<xsl:text>    test rax, rax
    jz .L46
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L46:
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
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
    jmp .L39
.L40:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2GDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addAllList_1__hO ; jsig II&gt;I
    add rsp, 16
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
    lea rax, [rbp-32]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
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
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L50:
    cmp qword [rbp-64], 0
    jnz .L52
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L52:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-32]
    jl .L53
    jmp .L51
.L53:
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-40]
    call f_jm_getDimensionalBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getAnimationBehavior_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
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
    push qword [rbp-40]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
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
    push qword [rbp-40]
    push qword [rbp-24]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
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
    push qword [rbp-24]
    push qword [rbp-40]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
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
    jmp .L50
.L51:
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addAllList_1__hO ; jsig II&gt;I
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
    call f_GD1SpecialAnimation__uget_builder ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_build_0 ; jsig I&gt;I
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
    call f_GD1SpecialAnimation__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_cfd8ff9df2639f00921c]
    shr rax, 3
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PROCESS ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOU ; jsig IIII&gt;I
    add rsp, 32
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
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jsetf_highscoreSubmissionComplete__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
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
    push 0
    call f_GD1SpecialAnimation__uset_clear ; jsig II&gt;I
    add rsp, 16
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
f_GD1SpecialAnimation__m_reset_0: ; jsig I&gt;I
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
    push 1
    call f_GD1SpecialAnimation__uset_clear ; jsig II&gt;I
    add rsp, 16
    call f_GDFormInputProcessor__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundCacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleRectangleList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleCacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1RectangleList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
</xsl:text>
</xsl:template>

<xsl:template name="fragment32">
<xsl:text>    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1CacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2RectangleList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
    add rsp, 8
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
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2CacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bRectangleList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bCacheGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_gdNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_clear_0 ; jsig I&gt;I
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
f_GD1SpecialAnimation__m_getGlobals_0: ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimation__uget_globals ; jsig I&gt;I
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

</xsl:text>
</xsl:template>
</xsl:stylesheet>
