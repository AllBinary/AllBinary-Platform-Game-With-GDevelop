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
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutBuilder</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;objectsGroupsAsString=,Enemy,
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD0SpecialAnimationBuilder extends SpecialAnimation
; jfield GD0SpecialAnimationBuilder nullUtil arrayUtil pointFactory basicColorUtil smallBasicColorCacheFactory gameTickDisplayInfoSingleton smallIntegerSingletonFactory gameGlobalsFactory objectStrings gdNodeStatsFactory gdUtil gameGlobals gdExtensionGDNodes globals gdGlobalsObjectsFactory gdObjectsFactory
; jreflect GD0SpecialAnimationBuilder nullUtil:18:NullUtil arrayUtil:18:ArrayUtil pointFactory:18:PointFactory basicColorUtil:18:BasicColorUtil smallBasicColorCacheFactory:18:SmallBasicColorCacheFactory gameTickDisplayInfoSingleton:18:GameTickDisplayInfoSingleton smallIntegerSingletonFactory:18:SmallIntegerSingletonFactory gameGlobalsFactory:18:GameGlobalsFactory objectStrings:18:GDObjectStrings gdNodeStatsFactory:18:BaseGDNodeStats gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals gdExtensionGDNodes:18:GDExtensionGDNodes globals:18:GD0SpecialAnimationGlobals gdGlobalsObjectsFactory:18:GDGlobalsGDObjectsFactory gdObjectsFactory:18:GD0GDObjectsFactory
; jfref GD0SpecialAnimationBuilder nullUtil:NullUtil arrayUtil:ArrayUtil pointFactory:PointFactory basicColorUtil:BasicColorUtil smallBasicColorCacheFactory:SmallBasicColorCacheFactory gameTickDisplayInfoSingleton:GameTickDisplayInfoSingleton smallIntegerSingletonFactory:SmallIntegerSingletonFactory gameGlobalsFactory:GameGlobalsFactory objectStrings:GDObjectStrings gdNodeStatsFactory:BaseGDNodeStats gdUtil:GDUtil gameGlobals:GDGameGlobals gdExtensionGDNodes:GDExtensionGDNodes globals:GD0SpecialAnimationGlobals gdGlobalsObjectsFactory:GDGlobalsGDObjectsFactory gdObjectsFactory:GD0GDObjectsFactory
section .data
g_GD0SpecialAnimationBuilder__sinit: dq 0
section .text
f_GD0SpecialAnimationBuilder__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0SpecialAnimationBuilder__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0SpecialAnimationBuilder__sinit], 1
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
f_GD0SpecialAnimationBuilder__initFields: ; jsig I&gt;I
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
    call f_GD0SpecialAnimationBuilder__uset_nullUtil ; jsig II&gt;I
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
    call f_GD0SpecialAnimationBuilder__uset_arrayUtil ; jsig II&gt;I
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
    call f_GD0SpecialAnimationBuilder__uset_pointFactory ; jsig II&gt;I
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
    call f_BasicColorUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder__uset_basicColorUtil ; jsig II&gt;I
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
    call f_SmallBasicColorCacheFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder__uset_smallBasicColorCacheFactory ; jsig II&gt;I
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
    call f_GameTickDisplayInfoSingleton__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder__uset_gameTickDisplayInfoSingleton ; jsig II&gt;I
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
    call f_SmallIntegerSingletonFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder__uset_smallIntegerSingletonFactory ; jsig II&gt;I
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
    call f_GameGlobalsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder__uset_gameGlobalsFactory ; jsig II&gt;I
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
    call f_GDObjectStrings__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder__uset_objectStrings ; jsig II&gt;I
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
    call f_GDNodeStatsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder__uset_gdNodeStatsFactory ; jsig II&gt;I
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
    call f_GDUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder__uset_gdUtil ; jsig II&gt;I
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
    call f_GDGameGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder__uset_gameGlobals ; jsig II&gt;I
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
    call f_GDExtensionGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder__uset_gdExtensionGDNodes ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder__uset_globals ; jsig II&gt;I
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
    call f_GDGlobalsGDObjectsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder__uset_gdGlobalsObjectsFactory ; jsig II&gt;I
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
    call f_GD0GDObjectsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder__uset_gdObjectsFactory ; jsig II&gt;I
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
; jstr 038c3affedbd4f9b969f 33 71 68 48 83 112 101 99 105 97 108 65 110 105 109 97 116 105 111 110 73 109 97 103 101 82 101 115 111 117 114 99 101 115
f_GD0SpecialAnimationBuilder__m_createSpecialAnimationImageResources_0: ; jsig I&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-16], rax
.L1:
    call f_GD0SpecialAnimationImageResources__s_getInstanceOrCreate_0 ; jsig &gt;I
    mov [rbp-24], rax
    cmp qword [g_jexc], 0
    je .L3
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    jmp .L2
.L3:
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L4
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION_LABEL ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_038c3affedbd4f9b969f]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L4:
    cmp qword [g_jexc], 0
    je .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-8]
    push 0
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 1ad8a0bd4a6db4893596 38 71 68 48 83 112 101 99 105 97 108 65 110 105 109 97 116 105 111 110 84 111 117 99 104 73 109 97 103 101 82 101 115 111 117 114 99 101 115
f_GD0SpecialAnimationBuilder__m_createSpecialAnimationTouchImageResources_0: ; jsig I&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-16], rax
.L1:
    call f_GD0SpecialAnimationTouchImageResources__s_getInstanceOrCreate_0 ; jsig &gt;I
    mov [rbp-24], rax
    cmp qword [g_jexc], 0
    je .L3
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    jmp .L2
.L3:
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L4
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION_LABEL ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_1ad8a0bd4a6db4893596]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L4:
    cmp qword [g_jexc], 0
    je .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-8]
    push 0
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationBuilder__m_createSpecialAnimationGDResources_0: ; jsig I&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-16], rax
.L1:
    call f_GD0SpecialAnimationGDResources__s_getInstanceOrCreate_0 ; jsig &gt;I
    mov [rbp-24], rax
    cmp qword [g_jexc], 0
    je .L3
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    jmp .L2
.L3:
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L4
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L4:
    cmp qword [g_jexc], 0
    je .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-8]
    push 0
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr ddd06f5765103e9e2f94 38 71 68 71 108 111 98 97 108 83 112 101 99 105 97 108 65 110 105 109 97 116 105 111 110 73 109 97 103 101 82 101 115 111 117 114 99 101 115
f_GD0SpecialAnimationBuilder__m_createGlobalSpecialAnimationImageResources_0: ; jsig I&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-16], rax
.L1:
    call f_GDGlobalSpecialAnimationImageResources__s_getInstanceOrCreate_0 ; jsig &gt;I
    mov [rbp-24], rax
    cmp qword [g_jexc], 0
    je .L3
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    jmp .L2
.L3:
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L4
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION_LABEL ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_ddd06f5765103e9e2f94]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L4:
    cmp qword [g_jexc], 0
    je .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-8]
    push 0
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationBuilder__m_createGlobalsSpecialAnimationGDResources_0: ; jsig I&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-16], rax
.L1:
    call f_GDGlobalsGDResources__s_getInstanceOrCreate_0 ; jsig &gt;I
    mov [rbp-24], rax
    cmp qword [g_jexc], 0
    je .L3
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    jmp .L2
.L3:
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L4
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L4:
    cmp qword [g_jexc], 0
    je .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-8]
    push 0
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 6d7c2bef09f48ce1df72 35 58 71 68 48 83 112 101 99 105 97 108 65 110 105 109 97 116 105 111 110 66 117 105 108 100 101 114 32 115 99 97 108 101 58 32
f_GD0SpecialAnimationBuilder__init_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 264
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp+16]
    call f_AnimationBehavior__s_getInstance_0 ; jsig &gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    push rax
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
    call f_GD0SpecialAnimationBuilder__initFields ; jsig I&gt;I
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
    call f_GD0LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD0LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-16], rax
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
    mov rax, 1
    mov [rbp-24], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-32], rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_StringMaker__new_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    lea rax, [jlso_6d7c2bef09f48ce1df72]
    shr rax, 3
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jm_appendfloat_1__hD ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOS ; jsig IIII&gt;I
    add rsp, 32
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
    call f_GD0SpecialAnimationBuilder__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_eventListenerInterfaceLastPoint__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig II&gt;I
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
    call f_GD0SpecialAnimationBuilder__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push -14489
    call f_GD0SpecialAnimationBuilder_1__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jsetf_lastPointGDNode__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig II&gt;I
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
    call f_GD0SpecialAnimationBuilder__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push -19564
    call f_GD0SpecialAnimationBuilder_2__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jsetf_mouseButtonGDNode_19564__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig II&gt;I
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
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-64], rax
    xor eax, eax
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-80], rax
    xor eax, eax
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-96], rax
    xor eax, eax
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-112], rax
    xor eax, eax
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-128], rax
    xor eax, eax
    mov [rbp-136], rax
    push qword [rbp-136]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    xor eax, eax
    mov [rbp-152], rax
    push qword [rbp-152]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-160], rax
    xor eax, eax
    mov [rbp-168], rax
    push qword [rbp-168]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-176], rax
    xor eax, eax
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-192], rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    mov [rbp-200], rax
    push qword [rbp-200]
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
    push qword [rbp-200]
    call f_jr_alen ; jsig I&gt;I
    add rsp, 8
    mov [rbp-208], rax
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
    call f_jm_createGlobalSpecialAnimationImageResources_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-216], rax
    push qword [rbp-216]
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
    push qword [rbp+16]
    call f_jm_createSpecialAnimationImageResources_0__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationBuilder ; jsig I&gt;I
    add rsp, 8
    mov [rbp-224], rax
    push qword [rbp-224]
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
    push qword [rbp+16]
    call f_jm_createSpecialAnimationTouchImageResources_0__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationBuilder ; jsig I&gt;I
    add rsp, 8
    mov [rbp-232], rax
    push qword [rbp-232]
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
    call f_jm_createGlobalsSpecialAnimationGDResources_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-240], rax
    push qword [rbp-240]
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
    call f_jm_createSpecialAnimationGDResources_0__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationBuilder ; jsig I&gt;I
    add rsp, 8
    mov [rbp-248], rax
    push qword [rbp-248]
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
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    call f_GD0SpecialAnimationExternalEventGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_lset ; jsig III&gt;I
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
    push qword [rbp-64]
    lea rax, [rbp-56]
    push rax
    call f_GD0SpecialAnimationExternalLayoutGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-80]
    lea rax, [rbp-72]
    push rax
    call f_GD0SpecialAnimationExternalActionGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-96]
    lea rax, [rbp-88]
    push rax
    call f_GD0SpecialAnimationExternalConditionGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-112]
    lea rax, [rbp-104]
    push rax
    call f_GD0SpecialAnimationExternalOtherEventGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_lset ; jsig III&gt;I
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
    push qword [rbp-128]
    lea rax, [rbp-120]
    push rax
    call f_GD0SpecialAnimationExternalObjectEventGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_lset ; jsig III&gt;I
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
    push qword [rbp-144]
    lea rax, [rbp-136]
    push rax
    call f_GD0SpecialAnimationActionGDNodes__s_getInstance_0 ; jsig &gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    push rax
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
    push qword [rbp-160]
    lea rax, [rbp-152]
    push rax
    call f_GD0SpecialAnimationConditionGDNodes__s_getInstance_0 ; jsig &gt;I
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
    push qword [rbp-176]
    lea rax, [rbp-168]
    push rax
    call f_GD0SpecialAnimationOtherEventGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_lset ; jsig III&gt;I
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
    push qword [rbp-192]
    lea rax, [rbp-184]
    push rax
    call f_GD0SpecialAnimationObjectEventGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_lset ; jsig III&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-256], rax
.L25:
    call f_GD0Game0CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp-224]
    push qword [rbp-248]
    call f_jm_init_2__hOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L27
    jmp .L26
.L27:
    call f_GD0Game1CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp-224]
    push qword [rbp-248]
    call f_jm_init_2__hOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L28
    jmp .L26
.L28:
    call f_GD0Game2CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp-224]
    push qword [rbp-248]
    call f_jm_init_2__hOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L29
    jmp .L26
.L29:
    call f_GD0Game3CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp-224]
    push qword [rbp-248]
    call f_jm_init_2__hOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L30
    jmp .L26
.L30:
    call f_GD0Game4CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp-224]
    push qword [rbp-248]
    call f_jm_init_2__hOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L31
    jmp .L26
.L31:
    call f_GD0Game5CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp-224]
    push qword [rbp-248]
    call f_jm_init_2__hOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L32
    jmp .L26
.L32:
    call f_GD0Game6CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp-224]
    push qword [rbp-248]
    call f_jm_init_2__hOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L33
    jmp .L26
.L33:
    call f_GD0Game7CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp-224]
    push qword [rbp-248]
    call f_jm_init_2__hOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L34
    jmp .L26
.L34:
    call f_GD0Game8CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp-224]
    push qword [rbp-248]
    call f_jm_init_2__hOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L35
    jmp .L26
.L35:
    jmp .L26
    jmp .L25
.L26:
    push qword [rbp-256]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L36
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L36
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-264], rax
    push qword [rbp-264]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-264]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    push qword [rbp-256]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L36:
    cmp qword [g_jexc], 0
    je .L38
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L38:
    push qword [rbp+16]
    call f_jm_build_0 ; jsig I&gt;I
    add rsp, 8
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
    call f_GD0SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOS ; jsig IIII&gt;I
    add rsp, 32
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
f_GD0SpecialAnimationBuilder__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0SpecialAnimationBuilder__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0SpecialAnimationBuilder
    push jsize_GD0SpecialAnimationBuilder
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0SpecialAnimationBuilder__init_0 ; jsig I&gt;I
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
; jstr 125d6d5aa07ae58925d0 46 68 101 112 97 114 116 83 99 101 110 101 32 45 32 99 111 109 112 108 101 116 101 100 32 110 101 119 67 97 110 118 97 115 32 105 115 32 110 111 119 32 102 97 108 115 101
f_GD0SpecialAnimationBuilder__m_build_0: ; jsig I&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-16], rax
.L1:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PROCESS ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOS ; jsig IIII&gt;I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    call f_GD0LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD0LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    mov rax, 1
    mov [rbp-40], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-48], rax
    call f_TempGameLayerUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_gameGlobals ; jsig I&gt;I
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L2
.L7:
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    jmp .L2
.L9:
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    jmp .L2
.L10:
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-96], rax
    push qword [rbp-96]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L2
.L11:
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L2
.L12:
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19911__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L13
    jmp .L2
.L13:
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19973__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L14
    jmp .L2
.L14:
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20035__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L15
    jmp .L2
.L15:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_anyKeyProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L16
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_anyKeyProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_GameInputProcessor__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    jmp .L18
.L16:
    cmp qword [g_jexc], 0
    je .L19
    jmp .L2
.L19:
.L18:
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_inputProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GameInputProcessorUtil__s_init_1__hA ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L2
.L20:
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_unmappedInputProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GameInputProcessorUtil__s_init_1__hA ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L2
.L21:
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_125d6d5aa07ae58925d0]
    shr rax, 3
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PROCESS ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOS ; jsig IIII&gt;I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    jmp .L2
.L22:
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_gameGlobalsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jsetf_newCanvas ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    jmp .L2
.L23:
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_eventListenerInterfaceLastPoint__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jsetf_initialized__of_org_dallbinary_dinput_dmotion_dgesture_dobserver_dGDMotionGestureEventListener ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L24
    jmp .L2
.L24:
    push qword [rbp-24]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L25
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L25
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PROCESS ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L25:
    cmp qword [g_jexc], 0
    je .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L27:
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PROCESS ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOS ; jsig IIII&gt;I
    add rsp, 32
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

; jclass GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener extends GDMotionGestureEventListener
; jfield GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener jouter gameGlobalsFactory globals
; jreflect GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener gameGlobalsFactory:18:GameGlobalsFactory globals:18:GD0SpecialAnimationGlobals
; jfref GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener jouter:GD0SpecialAnimationBuilder gameGlobalsFactory:GameGlobalsFactory globals:GD0SpecialAnimationGlobals
; jouter GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener GD0SpecialAnimationBuilder
section .data
g_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__sinit: dq 0
section .text
f_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_GDMotionGestureEventListener__clinit ; jsig &gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    push qword [rbp-8]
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
f_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__initFields: ; jsig I&gt;I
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
    call f_GameGlobalsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__uset_gameGlobalsFactory ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__uset_globals ; jsig II&gt;I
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
f_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__init_1: ; jsig II&gt;I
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
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__uset_jouter ; jsig II&gt;I
    add rsp, 16
    push qword [rbp+24]
    call f_GDMotionGestureEventListener__init_0 ; jsig I&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__initFields ; jsig I&gt;I
    add rsp, 8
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
f_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__new_1: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener
    push jsize_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__init_1 ; jsig II&gt;I
    add rsp, 16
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
f_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__m_onMotionGestureEvent_1__pO__xMotionGestureEvent: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 56
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-24], rax
.L1:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__uget_initialized ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L4
.L3:
    cmp qword [g_jexc], 0
    je .L5
    jmp .L2
.L5:
.L4:
    push qword [rbp+24]
    call f_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__uget_gameGlobalsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getCurrentPoint_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_point ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    push qword [rbp+24]
    call f_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_motionEventListOfList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_inUseMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hO__xMotionGestureEvent ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L2
.L7:
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-24]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L8
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-40], rax
    call f_LogUtil__s_getInstance_0 ; jsig &gt;I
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
    call f_CommonStrings__s_getInstance_0 ; jsig &gt;I
    mov [rbp-56], rax
    push qword [rbp-56]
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
    push qword [rbp-48]
    push qword [rbp-56]
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-56]
    call f_jgetf_PROCESS ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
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
    push qword [rbp-40]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-24]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L8:
    cmp qword [g_jexc], 0
    je .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L12:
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
f_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__m_onScrolledMotionGestureEvent_1__pO__xMotionGestureEvent: ; jsig II&gt;I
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
    call f_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_scrollingMotionEventListOfList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD0SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_inUseScrollingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hO__xMotionGestureEvent ; jsig II&gt;I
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

; jclass GD0SpecialAnimationBuilder_1 extends GDNode
; jfield GD0SpecialAnimationBuilder_1 jouter touchMotionGestureFactory gdUtil gameGlobals
; jreflect GD0SpecialAnimationBuilder_1 touchMotionGestureFactory:18:TouchMotionGestureFactory gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals
; jfref GD0SpecialAnimationBuilder_1 jouter:GD0SpecialAnimationBuilder touchMotionGestureFactory:TouchMotionGestureFactory gdUtil:GDUtil gameGlobals:GDGameGlobals
; jouter GD0SpecialAnimationBuilder_1 GD0SpecialAnimationBuilder
f_GD0SpecialAnimationBuilder_1__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    xor eax, eax
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationBuilder_1__initFields: ; jsig I&gt;I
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
    call f_TouchMotionGestureFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder_1__uset_touchMotionGestureFactory ; jsig II&gt;I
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    push qword [rbp+16]
    call f_GDUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder_1__uset_gdUtil ; jsig II&gt;I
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
    call f_GDGameGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder_1__uset_gameGlobals ; jsig II&gt;I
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
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationBuilder_1__new_2: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDNode__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0SpecialAnimationBuilder_1
    push jsize_GD0SpecialAnimationBuilder_1
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GD0SpecialAnimationBuilder_1__uset_jouter ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GDNode__init_1 ; jsig II&gt;I
    add rsp, 16
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-16]
    call f_GD0SpecialAnimationBuilder_1__initFields ; jsig I&gt;I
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
f_GD0SpecialAnimationBuilder_1__m_processMotion_2__pOO__xMotionGestureEvent_MotionGestureInput: ; jsig III&gt;I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

; jclass GD0SpecialAnimationBuilder_2 extends GDNode
; jfield GD0SpecialAnimationBuilder_2 jouter gdUtil gameGlobals
; jreflect GD0SpecialAnimationBuilder_2 gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals
; jfref GD0SpecialAnimationBuilder_2 jouter:GD0SpecialAnimationBuilder gdUtil:GDUtil gameGlobals:GDGameGlobals
; jouter GD0SpecialAnimationBuilder_2 GD0SpecialAnimationBuilder
f_GD0SpecialAnimationBuilder_2__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    xor eax, eax
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationBuilder_2__initFields: ; jsig I&gt;I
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
    call f_GDUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder_2__uset_gdUtil ; jsig II&gt;I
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
    call f_GDGameGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationBuilder_2__uset_gameGlobals ; jsig II&gt;I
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
f_GD0SpecialAnimationBuilder_2__new_2: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDNode__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0SpecialAnimationBuilder_2
    push jsize_GD0SpecialAnimationBuilder_2
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GD0SpecialAnimationBuilder_2__uset_jouter ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GDNode__init_1 ; jsig II&gt;I
    add rsp, 16
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-16]
    call f_GD0SpecialAnimationBuilder_2__initFields ; jsig I&gt;I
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
f_GD0SpecialAnimationBuilder_2__m_processMotion_2__pOO__xMotionGestureEvent_MotionGestureInput: ; jsig III&gt;I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GD0SpecialAnimationBuilder_2__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0SpecialAnimationBuilder_2__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19564__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_processMotion_2__hOO__xMotionGestureEvent_MotionGestureInput ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationBuilder_2__m_processReleased_0: ; jsig I&gt;I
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
    call f_GD0SpecialAnimationBuilder_2__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationBuilder_2__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19564__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_processReleased_0 ; jsig I&gt;I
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

</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>;objectsGroupsAsString=,
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD1SpecialAnimationBuilder extends SpecialAnimation
; jfield GD1SpecialAnimationBuilder nullUtil arrayUtil pointFactory basicColorUtil smallBasicColorCacheFactory gameTickDisplayInfoSingleton smallIntegerSingletonFactory gameGlobalsFactory objectStrings gdNodeStatsFactory gdUtil gameGlobals gdExtensionGDNodes globals gdGlobalsObjectsFactory gdObjectsFactory
; jreflect GD1SpecialAnimationBuilder nullUtil:18:NullUtil arrayUtil:18:ArrayUtil pointFactory:18:PointFactory basicColorUtil:18:BasicColorUtil smallBasicColorCacheFactory:18:SmallBasicColorCacheFactory gameTickDisplayInfoSingleton:18:GameTickDisplayInfoSingleton smallIntegerSingletonFactory:18:SmallIntegerSingletonFactory gameGlobalsFactory:18:GameGlobalsFactory objectStrings:18:GDObjectStrings gdNodeStatsFactory:18:BaseGDNodeStats gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals gdExtensionGDNodes:18:GDExtensionGDNodes globals:18:GD1SpecialAnimationGlobals gdGlobalsObjectsFactory:18:GDGlobalsGDObjectsFactory gdObjectsFactory:18:GD1GDObjectsFactory
; jfref GD1SpecialAnimationBuilder nullUtil:NullUtil arrayUtil:ArrayUtil pointFactory:PointFactory basicColorUtil:BasicColorUtil smallBasicColorCacheFactory:SmallBasicColorCacheFactory gameTickDisplayInfoSingleton:GameTickDisplayInfoSingleton smallIntegerSingletonFactory:SmallIntegerSingletonFactory gameGlobalsFactory:GameGlobalsFactory objectStrings:GDObjectStrings gdNodeStatsFactory:BaseGDNodeStats gdUtil:GDUtil gameGlobals:GDGameGlobals gdExtensionGDNodes:GDExtensionGDNodes globals:GD1SpecialAnimationGlobals gdGlobalsObjectsFactory:GDGlobalsGDObjectsFactory gdObjectsFactory:GD1GDObjectsFactory
section .data
g_GD1SpecialAnimationBuilder__sinit: dq 0
section .text
f_GD1SpecialAnimationBuilder__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD1SpecialAnimationBuilder__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD1SpecialAnimationBuilder__sinit], 1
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
f_GD1SpecialAnimationBuilder__initFields: ; jsig I&gt;I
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
    call f_GD1SpecialAnimationBuilder__uset_nullUtil ; jsig II&gt;I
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
    call f_GD1SpecialAnimationBuilder__uset_arrayUtil ; jsig II&gt;I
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
    call f_GD1SpecialAnimationBuilder__uset_pointFactory ; jsig II&gt;I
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
    call f_BasicColorUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder__uset_basicColorUtil ; jsig II&gt;I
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
    call f_SmallBasicColorCacheFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder__uset_smallBasicColorCacheFactory ; jsig II&gt;I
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
    call f_GameTickDisplayInfoSingleton__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder__uset_gameTickDisplayInfoSingleton ; jsig II&gt;I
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
    call f_SmallIntegerSingletonFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder__uset_smallIntegerSingletonFactory ; jsig II&gt;I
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
    call f_GameGlobalsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder__uset_gameGlobalsFactory ; jsig II&gt;I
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
    call f_GDObjectStrings__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder__uset_objectStrings ; jsig II&gt;I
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
    call f_GDNodeStatsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder__uset_gdNodeStatsFactory ; jsig II&gt;I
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
    call f_GDUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder__uset_gdUtil ; jsig II&gt;I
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
    call f_GDGameGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder__uset_gameGlobals ; jsig II&gt;I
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
    call f_GDExtensionGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder__uset_gdExtensionGDNodes ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder__uset_globals ; jsig II&gt;I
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
    call f_GDGlobalsGDObjectsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder__uset_gdGlobalsObjectsFactory ; jsig II&gt;I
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
    call f_GD1GDObjectsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder__uset_gdObjectsFactory ; jsig II&gt;I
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
; jstr d41121811bccfc319138 33 71 68 49 83 112 101 99 105 97 108 65 110 105 109 97 116 105 111 110 73 109 97 103 101 82 101 115 111 117 114 99 101 115
f_GD1SpecialAnimationBuilder__m_createSpecialAnimationImageResources_0: ; jsig I&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-16], rax
.L1:
    call f_GD1SpecialAnimationImageResources__s_getInstanceOrCreate_0 ; jsig &gt;I
    mov [rbp-24], rax
    cmp qword [g_jexc], 0
    je .L3
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    jmp .L2
.L3:
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L4
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION_LABEL ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_d41121811bccfc319138]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L4:
    cmp qword [g_jexc], 0
    je .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-8]
    push 0
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr d3e272c5c3697ea87c6d 38 71 68 49 83 112 101 99 105 97 108 65 110 105 109 97 116 105 111 110 84 111 117 99 104 73 109 97 103 101 82 101 115 111 117 114 99 101 115
f_GD1SpecialAnimationBuilder__m_createSpecialAnimationTouchImageResources_0: ; jsig I&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-16], rax
.L1:
    call f_GD1SpecialAnimationTouchImageResources__s_getInstanceOrCreate_0 ; jsig &gt;I
    mov [rbp-24], rax
    cmp qword [g_jexc], 0
    je .L3
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    jmp .L2
.L3:
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L4
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION_LABEL ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_d3e272c5c3697ea87c6d]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L4:
    cmp qword [g_jexc], 0
    je .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-8]
    push 0
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationBuilder__m_createSpecialAnimationGDResources_0: ; jsig I&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-16], rax
.L1:
    call f_GD1SpecialAnimationGDResources__s_getInstanceOrCreate_0 ; jsig &gt;I
    mov [rbp-24], rax
    cmp qword [g_jexc], 0
    je .L3
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    jmp .L2
.L3:
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L4
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L4:
    cmp qword [g_jexc], 0
    je .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-8]
    push 0
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr ddd06f5765103e9e2f94 38 71 68 71 108 111 98 97 108 83 112 101 99 105 97 108 65 110 105 109 97 116 105 111 110 73 109 97 103 101 82 101 115 111 117 114 99 101 115
f_GD1SpecialAnimationBuilder__m_createGlobalSpecialAnimationImageResources_0: ; jsig I&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-16], rax
.L1:
    call f_GDGlobalSpecialAnimationImageResources__s_getInstanceOrCreate_0 ; jsig &gt;I
    mov [rbp-24], rax
    cmp qword [g_jexc], 0
    je .L3
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    jmp .L2
.L3:
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L4
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION_LABEL ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_ddd06f5765103e9e2f94]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L4:
    cmp qword [g_jexc], 0
    je .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-8]
    push 0
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationBuilder__m_createGlobalsSpecialAnimationGDResources_0: ; jsig I&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-16], rax
.L1:
    call f_GDGlobalsGDResources__s_getInstanceOrCreate_0 ; jsig &gt;I
    mov [rbp-24], rax
    cmp qword [g_jexc], 0
    je .L3
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    jmp .L2
.L3:
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L4
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L4:
    cmp qword [g_jexc], 0
    je .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L6:
    push qword [rbp-8]
    push 0
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr ae58143e7272b6e12f66 35 58 71 68 49 83 112 101 99 105 97 108 65 110 105 109 97 116 105 111 110 66 117 105 108 100 101 114 32 115 99 97 108 101 58 32
f_GD1SpecialAnimationBuilder__init_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 264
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>    add rsp, 16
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
    call f_GD1SpecialAnimationBuilder__initFields ; jsig I&gt;I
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
    call f_GD1LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD1LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-16], rax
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
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_StringMaker__new_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    lea rax, [jlso_ae58143e7272b6e12f66]
    shr rax, 3
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jm_appendfloat_1__hD ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOS ; jsig IIII&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_eventListenerInterfaceLastPoint__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig II&gt;I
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
    call f_GD1SpecialAnimationBuilder__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push -21310
    call f_GD1SpecialAnimationBuilder_1__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jsetf_lastPointGDNode__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig II&gt;I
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
    call f_GD1SpecialAnimationBuilder__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push -22392
    call f_GD1SpecialAnimationBuilder_2__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jsetf_mouseButtonGDNode_22392__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig II&gt;I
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
    xor eax, eax
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    xor eax, eax
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-64], rax
    xor eax, eax
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-80], rax
    xor eax, eax
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-96], rax
    xor eax, eax
    mov [rbp-104], rax
    push qword [rbp-104]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-112], rax
    xor eax, eax
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-128], rax
    xor eax, eax
    mov [rbp-136], rax
    push qword [rbp-136]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    xor eax, eax
    mov [rbp-152], rax
    push qword [rbp-152]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-160], rax
    xor eax, eax
    mov [rbp-168], rax
    push qword [rbp-168]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-176], rax
    xor eax, eax
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-192], rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    mov [rbp-200], rax
    push qword [rbp-200]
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
    push qword [rbp-200]
    call f_jr_alen ; jsig I&gt;I
    add rsp, 8
    mov [rbp-208], rax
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
    call f_jm_createGlobalSpecialAnimationImageResources_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-216], rax
    push qword [rbp-216]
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
    push qword [rbp+16]
    call f_jm_createSpecialAnimationImageResources_0__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationBuilder ; jsig I&gt;I
    add rsp, 8
    mov [rbp-224], rax
    push qword [rbp-224]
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
    call f_jm_createSpecialAnimationTouchImageResources_0__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationBuilder ; jsig I&gt;I
    add rsp, 8
    mov [rbp-232], rax
    push qword [rbp-232]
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
    call f_jm_createGlobalsSpecialAnimationGDResources_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-240], rax
    push qword [rbp-240]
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
    call f_jm_createSpecialAnimationGDResources_0__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationBuilder ; jsig I&gt;I
    add rsp, 8
    mov [rbp-248], rax
    push qword [rbp-248]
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
    push qword [rbp-48]
    lea rax, [rbp-40]
    push rax
    call f_GD1SpecialAnimationExternalEventGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-64]
    lea rax, [rbp-56]
    push rax
    call f_GD1SpecialAnimationExternalLayoutGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-80]
    lea rax, [rbp-72]
    push rax
    call f_GD1SpecialAnimationExternalActionGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_lset ; jsig III&gt;I
    add rsp, 24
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
    push qword [rbp-96]
    lea rax, [rbp-88]
    push rax
    call f_GD1SpecialAnimationExternalConditionGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_lset ; jsig III&gt;I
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
    push qword [rbp-112]
    lea rax, [rbp-104]
    push rax
    call f_GD1SpecialAnimationExternalOtherEventGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_lset ; jsig III&gt;I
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
    push qword [rbp-128]
    lea rax, [rbp-120]
    push rax
    call f_GD1SpecialAnimationExternalObjectEventGDNodes__s_getInstance_0 ; jsig &gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    push rax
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
    push qword [rbp-144]
    lea rax, [rbp-136]
    push rax
    call f_GD1SpecialAnimationActionGDNodes__s_getInstance_0 ; jsig &gt;I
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
    push qword [rbp-160]
    lea rax, [rbp-152]
    push rax
    call f_GD1SpecialAnimationConditionGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_lset ; jsig III&gt;I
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
    push qword [rbp-176]
    lea rax, [rbp-168]
    push rax
    call f_GD1SpecialAnimationOtherEventGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_lset ; jsig III&gt;I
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
    push qword [rbp-192]
    lea rax, [rbp-184]
    push rax
    call f_GD1SpecialAnimationObjectEventGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_lset ; jsig III&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-256], rax
.L26:
    call f_GD1Game0CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp-224]
    push qword [rbp-248]
    call f_jm_init_2__hOO__xGD1SpecialAnimationImageResources_GD1SpecialAnimationGDResources ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L28
    jmp .L27
.L28:
    call f_GD1Game1CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp-224]
    push qword [rbp-248]
    call f_jm_init_2__hOO__xGD1SpecialAnimationImageResources_GD1SpecialAnimationGDResources ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L29
    jmp .L27
.L29:
    call f_GD1Game2CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp-224]
    push qword [rbp-248]
    call f_jm_init_2__hOO__xGD1SpecialAnimationImageResources_GD1SpecialAnimationGDResources ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L30
    jmp .L27
.L30:
    call f_GD1Game3CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp-224]
    push qword [rbp-248]
    call f_jm_init_2__hOO__xGD1SpecialAnimationImageResources_GD1SpecialAnimationGDResources ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L31
    jmp .L27
.L31:
    call f_GD1Game4CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp-224]
    push qword [rbp-248]
    call f_jm_init_2__hOO__xGD1SpecialAnimationImageResources_GD1SpecialAnimationGDResources ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L32
    jmp .L27
.L32:
    jmp .L27
    jmp .L26
.L27:
    push qword [rbp-256]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L33
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L33
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-264], rax
    push qword [rbp-264]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-264]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    push qword [rbp-256]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L33:
    cmp qword [g_jexc], 0
    je .L35
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L35:
    push qword [rbp+16]
    call f_jm_build_0 ; jsig I&gt;I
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
    call f_GD1SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOS ; jsig IIII&gt;I
    add rsp, 32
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
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationBuilder__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD1SpecialAnimationBuilder__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1SpecialAnimationBuilder
    push jsize_GD1SpecialAnimationBuilder
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD1SpecialAnimationBuilder__init_0 ; jsig I&gt;I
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
; jstr 125d6d5aa07ae58925d0 46 68 101 112 97 114 116 83 99 101 110 101 32 45 32 99 111 109 112 108 101 116 101 100 32 110 101 119 67 97 110 118 97 115 32 105 115 32 110 111 119 32 102 97 108 115 101
f_GD1SpecialAnimationBuilder__m_build_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 56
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PROCESS ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOS ; jsig IIII&gt;I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    call f_GD1LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD1LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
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
    jz .L5
    jmp .L2
.L5:
    call f_TempGameLayerUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_gameGlobals ; jsig I&gt;I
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
    jz .L7
    jmp .L2
.L7:
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22429__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>    test rax, rax
    jz .L8
    jmp .L2
.L8:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_anyKeyProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L9
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_anyKeyProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_GameInputProcessor__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    jmp .L2
.L10:
    jmp .L11
.L9:
    cmp qword [g_jexc], 0
    je .L12
    jmp .L2
.L12:
.L11:
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_inputProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GameInputProcessorUtil__s_init_1__hA ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L2
.L13:
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_unmappedInputProcessorArray__of_org_dallbinary_dgame_dcanvas_dGDSceneGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GameInputProcessorUtil__s_init_1__hA ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_125d6d5aa07ae58925d0]
    shr rax, 3
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PROCESS ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOS ; jsig IIII&gt;I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_gameGlobalsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jsetf_newCanvas ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L2
.L16:
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_eventListenerInterfaceLastPoint__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jsetf_initialized__of_org_dallbinary_dinput_dmotion_dgesture_dobserver_dGDMotionGestureEventListener ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    push qword [rbp-24]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L18
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PROCESS ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L18:
    cmp qword [g_jexc], 0
    je .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L20:
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PROCESS ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOS ; jsig IIII&gt;I
    add rsp, 32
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

; jclass GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener extends GDMotionGestureEventListener
; jfield GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener jouter gameGlobalsFactory globals
; jreflect GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener gameGlobalsFactory:18:GameGlobalsFactory globals:18:GD1SpecialAnimationGlobals
; jfref GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener jouter:GD1SpecialAnimationBuilder gameGlobalsFactory:GameGlobalsFactory globals:GD1SpecialAnimationGlobals
; jouter GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener GD1SpecialAnimationBuilder
section .data
g_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__sinit: dq 0
section .text
f_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_GDMotionGestureEventListener__clinit ; jsig &gt;I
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
f_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__initFields: ; jsig I&gt;I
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
    call f_GameGlobalsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__uset_gameGlobalsFactory ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__uset_globals ; jsig II&gt;I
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
f_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__init_1: ; jsig II&gt;I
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
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__uset_jouter ; jsig II&gt;I
    add rsp, 16
    push qword [rbp+24]
    call f_GDMotionGestureEventListener__init_0 ; jsig I&gt;I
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
    push qword [rbp+24]
    call f_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__initFields ; jsig I&gt;I
    add rsp, 8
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
f_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__new_1: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener
    push jsize_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__init_1 ; jsig II&gt;I
    add rsp, 16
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__m_onMotionGestureEvent_1__pO__xMotionGestureEvent: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 56
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    mov rax, [rbp+16]
    mov [rbp-16], rax
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-24], rax
.L1:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__uget_initialized ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L4
.L3:
    cmp qword [g_jexc], 0
    je .L5
    jmp .L2
.L5:
.L4:
    push qword [rbp+24]
    call f_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__uget_gameGlobalsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getCurrentPoint_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_point ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    push qword [rbp+24]
    call f_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_motionEventListOfList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_inUseMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hO__xMotionGestureEvent ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L2
.L7:
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-24]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L8
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-40], rax
    call f_LogUtil__s_getInstance_0 ; jsig &gt;I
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
    call f_CommonStrings__s_getInstance_0 ; jsig &gt;I
    mov [rbp-56], rax
    push qword [rbp-56]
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
    push qword [rbp-48]
    push qword [rbp-56]
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-56]
    call f_jgetf_PROCESS ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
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
    push qword [rbp-40]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-24]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L8:
    cmp qword [g_jexc], 0
    je .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L12:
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
f_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__m_onScrolledMotionGestureEvent_1__pO__xMotionGestureEvent: ; jsig II&gt;I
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
    call f_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_scrollingMotionEventListOfList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GD1SpecialAnimationBuilder_local0_MouseBaseMotionGestureEventListener__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_inUseScrollingMotionEventListIndex__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hO__xMotionGestureEvent ; jsig II&gt;I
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

; jclass GD1SpecialAnimationBuilder_1 extends GDNode
; jfield GD1SpecialAnimationBuilder_1 jouter touchMotionGestureFactory gdUtil gameGlobals
; jreflect GD1SpecialAnimationBuilder_1 touchMotionGestureFactory:18:TouchMotionGestureFactory gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals
; jfref GD1SpecialAnimationBuilder_1 jouter:GD1SpecialAnimationBuilder touchMotionGestureFactory:TouchMotionGestureFactory gdUtil:GDUtil gameGlobals:GDGameGlobals
; jouter GD1SpecialAnimationBuilder_1 GD1SpecialAnimationBuilder
f_GD1SpecialAnimationBuilder_1__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    xor eax, eax
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationBuilder_1__initFields: ; jsig I&gt;I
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
    call f_TouchMotionGestureFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder_1__uset_touchMotionGestureFactory ; jsig II&gt;I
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
    call f_GDUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder_1__uset_gdUtil ; jsig II&gt;I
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
    call f_GDGameGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder_1__uset_gameGlobals ; jsig II&gt;I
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
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationBuilder_1__new_2: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDNode__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1SpecialAnimationBuilder_1
    push jsize_GD1SpecialAnimationBuilder_1
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GD1SpecialAnimationBuilder_1__uset_jouter ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GDNode__init_1 ; jsig II&gt;I
    add rsp, 16
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-16]
    call f_GD1SpecialAnimationBuilder_1__initFields ; jsig I&gt;I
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
f_GD1SpecialAnimationBuilder_1__m_processMotion_2__pOO__xMotionGestureEvent_MotionGestureInput: ; jsig III&gt;I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-8]
    push 1
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret

; jclass GD1SpecialAnimationBuilder_2 extends GDNode
; jfield GD1SpecialAnimationBuilder_2 jouter gdUtil gameGlobals
; jreflect GD1SpecialAnimationBuilder_2 gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals
; jfref GD1SpecialAnimationBuilder_2 jouter:GD1SpecialAnimationBuilder gdUtil:GDUtil gameGlobals:GDGameGlobals
; jouter GD1SpecialAnimationBuilder_2 GD1SpecialAnimationBuilder
f_GD1SpecialAnimationBuilder_2__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    xor eax, eax
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationBuilder_2__initFields: ; jsig I&gt;I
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
    call f_GDUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder_2__uset_gdUtil ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L1
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    call f_GDGameGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationBuilder_2__uset_gameGlobals ; jsig II&gt;I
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
f_GD1SpecialAnimationBuilder_2__new_2: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDNode__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1SpecialAnimationBuilder_2
    push jsize_GD1SpecialAnimationBuilder_2
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GD1SpecialAnimationBuilder_2__uset_jouter ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GDNode__init_1 ; jsig II&gt;I
    add rsp, 16
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-16]
    call f_GD1SpecialAnimationBuilder_2__initFields ; jsig I&gt;I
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
f_GD1SpecialAnimationBuilder_2__m_processMotion_2__pOO__xMotionGestureEvent_MotionGestureInput: ; jsig III&gt;I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GD1SpecialAnimationBuilder_2__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD1SpecialAnimationBuilder_2__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22392__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    call f_jm_processMotion_2__hOO__xMotionGestureEvent_MotionGestureInput ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationBuilder_2__m_processReleased_0: ; jsig I&gt;I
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
    call f_GD1SpecialAnimationBuilder_2__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationBuilder_2__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22392__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_processReleased_0 ; jsig I&gt;I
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

</xsl:text>
</xsl:template>
</xsl:stylesheet>
