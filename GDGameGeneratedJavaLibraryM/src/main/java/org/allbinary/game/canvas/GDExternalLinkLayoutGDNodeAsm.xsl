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
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/></xsl:when>
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=1"><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalLinkLayoutGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;externalLayouts - externalLayoutsGDNodes
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD0Game0ExternalLinkLayoutGDNode extends Object
; jfield GD0Game0ExternalLinkLayoutGDNode logUtil commonStrings stringUtil nullUtil arrayUtil gdUtil gameGlobals globals gdObjectsFactory
; jreflect GD0Game0ExternalLinkLayoutGDNode logUtil:20:LogUtil commonStrings:18:CommonStrings stringUtil:18:StringUtil nullUtil:18:NullUtil arrayUtil:18:ArrayUtil gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals globals:18:GD0SpecialAnimationGlobals gdObjectsFactory:18:GD0GDObjectsFactory
; jfref GD0Game0ExternalLinkLayoutGDNode logUtil:LogUtil commonStrings:CommonStrings stringUtil:StringUtil nullUtil:NullUtil arrayUtil:ArrayUtil gdUtil:GDUtil gameGlobals:GDGameGlobals globals:GD0SpecialAnimationGlobals gdObjectsFactory:GD0GDObjectsFactory
section .data
g_GD0Game0ExternalLinkLayoutGDNode__sinit: dq 0
g_GD0Game0ExternalLinkLayoutGDNode__sv_instance: dq 0
section .text
f_GD0Game0ExternalLinkLayoutGDNode__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game0ExternalLinkLayoutGDNode__clinit ; jsig &gt;I
    push qword [g_GD0Game0ExternalLinkLayoutGDNode__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0Game0ExternalLinkLayoutGDNode__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game0ExternalLinkLayoutGDNode__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD0Game0ExternalLinkLayoutGDNode__sv_instance]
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
f_GD0Game0ExternalLinkLayoutGDNode__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0Game0ExternalLinkLayoutGDNode__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0Game0ExternalLinkLayoutGDNode__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_Object__clinit ; jsig &gt;I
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
    lea rax, [g_GD0Game0ExternalLinkLayoutGDNode__sv_instance]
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
f_GD0Game0ExternalLinkLayoutGDNode__initFields: ; jsig I&gt;I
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
    call f_LogUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game0ExternalLinkLayoutGDNode__uset_logUtil ; jsig II&gt;I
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
    call f_CommonStrings__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game0ExternalLinkLayoutGDNode__uset_commonStrings ; jsig II&gt;I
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
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game0ExternalLinkLayoutGDNode__uset_stringUtil ; jsig II&gt;I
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
    call f_NullUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game0ExternalLinkLayoutGDNode__uset_nullUtil ; jsig II&gt;I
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
    call f_ArrayUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game0ExternalLinkLayoutGDNode__uset_arrayUtil ; jsig II&gt;I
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
    call f_GDUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game0ExternalLinkLayoutGDNode__uset_gdUtil ; jsig II&gt;I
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
    call f_GDGameGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game0ExternalLinkLayoutGDNode__uset_gameGlobals ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game0ExternalLinkLayoutGDNode__uset_globals ; jsig II&gt;I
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
    call f_GD0GDObjectsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game0ExternalLinkLayoutGDNode__uset_gdObjectsFactory ; jsig II&gt;I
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
f_GD0Game0ExternalLinkLayoutGDNode__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0Game0ExternalLinkLayoutGDNode__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0Game0ExternalLinkLayoutGDNode__sget_instance ; jsig &gt;I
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
    call f_GD0Game0ExternalLinkLayoutGDNode__new_0 ; jsig &gt;I
    push rax
    call f_GD0Game0ExternalLinkLayoutGDNode__sset_instance ; jsig I&gt;I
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
    call f_GD0Game0ExternalLinkLayoutGDNode__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0Game0ExternalLinkLayoutGDNode ; jsig I&gt;I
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
f_GD0Game0ExternalLinkLayoutGDNode__init_0: ; jsig I&gt;I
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
    call f_Object__init_0 ; jsig I&gt;I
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
    call f_GD0Game0ExternalLinkLayoutGDNode__initFields ; jsig I&gt;I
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
f_GD0Game0ExternalLinkLayoutGDNode__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0Game0ExternalLinkLayoutGDNode__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0Game0ExternalLinkLayoutGDNode
    push jsize_GD0Game0ExternalLinkLayoutGDNode
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0Game0ExternalLinkLayoutGDNode__init_0 ; jsig I&gt;I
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
; jstr 88e2dc1848b72dd536ef 3 49 48 54
f_GD0Game0ExternalLinkLayoutGDNode__m_init_2__pOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources: ; jsig III&gt;I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
.L1:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp+32]
    call f_GD0Game0ExternalLinkLayoutGDNode__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    call f_GD0Game0ExternalLinkLayoutGDNode__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD0Game0ExternalLinkLayoutGDNode__uget_commonStrings ; jsig I&gt;I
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
    jz .L3
    jmp .L2
.L3:
    call f_GD0LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD0LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    mov rax, 1
    mov [rbp-56], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-64], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GD0Game0ExternalLinkLayoutGDNode__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game0ExternalLinkLayoutGDNode__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_106__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L5
    lea rax, [jlso_88e2dc1848b72dd536ef]
    shr rax, 3
    push rax
    call f_RuntimeException__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    jmp .L7
.L5:
    cmp qword [g_jexc], 0
    je .L8
    jmp .L2
.L8:
.L7:
    push qword [rbp+32]
    push 106
    call f_GD0Game0ExternalLinkLayoutGDNode_1__new_2 ; jsig II&gt;I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    jmp .L2
.L9:
    push qword [rbp+32]
    call f_GD0Game0ExternalLinkLayoutGDNode__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game0ExternalLinkLayoutGDNode__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_106__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    jmp .L2
.L10:
    push qword [rbp+32]
    call f_GD0Game0ExternalLinkLayoutGDNode__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jsetf_LandscapeBasesGDNode__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L2
.L11:
    push qword [rbp+32]
    call f_GD0Game0ExternalLinkLayoutGDNode__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game0ExternalLinkLayoutGDNode__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD0Game0ExternalLinkLayoutGDNode__uget_commonStrings ; jsig I&gt;I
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
    jz .L12
    jmp .L2
.L12:
    push qword [rbp-40]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L2
    jmp .L1
.L2:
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
    call f_GD0Game0ExternalLinkLayoutGDNode__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game0ExternalLinkLayoutGDNode__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD0Game0ExternalLinkLayoutGDNode__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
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

; jclass GD0Game0ExternalLinkLayoutGDNode_1 extends GDNode
; jfield GD0Game0ExternalLinkLayoutGDNode_1 jouter imageResources resources EVENT_AS_STRING_106
; jreflect GD0Game0ExternalLinkLayoutGDNode_1 imageResources:18:GD0SpecialAnimationImageResources resources:18:GD0SpecialAnimationGDResources EVENT_AS_STRING_106:18:String
; jfref GD0Game0ExternalLinkLayoutGDNode_1 jouter:GD0Game0ExternalLinkLayoutGDNode imageResources:GD0SpecialAnimationImageResources resources:GD0SpecialAnimationGDResources EVENT_AS_STRING_106:String
; jouter GD0Game0ExternalLinkLayoutGDNode_1 GD0Game0ExternalLinkLayoutGDNode
f_GD0Game0ExternalLinkLayoutGDNode_1__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    xor eax, eax
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr e7be5f6a3e44c754dc9a 72 69 118 101 110 116 32 45 32 110 111 100 101 73 100 61 78 54 53 54 52 50 32 45 32 49 48 54 32 112 111 115 105 116 105 111 110 61 49 32 116 111 116 97 108 82 101 99 117 114 115 105 111 110 115 61 45 49 32 116 121 112 101 61 32 100 105 115 97 98 108 101 61
f_GD0Game0ExternalLinkLayoutGDNode_1__initFields: ; jsig I&gt;I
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
    call f_GD0SpecialAnimationImageResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uset_imageResources ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGDResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uset_resources ; jsig II&gt;I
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
    lea rax, [jlso_e7be5f6a3e44c754dc9a]
    shr rax, 3
    push rax
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uset_EVENT_AS_STRING_106 ; jsig II&gt;I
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
f_GD0Game0ExternalLinkLayoutGDNode_1__new_2: ; jsig II&gt;I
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
    push jcid_GD0Game0ExternalLinkLayoutGDNode_1
    push jsize_GD0Game0ExternalLinkLayoutGDNode_1
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uset_jouter ; jsig II&gt;I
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
    call f_GD0Game0ExternalLinkLayoutGDNode_1__initFields ; jsig I&gt;I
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
; jstr 328143d443b22453c080 14 76 97 110 100 115 99 97 112 101 66 97 115 101 115
f_GD0Game0ExternalLinkLayoutGDNode_1__m_process_0: ; jsig I&gt;I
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
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_EVENT_AS_STRING_106 ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_328143d443b22453c080]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_commonStrings ; jsig I&gt;I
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
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    jmp .ret
.L1:
    call f_GD0GameExternal0CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal1CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal2CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal3CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal4CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal5CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal6CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal7CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal8CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal9CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal10CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal11CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal12CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal13CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal14CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal15CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal16CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal17CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal18CreateInstance__s_getInstance_0 ; jsig &gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal19CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal20CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal21CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal22CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal23CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal24CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal25CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal26CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal27CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal28CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal29CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal30CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal31CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal32CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal33CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal34CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal35CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal36CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal37CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal38CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal39CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal40CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal41CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal42CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal43CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal44CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal45CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal46CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal47CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal48CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal49CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal50CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal51CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal52CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal53CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal54CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal55CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal56CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal57CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal58CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal59CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal60CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal61CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal62CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal63CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal64CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal65CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal66CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal67CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal68CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal69CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal70CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal71CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal72CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    add rsp, 24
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
    call f_GD0GameExternal73CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal74CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal75CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal76CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal77CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal78CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal79CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal80CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal81CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal82CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal83CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal84CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal85CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal86CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal87CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal88CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal89CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal90CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    add rsp, 8
    test rax, rax
    jz .L92
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L92:
    call f_GD0GameExternal91CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal92CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal93CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal94CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal95CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal96CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal97CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal98CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal99CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal100CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal101CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal102CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal103CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal104CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal105CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal106CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal107CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal108CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    jz .L110
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L110:
    call f_GD0GameExternal109CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal110CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L112
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L112:
    call f_GD0GameExternal111CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal112CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal113CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal114CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal115CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal116CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal117CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal118CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal119CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal120CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal121CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal122CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal123CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal124CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal125CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal126CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L128
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L128:
    call f_GD0GameExternal127CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal128CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal129CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal130CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal131CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal132CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal133CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal134CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal135CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal136CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal137CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal138CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal139CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal140CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal141CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal142CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal143CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal144CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L146
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L146:
    call f_GD0GameExternal145CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal146CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal147CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal148CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal149CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal150CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal151CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal152CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal153CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal154CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal155CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal156CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal157CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal158CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal159CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal160CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L162
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L162:
    call f_GD0GameExternal161CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L163
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L163:
    call f_GD0GameExternal162CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L164
    push qword [rbp-8]
    push 0
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L164:
    call f_GD0GameExternal163CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L165
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L165:
    call f_GD0GameExternal164CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L166
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L166:
    call f_GD0GameExternal165CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L167
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L167:
    call f_GD0GameExternal166CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L168
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L168:
    call f_GD0GameExternal167CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L169
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L169:
    call f_GD0GameExternal168CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L170
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L170:
    call f_GD0GameExternal169CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L171
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L171:
    call f_GD0GameExternal170CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L172
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L172:
    call f_GD0GameExternal171CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L173
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L173:
    call f_GD0GameExternal172CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L174
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L174:
    call f_GD0GameExternal173CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L175
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L175:
    call f_GD0GameExternal174CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L176
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L176:
    call f_GD0GameExternal175CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L177
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L177:
    call f_GD0GameExternal176CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L178
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L178:
    call f_GD0GameExternal177CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L179
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L179:
    call f_GD0GameExternal178CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L180
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L180:
    call f_GD0GameExternal179CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L181
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L181:
    call f_GD0GameExternal180CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L182
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>    add rsp, 16
    jmp .ret
.L182:
    call f_GD0GameExternal181CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L183
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L183:
    call f_GD0GameExternal182CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L184
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L184:
    call f_GD0GameExternal183CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L185
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L185:
    call f_GD0GameExternal184CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L186
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L186:
    call f_GD0GameExternal185CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L187
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L187:
    call f_GD0GameExternal186CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L188
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L188:
    call f_GD0GameExternal187CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L189
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L189:
    call f_GD0GameExternal188CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L190
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L190:
    call f_GD0GameExternal189CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L191
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L191:
    call f_GD0GameExternal190CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L192
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L192:
    call f_GD0GameExternal191CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L193
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L193:
    call f_GD0GameExternal192CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L194
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L194:
    call f_GD0GameExternal193CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L195
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L195:
    call f_GD0GameExternal194CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L196
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L196:
    call f_GD0GameExternal195CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L197
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L197:
    call f_GD0GameExternal196CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L198
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L198:
    call f_GD0GameExternal197CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L199
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L199:
    call f_GD0GameExternal198CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L200
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>    jmp .ret
.L200:
    call f_GD0GameExternal199CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L201
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L201:
    call f_GD0GameExternal200CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L202
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L202:
    call f_GD0GameExternal201CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L203
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L203:
    call f_GD0GameExternal202CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L204
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L204:
    call f_GD0GameExternal203CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L205
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L205:
    call f_GD0GameExternal204CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L206
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L206:
    call f_GD0GameExternal205CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L207
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L207:
    call f_GD0GameExternal206CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L208
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L208:
    call f_GD0GameExternal207CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L209
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L209:
    call f_GD0GameExternal208CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L210
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L210:
    call f_GD0GameExternal209CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L211
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L211:
    call f_GD0GameExternal210CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L212
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L212:
    call f_GD0GameExternal211CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L213
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L213:
    call f_GD0GameExternal212CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L214
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L214:
    call f_GD0GameExternal213CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L215
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L215:
    call f_GD0GameExternal214CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L216
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L216:
    call f_GD0GameExternal215CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game0ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L217
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L217:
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

</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>;externalLayouts - externalLayoutsGDNodes
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD0Game1ExternalLinkLayoutGDNode extends Object
; jfield GD0Game1ExternalLinkLayoutGDNode logUtil commonStrings stringUtil nullUtil arrayUtil gdUtil gameGlobals globals gdObjectsFactory
; jreflect GD0Game1ExternalLinkLayoutGDNode logUtil:20:LogUtil commonStrings:18:CommonStrings stringUtil:18:StringUtil nullUtil:18:NullUtil arrayUtil:18:ArrayUtil gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals globals:18:GD0SpecialAnimationGlobals gdObjectsFactory:18:GD0GDObjectsFactory
; jfref GD0Game1ExternalLinkLayoutGDNode logUtil:LogUtil commonStrings:CommonStrings stringUtil:StringUtil nullUtil:NullUtil arrayUtil:ArrayUtil gdUtil:GDUtil gameGlobals:GDGameGlobals globals:GD0SpecialAnimationGlobals gdObjectsFactory:GD0GDObjectsFactory
section .data
g_GD0Game1ExternalLinkLayoutGDNode__sinit: dq 0
g_GD0Game1ExternalLinkLayoutGDNode__sv_instance: dq 0
section .text
f_GD0Game1ExternalLinkLayoutGDNode__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game1ExternalLinkLayoutGDNode__clinit ; jsig &gt;I
    push qword [g_GD0Game1ExternalLinkLayoutGDNode__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0Game1ExternalLinkLayoutGDNode__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game1ExternalLinkLayoutGDNode__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD0Game1ExternalLinkLayoutGDNode__sv_instance]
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
f_GD0Game1ExternalLinkLayoutGDNode__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0Game1ExternalLinkLayoutGDNode__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0Game1ExternalLinkLayoutGDNode__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_Object__clinit ; jsig &gt;I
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
    lea rax, [g_GD0Game1ExternalLinkLayoutGDNode__sv_instance]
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
f_GD0Game1ExternalLinkLayoutGDNode__initFields: ; jsig I&gt;I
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
    call f_LogUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game1ExternalLinkLayoutGDNode__uset_logUtil ; jsig II&gt;I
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
    call f_CommonStrings__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game1ExternalLinkLayoutGDNode__uset_commonStrings ; jsig II&gt;I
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
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game1ExternalLinkLayoutGDNode__uset_stringUtil ; jsig II&gt;I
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
    call f_NullUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game1ExternalLinkLayoutGDNode__uset_nullUtil ; jsig II&gt;I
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
    call f_ArrayUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game1ExternalLinkLayoutGDNode__uset_arrayUtil ; jsig II&gt;I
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
    call f_GDUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game1ExternalLinkLayoutGDNode__uset_gdUtil ; jsig II&gt;I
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
    call f_GDGameGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game1ExternalLinkLayoutGDNode__uset_gameGlobals ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game1ExternalLinkLayoutGDNode__uset_globals ; jsig II&gt;I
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
    call f_GD0GDObjectsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game1ExternalLinkLayoutGDNode__uset_gdObjectsFactory ; jsig II&gt;I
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
f_GD0Game1ExternalLinkLayoutGDNode__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0Game1ExternalLinkLayoutGDNode__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0Game1ExternalLinkLayoutGDNode__sget_instance ; jsig &gt;I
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
    call f_GD0Game1ExternalLinkLayoutGDNode__new_0 ; jsig &gt;I
    push rax
    call f_GD0Game1ExternalLinkLayoutGDNode__sset_instance ; jsig I&gt;I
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
    call f_GD0Game1ExternalLinkLayoutGDNode__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0Game1ExternalLinkLayoutGDNode ; jsig I&gt;I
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
f_GD0Game1ExternalLinkLayoutGDNode__init_0: ; jsig I&gt;I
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
    call f_Object__init_0 ; jsig I&gt;I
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
    call f_GD0Game1ExternalLinkLayoutGDNode__initFields ; jsig I&gt;I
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
f_GD0Game1ExternalLinkLayoutGDNode__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0Game1ExternalLinkLayoutGDNode__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0Game1ExternalLinkLayoutGDNode
    push jsize_GD0Game1ExternalLinkLayoutGDNode
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0Game1ExternalLinkLayoutGDNode__init_0 ; jsig I&gt;I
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
; jstr bd4da38058fed90c24ef 4 55 48 55 52
f_GD0Game1ExternalLinkLayoutGDNode__m_init_2__pOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources: ; jsig III&gt;I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
.L1:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp+32]
    call f_GD0Game1ExternalLinkLayoutGDNode__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>    call f_GD0Game1ExternalLinkLayoutGDNode__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD0Game1ExternalLinkLayoutGDNode__uget_commonStrings ; jsig I&gt;I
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
    jz .L3
    jmp .L2
.L3:
    call f_GD0LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD0LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    mov rax, 1
    mov [rbp-56], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-64], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GD0Game1ExternalLinkLayoutGDNode__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game1ExternalLinkLayoutGDNode__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_7074__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L5
    lea rax, [jlso_bd4da38058fed90c24ef]
    shr rax, 3
    push rax
    call f_RuntimeException__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    jmp .L7
.L5:
    cmp qword [g_jexc], 0
    je .L8
    jmp .L2
.L8:
.L7:
    push qword [rbp+32]
    push 7074
    call f_GD0Game1ExternalLinkLayoutGDNode_1__new_2 ; jsig II&gt;I
    add rsp, 16
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    jmp .L2
.L9:
    push qword [rbp+32]
    call f_GD0Game1ExternalLinkLayoutGDNode__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game1ExternalLinkLayoutGDNode__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_7074__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    jmp .L2
.L10:
    push qword [rbp+32]
    call f_GD0Game1ExternalLinkLayoutGDNode__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jsetf_PortraitBasesGDNode__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L2
.L11:
    push qword [rbp+32]
    call f_GD0Game1ExternalLinkLayoutGDNode__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game1ExternalLinkLayoutGDNode__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD0Game1ExternalLinkLayoutGDNode__uget_commonStrings ; jsig I&gt;I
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
    jz .L12
    jmp .L2
.L12:
    push qword [rbp-40]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L2
    jmp .L1
.L2:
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
    call f_GD0Game1ExternalLinkLayoutGDNode__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game1ExternalLinkLayoutGDNode__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD0Game1ExternalLinkLayoutGDNode__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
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

; jclass GD0Game1ExternalLinkLayoutGDNode_1 extends GDNode
; jfield GD0Game1ExternalLinkLayoutGDNode_1 jouter imageResources resources EVENT_AS_STRING_7074
; jreflect GD0Game1ExternalLinkLayoutGDNode_1 imageResources:18:GD0SpecialAnimationImageResources resources:18:GD0SpecialAnimationGDResources EVENT_AS_STRING_7074:18:String
; jfref GD0Game1ExternalLinkLayoutGDNode_1 jouter:GD0Game1ExternalLinkLayoutGDNode imageResources:GD0SpecialAnimationImageResources resources:GD0SpecialAnimationGDResources EVENT_AS_STRING_7074:String
; jouter GD0Game1ExternalLinkLayoutGDNode_1 GD0Game1ExternalLinkLayoutGDNode
f_GD0Game1ExternalLinkLayoutGDNode_1__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    xor eax, eax
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 730ae09a5aef32b73d95 73 69 118 101 110 116 32 45 32 110 111 100 101 73 100 61 78 55 50 54 49 48 32 45 32 55 48 55 52 32 112 111 115 105 116 105 111 110 61 50 32 116 111 116 97 108 82 101 99 117 114 115 105 111 110 115 61 45 49 32 116 121 112 101 61 32 100 105 115 97 98 108 101 61
f_GD0Game1ExternalLinkLayoutGDNode_1__initFields: ; jsig I&gt;I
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
    call f_GD0SpecialAnimationImageResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uset_imageResources ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGDResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uset_resources ; jsig II&gt;I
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
    lea rax, [jlso_730ae09a5aef32b73d95]
    shr rax, 3
    push rax
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uset_EVENT_AS_STRING_7074 ; jsig II&gt;I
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
f_GD0Game1ExternalLinkLayoutGDNode_1__new_2: ; jsig II&gt;I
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
    push jcid_GD0Game1ExternalLinkLayoutGDNode_1
    push jsize_GD0Game1ExternalLinkLayoutGDNode_1
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uset_jouter ; jsig II&gt;I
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
    call f_GD0Game1ExternalLinkLayoutGDNode_1__initFields ; jsig I&gt;I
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
; jstr f76e9c9efc5a6106f712 13 80 111 114 116 114 97 105 116 66 97 115 101 115
f_GD0Game1ExternalLinkLayoutGDNode_1__m_process_0: ; jsig I&gt;I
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
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_EVENT_AS_STRING_7074 ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_f76e9c9efc5a6106f712]
    shr rax, 3
    push rax
    call f_jr_concat ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_commonStrings ; jsig I&gt;I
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
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>    jmp .ret
.L1:
    call f_GD0GameExternal0CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal1CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal2CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal3CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal4CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal5CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal6CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal7CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal8CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal9CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal10CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal11CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal12CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal13CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal14CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal15CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal16CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal17CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal18CreateInstance__s_getInstance_0 ; jsig &gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal19CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal20CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal21CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal22CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal23CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal24CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal25CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal26CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal27CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal28CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal29CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal30CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal31CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal32CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal33CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal34CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal35CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal36CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal37CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal38CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal39CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal40CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal41CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal42CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal43CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal44CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal45CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal46CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal47CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal48CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal49CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal50CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal51CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal52CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal53CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal54CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal55CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal56CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal57CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal58CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal59CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal60CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal61CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal62CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal63CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal64CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal65CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal66CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal67CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal68CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal69CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal70CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal71CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal72CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>    add rsp, 24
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
    call f_GD0GameExternal73CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal74CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal75CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal76CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal77CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal78CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal79CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal80CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal81CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal82CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal83CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal84CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal85CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal86CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal87CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal88CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal89CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal90CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>    add rsp, 8
    test rax, rax
    jz .L92
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L92:
    call f_GD0GameExternal91CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal92CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal93CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal94CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal95CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal96CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal97CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal98CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal99CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal100CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal101CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal102CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal103CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal104CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal105CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal106CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal107CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal108CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>    jz .L110
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L110:
    call f_GD0GameExternal109CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal110CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L112
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L112:
    call f_GD0GameExternal111CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal112CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal113CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal114CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal115CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal116CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal117CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal118CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal119CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal120CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal121CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal122CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal123CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal124CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal125CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal126CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L128
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L128:
    call f_GD0GameExternal127CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal128CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal129CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal130CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal131CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal132CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal133CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal134CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal135CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal136CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal137CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal138CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal139CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal140CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal141CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal142CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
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
    call f_GD0GameExternal143CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal144CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L146
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L146:
    call f_GD0GameExternal145CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal146CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal147CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal148CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal149CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal150CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal151CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal152CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal153CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal154CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal155CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal156CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal157CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal158CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal159CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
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
    call f_GD0GameExternal160CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L162
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L162:
    call f_GD0GameExternal161CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L163
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L163:
    call f_GD0GameExternal162CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L164
    push qword [rbp-8]
    push 0
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L164:
    call f_GD0GameExternal163CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L165
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L165:
    call f_GD0GameExternal164CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L166
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L166:
    call f_GD0GameExternal165CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L167
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L167:
    call f_GD0GameExternal166CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L168
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L168:
    call f_GD0GameExternal167CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L169
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L169:
    call f_GD0GameExternal168CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L170
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L170:
    call f_GD0GameExternal169CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L171
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L171:
    call f_GD0GameExternal170CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L172
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L172:
    call f_GD0GameExternal171CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L173
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L173:
    call f_GD0GameExternal172CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L174
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L174:
    call f_GD0GameExternal173CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L175
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L175:
    call f_GD0GameExternal174CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L176
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L176:
    call f_GD0GameExternal175CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L177
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L177:
    call f_GD0GameExternal176CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L178
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L178:
    call f_GD0GameExternal177CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L179
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L179:
    call f_GD0GameExternal178CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L180
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L180:
    call f_GD0GameExternal179CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L181
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L181:
    call f_GD0GameExternal180CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L182
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>    add rsp, 16
    jmp .ret
.L182:
    call f_GD0GameExternal181CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L183
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L183:
    call f_GD0GameExternal182CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L184
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L184:
    call f_GD0GameExternal183CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L185
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L185:
    call f_GD0GameExternal184CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L186
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L186:
    call f_GD0GameExternal185CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L187
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L187:
    call f_GD0GameExternal186CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L188
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L188:
    call f_GD0GameExternal187CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L189
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L189:
    call f_GD0GameExternal188CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L190
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L190:
    call f_GD0GameExternal189CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L191
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L191:
    call f_GD0GameExternal190CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L192
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L192:
    call f_GD0GameExternal191CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L193
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L193:
    call f_GD0GameExternal192CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L194
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L194:
    call f_GD0GameExternal193CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L195
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L195:
    call f_GD0GameExternal194CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L196
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L196:
    call f_GD0GameExternal195CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L197
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L197:
    call f_GD0GameExternal196CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L198
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L198:
    call f_GD0GameExternal197CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L199
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L199:
    call f_GD0GameExternal198CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L200
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>    jmp .ret
.L200:
    call f_GD0GameExternal199CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L201
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L201:
    call f_GD0GameExternal200CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L202
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L202:
    call f_GD0GameExternal201CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L203
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L203:
    call f_GD0GameExternal202CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L204
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L204:
    call f_GD0GameExternal203CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L205
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L205:
    call f_GD0GameExternal204CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L206
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L206:
    call f_GD0GameExternal205CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L207
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L207:
    call f_GD0GameExternal206CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L208
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L208:
    call f_GD0GameExternal207CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L209
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L209:
    call f_GD0GameExternal208CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L210
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L210:
    call f_GD0GameExternal209CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L211
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L211:
    call f_GD0GameExternal210CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L212
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L212:
    call f_GD0GameExternal211CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L213
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L213:
    call f_GD0GameExternal212CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L214
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L214:
    call f_GD0GameExternal213CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L215
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L215:
    call f_GD0GameExternal214CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L216
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L216:
    call f_GD0GameExternal215CreateInstance__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_imageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0Game1ExternalLinkLayoutGDNode_1__uget_resources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_init_2__hOO ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L217
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L217:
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

</xsl:text>
</xsl:template>
</xsl:stylesheet>
