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
<xsl:variable name="item" select="$scene/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=5"><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=6"><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=7"><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=8"><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment25"/><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment28"/><xsl:call-template name="fragment29"/><xsl:call-template name="fragment30"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;layoutIndex=0
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD0Game0CreateInstance extends Object
; jfield GD0Game0CreateInstance logUtil commonStrings stringUtil nullUtil arrayUtil gdUtil gameGlobals globals gdObjectsFactory
; jreflect GD0Game0CreateInstance logUtil:20:LogUtil commonStrings:18:CommonStrings stringUtil:18:StringUtil nullUtil:18:NullUtil arrayUtil:18:ArrayUtil gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals globals:18:GD0SpecialAnimationGlobals gdObjectsFactory:18:GD0GDObjectsFactory
; jfref GD0Game0CreateInstance logUtil:LogUtil commonStrings:CommonStrings stringUtil:StringUtil nullUtil:NullUtil arrayUtil:ArrayUtil gdUtil:GDUtil gameGlobals:GDGameGlobals globals:GD0SpecialAnimationGlobals gdObjectsFactory:GD0GDObjectsFactory
section .data
g_GD0Game0CreateInstance__sinit: dq 0
g_GD0Game0CreateInstance__sv_instance: dq 0
section .text
f_GD0Game0CreateInstance__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game0CreateInstance__clinit ; jsig &gt;I
    push qword [g_GD0Game0CreateInstance__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0Game0CreateInstance__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game0CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD0Game0CreateInstance__sv_instance]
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
f_GD0Game0CreateInstance__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0Game0CreateInstance__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0Game0CreateInstance__sinit], 1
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
    lea rax, [g_GD0Game0CreateInstance__sv_instance]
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
f_GD0Game0CreateInstance__initFields: ; jsig I&gt;I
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
    call f_GD0Game0CreateInstance__uset_logUtil ; jsig II&gt;I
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
    call f_GD0Game0CreateInstance__uset_commonStrings ; jsig II&gt;I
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
    call f_GD0Game0CreateInstance__uset_stringUtil ; jsig II&gt;I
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
    call f_GD0Game0CreateInstance__uset_nullUtil ; jsig II&gt;I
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
    call f_GD0Game0CreateInstance__uset_arrayUtil ; jsig II&gt;I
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
    call f_GD0Game0CreateInstance__uset_gdUtil ; jsig II&gt;I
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
    call f_GD0Game0CreateInstance__uset_gameGlobals ; jsig II&gt;I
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
    call f_GD0Game0CreateInstance__uset_globals ; jsig II&gt;I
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
    call f_GD0Game0CreateInstance__uset_gdObjectsFactory ; jsig II&gt;I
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
f_GD0Game0CreateInstance__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0Game0CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0Game0CreateInstance__sget_instance ; jsig &gt;I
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
    call f_GD0Game0CreateInstance__new_0 ; jsig &gt;I
    push rax
    call f_GD0Game0CreateInstance__sset_instance ; jsig I&gt;I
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
    call f_GD0Game0CreateInstance__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0Game0CreateInstance ; jsig I&gt;I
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
f_GD0Game0CreateInstance__init_0: ; jsig I&gt;I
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
    call f_GD0Game0CreateInstance__initFields ; jsig I&gt;I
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
f_GD0Game0CreateInstance__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0Game0CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0Game0CreateInstance
    push jsize_GD0Game0CreateInstance
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0Game0CreateInstance__init_0 ; jsig I&gt;I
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
f_GD0Game0CreateInstance__m_init_2__pOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 184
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
    call f_GD0LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD0LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    mov rax, 1
    mov [rbp-56], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-64], rax
    mov rax, [rbp-48]
    mov [rbp-72], rax
    call f_ABToGBUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    push qword [rbp-80]
    call f_jgetf_allBinaryGameLayerManager ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-96], rax
    push qword [rbp-16]
    call f_jgetf_ShipRectangle__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationImageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L2
.L7:
    push qword [rbp-16]
    call f_jgetf_ShipRectangle__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationImageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-120], rax
    mov rax, 469
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-128], rax
    mov rax, 461
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-136], rax
    push qword [rbp-128]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-136]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GD0Game0CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ShipGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game0CreateInstance__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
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
    push qword [rbp+32]
    call f_GD0Game0CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ShipGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jm_ensureCapacity_1__hI__xint ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+32]
    call f_GD0Game0CreateInstance__uget_gdObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ShipGDObjectFactory__of_org_dallbinary_dgame_dcanvas_dGD0GDObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push qword [rbp-112]
    push qword [rbp+32]
    call f_GD0Game0CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SHIP_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_3__hIIS__xint_int_String ; jsig IIII&gt;I
    add rsp, 32
    push rax
    call f_jcast_Ship ; jsig I&gt;I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L2
.L13:
    push qword [rbp-160]
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-144]
    push qword [rbp-152]
    push 201
    call f_jm_set_4__hSIII__xString_int_int_int ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    push qword [rbp-160]
    push qword [rbp-120]
    call f_jsetf_customScale__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
    push qword [rbp+32]
    call f_GD0Game0CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ShipGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L2
.L16:
    call f_StringMaker__new_0 ; jsig &gt;I
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    push qword [rbp-24]
    call f_jgetf_ShipGDGameLayerFactory__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-176]
    push qword [rbp+32]
    call f_GD0Game0CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SHIP_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_CommonSeps__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_UNDERSCORE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-168]
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-48]
    push qword [rbp-48]
    call f_GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS ; jsig &gt;I
    push rax
    call f_jm_create_6__hISODDO ; jsig IIIIIII&gt;I
    add rsp, 56
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L2
.L18:
    push qword [rbp-184]
    push qword [rbp-88]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L2
.L19:
    push qword [rbp+32]
    call f_GD0Game0CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ShipGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L2
.L20:
    push qword [rbp+32]
    call f_GD0Game0CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ShipGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L2
.L21:
    push qword [rbp-184]
    push qword [rbp+32]
    call f_GD0Game0CreateInstance__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_updateGDObject_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    jmp .L2
.L22:
    push qword [rbp-88]
    push qword [rbp-184]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    jmp .L2
.L23:
    push qword [rbp-96]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L6:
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
    call f_GD0Game0CreateInstance__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game0CreateInstance__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD0Game0CreateInstance__uget_commonStrings ; jsig I&gt;I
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
<xsl:text>;layoutIndex=0
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD0Game1CreateInstance extends Object
; jfield GD0Game1CreateInstance logUtil commonStrings stringUtil nullUtil arrayUtil gdUtil gameGlobals globals gdObjectsFactory
; jreflect GD0Game1CreateInstance logUtil:20:LogUtil commonStrings:18:CommonStrings stringUtil:18:StringUtil nullUtil:18:NullUtil arrayUtil:18:ArrayUtil gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals globals:18:GD0SpecialAnimationGlobals gdObjectsFactory:18:GD0GDObjectsFactory
; jfref GD0Game1CreateInstance logUtil:LogUtil commonStrings:CommonStrings stringUtil:StringUtil nullUtil:NullUtil arrayUtil:ArrayUtil gdUtil:GDUtil gameGlobals:GDGameGlobals globals:GD0SpecialAnimationGlobals gdObjectsFactory:GD0GDObjectsFactory
section .data
g_GD0Game1CreateInstance__sinit: dq 0
g_GD0Game1CreateInstance__sv_instance: dq 0
section .text
f_GD0Game1CreateInstance__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game1CreateInstance__clinit ; jsig &gt;I
    push qword [g_GD0Game1CreateInstance__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0Game1CreateInstance__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game1CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD0Game1CreateInstance__sv_instance]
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
f_GD0Game1CreateInstance__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0Game1CreateInstance__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0Game1CreateInstance__sinit], 1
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
    lea rax, [g_GD0Game1CreateInstance__sv_instance]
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
f_GD0Game1CreateInstance__initFields: ; jsig I&gt;I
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
    call f_GD0Game1CreateInstance__uset_logUtil ; jsig II&gt;I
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
    call f_GD0Game1CreateInstance__uset_commonStrings ; jsig II&gt;I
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
    call f_GD0Game1CreateInstance__uset_stringUtil ; jsig II&gt;I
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
    call f_GD0Game1CreateInstance__uset_nullUtil ; jsig II&gt;I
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
    call f_GD0Game1CreateInstance__uset_arrayUtil ; jsig II&gt;I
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
    call f_GD0Game1CreateInstance__uset_gdUtil ; jsig II&gt;I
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
    call f_GD0Game1CreateInstance__uset_gameGlobals ; jsig II&gt;I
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
    call f_GD0Game1CreateInstance__uset_globals ; jsig II&gt;I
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
    call f_GD0Game1CreateInstance__uset_gdObjectsFactory ; jsig II&gt;I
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
f_GD0Game1CreateInstance__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0Game1CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0Game1CreateInstance__sget_instance ; jsig &gt;I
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
    call f_GD0Game1CreateInstance__new_0 ; jsig &gt;I
    push rax
    call f_GD0Game1CreateInstance__sset_instance ; jsig I&gt;I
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
    call f_GD0Game1CreateInstance__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0Game1CreateInstance ; jsig I&gt;I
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
f_GD0Game1CreateInstance__init_0: ; jsig I&gt;I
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
    call f_GD0Game1CreateInstance__initFields ; jsig I&gt;I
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
f_GD0Game1CreateInstance__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0Game1CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0Game1CreateInstance
    push jsize_GD0Game1CreateInstance
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0Game1CreateInstance__init_0 ; jsig I&gt;I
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
f_GD0Game1CreateInstance__m_init_2__pOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 184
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
    call f_GD0LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD0LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    mov rax, 1
    mov [rbp-56], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-64], rax
    mov rax, [rbp-48]
    mov [rbp-72], rax
    call f_ABToGBUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    push qword [rbp-80]
    call f_jgetf_allBinaryGameLayerManager ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-96], rax
    mov rax, 128
    mov [rbp-104], rax
    mov rax, 128
    mov [rbp-112], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-120], rax
    xor eax, eax
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-128], rax
    mov rax, 403
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-136], rax
    push qword [rbp-128]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-136]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GD0Game1CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LeftGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game1CreateInstance__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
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
    jz .L7
    push qword [rbp+32]
    call f_GD0Game1CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LeftGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jm_ensureCapacity_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    jmp .L9
.L7:
    cmp qword [g_jexc], 0
    je .L10
    jmp .L2
.L10:
.L9:
    push qword [rbp+32]
    call f_GD0Game1CreateInstance__uget_gdObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LeftGDObjectFactory__of_org_dallbinary_dgame_dcanvas_dGD0GDObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push qword [rbp-112]
    push qword [rbp+32]
    call f_GD0Game1CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LEFT_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_3__hIIS__xint_int_String ; jsig IIII&gt;I
    add rsp, 32
    push rax
    call f_jcast_Left ; jsig I&gt;I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L2
.L11:
    push qword [rbp-160]
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-144]
    push qword [rbp-152]
    push 604
    call f_jm_set_4__hSIII__xString_int_int_int ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L2
.L12:
    push qword [rbp-160]
    push qword [rbp-120]
    call f_jsetf_customScale__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L2
.L13:
    push qword [rbp+32]
    call f_GD0Game1CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LeftGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    call f_StringMaker__new_0 ; jsig &gt;I
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
    push qword [rbp-24]
    call f_jgetf_LeftGDGameLayerFactory__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-176]
    push qword [rbp+32]
    call f_GD0Game1CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LEFT_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_CommonSeps__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_UNDERSCORE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-168]
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-48]
    push qword [rbp-48]
    call f_GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS ; jsig &gt;I
    push rax
    call f_jm_create_6__hISODDO ; jsig IIIIIII&gt;I
    add rsp, 56
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L2
.L16:
    push qword [rbp-184]
    push qword [rbp-88]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    push qword [rbp+32]
    call f_GD0Game1CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LeftGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L2
.L18:
    push qword [rbp+32]
    call f_GD0Game1CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_LeftGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L2
.L19:
    push qword [rbp-184]
    push qword [rbp+32]
    call f_GD0Game1CreateInstance__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_updateGDObject_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L2
.L20:
    push qword [rbp-88]
    push qword [rbp-184]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L2
.L21:
    push qword [rbp-96]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L6:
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
    je .L22
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+32]
    call f_GD0Game1CreateInstance__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game1CreateInstance__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD0Game1CreateInstance__uget_commonStrings ; jsig I&gt;I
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
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L23:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L22:
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L24:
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

<xsl:template name="fragment4">
<xsl:text>;layoutIndex=0
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD0Game2CreateInstance extends Object
; jfield GD0Game2CreateInstance logUtil commonStrings stringUtil nullUtil arrayUtil gdUtil gameGlobals globals gdObjectsFactory
; jreflect GD0Game2CreateInstance logUtil:20:LogUtil commonStrings:18:CommonStrings stringUtil:18:StringUtil nullUtil:18:NullUtil arrayUtil:18:ArrayUtil gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals globals:18:GD0SpecialAnimationGlobals gdObjectsFactory:18:GD0GDObjectsFactory
; jfref GD0Game2CreateInstance logUtil:LogUtil commonStrings:CommonStrings stringUtil:StringUtil nullUtil:NullUtil arrayUtil:ArrayUtil gdUtil:GDUtil gameGlobals:GDGameGlobals globals:GD0SpecialAnimationGlobals gdObjectsFactory:GD0GDObjectsFactory
section .data
g_GD0Game2CreateInstance__sinit: dq 0
g_GD0Game2CreateInstance__sv_instance: dq 0
section .text
f_GD0Game2CreateInstance__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game2CreateInstance__clinit ; jsig &gt;I
    push qword [g_GD0Game2CreateInstance__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0Game2CreateInstance__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game2CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD0Game2CreateInstance__sv_instance]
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
f_GD0Game2CreateInstance__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0Game2CreateInstance__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0Game2CreateInstance__sinit], 1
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
    lea rax, [g_GD0Game2CreateInstance__sv_instance]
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
f_GD0Game2CreateInstance__initFields: ; jsig I&gt;I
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
    call f_GD0Game2CreateInstance__uset_logUtil ; jsig II&gt;I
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
    call f_GD0Game2CreateInstance__uset_commonStrings ; jsig II&gt;I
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
    call f_GD0Game2CreateInstance__uset_stringUtil ; jsig II&gt;I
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
    call f_GD0Game2CreateInstance__uset_nullUtil ; jsig II&gt;I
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
    call f_GD0Game2CreateInstance__uset_arrayUtil ; jsig II&gt;I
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
    call f_GD0Game2CreateInstance__uset_gdUtil ; jsig II&gt;I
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
    call f_GD0Game2CreateInstance__uset_gameGlobals ; jsig II&gt;I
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
    call f_GD0Game2CreateInstance__uset_globals ; jsig II&gt;I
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
    call f_GD0Game2CreateInstance__uset_gdObjectsFactory ; jsig II&gt;I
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
f_GD0Game2CreateInstance__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0Game2CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0Game2CreateInstance__sget_instance ; jsig &gt;I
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
    call f_GD0Game2CreateInstance__new_0 ; jsig &gt;I
    push rax
    call f_GD0Game2CreateInstance__sset_instance ; jsig I&gt;I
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
    call f_GD0Game2CreateInstance__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0Game2CreateInstance ; jsig I&gt;I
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
f_GD0Game2CreateInstance__init_0: ; jsig I&gt;I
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
    call f_GD0Game2CreateInstance__initFields ; jsig I&gt;I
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
f_GD0Game2CreateInstance__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0Game2CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0Game2CreateInstance
    push jsize_GD0Game2CreateInstance
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0Game2CreateInstance__init_0 ; jsig I&gt;I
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
f_GD0Game2CreateInstance__m_init_2__pOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 184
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
    call f_GD0LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD0LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    mov rax, 1
    mov [rbp-56], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-64], rax
    mov rax, [rbp-48]
    mov [rbp-72], rax
    call f_ABToGBUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    push qword [rbp-80]
    call f_jgetf_allBinaryGameLayerManager ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-96], rax
    mov rax, 128
    mov [rbp-104], rax
    mov rax, 128
    mov [rbp-112], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-120], rax
    mov rax, 131
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-128], rax
    mov rax, 404
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-136], rax
    push qword [rbp-128]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-136]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GD0Game2CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RightGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game2CreateInstance__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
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
    jz .L7
    push qword [rbp+32]
    call f_GD0Game2CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RightGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jm_ensureCapacity_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    jmp .L9
.L7:
    cmp qword [g_jexc], 0
    je .L10
    jmp .L2
.L10:
.L9:
    push qword [rbp+32]
    call f_GD0Game2CreateInstance__uget_gdObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RightGDObjectFactory__of_org_dallbinary_dgame_dcanvas_dGD0GDObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push qword [rbp-112]
    push qword [rbp+32]
    call f_GD0Game2CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RIGHT_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_3__hIIS__xint_int_String ; jsig IIII&gt;I
    add rsp, 32
    push rax
    call f_jcast_Right ; jsig I&gt;I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L2
.L11:
    push qword [rbp-160]
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-144]
    push qword [rbp-152]
    push 604
    call f_jm_set_4__hSIII__xString_int_int_int ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L2
.L12:
    push qword [rbp-160]
    push qword [rbp-120]
    call f_jsetf_customScale__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L2
.L13:
    push qword [rbp+32]
    call f_GD0Game2CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RightGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    call f_StringMaker__new_0 ; jsig &gt;I
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
    push qword [rbp-24]
    call f_jgetf_RightGDGameLayerFactory__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-176]
    push qword [rbp+32]
    call f_GD0Game2CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RIGHT_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_CommonSeps__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_UNDERSCORE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-168]
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-48]
    push qword [rbp-48]
    call f_GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS ; jsig &gt;I
    push rax
    call f_jm_create_6__hISODDO ; jsig IIIIIII&gt;I
    add rsp, 56
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L2
.L16:
    push qword [rbp-184]
    push qword [rbp-88]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    push qword [rbp+32]
    call f_GD0Game2CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RightGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L2
.L18:
    push qword [rbp+32]
    call f_GD0Game2CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RightGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L2
.L19:
    push qword [rbp-184]
    push qword [rbp+32]
    call f_GD0Game2CreateInstance__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_updateGDObject_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L2
.L20:
    push qword [rbp-88]
    push qword [rbp-184]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L2
.L21:
    push qword [rbp-96]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L6:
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
    je .L22
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+32]
    call f_GD0Game2CreateInstance__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game2CreateInstance__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD0Game2CreateInstance__uget_commonStrings ; jsig I&gt;I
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
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L23:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L22:
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L24:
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

<xsl:template name="fragment6">
<xsl:text>;layoutIndex=0
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD0Game3CreateInstance extends Object
; jfield GD0Game3CreateInstance logUtil commonStrings stringUtil nullUtil arrayUtil gdUtil gameGlobals globals gdObjectsFactory
; jreflect GD0Game3CreateInstance logUtil:20:LogUtil commonStrings:18:CommonStrings stringUtil:18:StringUtil nullUtil:18:NullUtil arrayUtil:18:ArrayUtil gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals globals:18:GD0SpecialAnimationGlobals gdObjectsFactory:18:GD0GDObjectsFactory
; jfref GD0Game3CreateInstance logUtil:LogUtil commonStrings:CommonStrings stringUtil:StringUtil nullUtil:NullUtil arrayUtil:ArrayUtil gdUtil:GDUtil gameGlobals:GDGameGlobals globals:GD0SpecialAnimationGlobals gdObjectsFactory:GD0GDObjectsFactory
section .data
g_GD0Game3CreateInstance__sinit: dq 0
g_GD0Game3CreateInstance__sv_instance: dq 0
section .text
f_GD0Game3CreateInstance__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game3CreateInstance__clinit ; jsig &gt;I
    push qword [g_GD0Game3CreateInstance__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0Game3CreateInstance__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game3CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD0Game3CreateInstance__sv_instance]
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
f_GD0Game3CreateInstance__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0Game3CreateInstance__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0Game3CreateInstance__sinit], 1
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
    lea rax, [g_GD0Game3CreateInstance__sv_instance]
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
f_GD0Game3CreateInstance__initFields: ; jsig I&gt;I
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
    call f_GD0Game3CreateInstance__uset_logUtil ; jsig II&gt;I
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
    call f_GD0Game3CreateInstance__uset_commonStrings ; jsig II&gt;I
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
    call f_GD0Game3CreateInstance__uset_stringUtil ; jsig II&gt;I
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
    call f_GD0Game3CreateInstance__uset_nullUtil ; jsig II&gt;I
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
    call f_GD0Game3CreateInstance__uset_arrayUtil ; jsig II&gt;I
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
    call f_GD0Game3CreateInstance__uset_gdUtil ; jsig II&gt;I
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
    call f_GD0Game3CreateInstance__uset_gameGlobals ; jsig II&gt;I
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
    call f_GD0Game3CreateInstance__uset_globals ; jsig II&gt;I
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
    call f_GD0Game3CreateInstance__uset_gdObjectsFactory ; jsig II&gt;I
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
f_GD0Game3CreateInstance__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0Game3CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0Game3CreateInstance__sget_instance ; jsig &gt;I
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
    call f_GD0Game3CreateInstance__new_0 ; jsig &gt;I
    push rax
    call f_GD0Game3CreateInstance__sset_instance ; jsig I&gt;I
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
    call f_GD0Game3CreateInstance__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0Game3CreateInstance ; jsig I&gt;I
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
f_GD0Game3CreateInstance__init_0: ; jsig I&gt;I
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
    call f_GD0Game3CreateInstance__initFields ; jsig I&gt;I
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
f_GD0Game3CreateInstance__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0Game3CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0Game3CreateInstance
    push jsize_GD0Game3CreateInstance
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0Game3CreateInstance__init_0 ; jsig I&gt;I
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
f_GD0Game3CreateInstance__m_init_2__pOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 184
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
    call f_GD0LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD0LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    mov rax, 1
    mov [rbp-56], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-64], rax
    mov rax, [rbp-48]
    mov [rbp-72], rax
    call f_ABToGBUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    push qword [rbp-80]
    call f_jgetf_allBinaryGameLayerManager ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-96], rax
    mov rax, 128
    mov [rbp-104], rax
    mov rax, 128
    mov [rbp-112], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-120], rax
    mov rax, 802
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-128], rax
    mov rax, 402
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-136], rax
    push qword [rbp-128]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-136]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GD0Game3CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FireGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game3CreateInstance__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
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
    jz .L7
    push qword [rbp+32]
    call f_GD0Game3CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FireGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jm_ensureCapacity_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    jmp .L9
.L7:
    cmp qword [g_jexc], 0
    je .L10
    jmp .L2
.L10:
.L9:
    push qword [rbp+32]
    call f_GD0Game3CreateInstance__uget_gdObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FireGDObjectFactory__of_org_dallbinary_dgame_dcanvas_dGD0GDObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push qword [rbp-112]
    push qword [rbp+32]
    call f_GD0Game3CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FIRE_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_3__hIIS__xint_int_String ; jsig IIII&gt;I
    add rsp, 32
    push rax
    call f_jcast_Fire ; jsig I&gt;I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L2
.L11:
    push qword [rbp-160]
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-144]
    push qword [rbp-152]
    push 604
    call f_jm_set_4__hSIII__xString_int_int_int ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L2
.L12:
    push qword [rbp-160]
    push qword [rbp-120]
    call f_jsetf_customScale__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L2
.L13:
    push qword [rbp+32]
    call f_GD0Game3CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FireGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    call f_StringMaker__new_0 ; jsig &gt;I
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
    push qword [rbp-24]
    call f_jgetf_FireGDGameLayerFactory__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-176]
    push qword [rbp+32]
    call f_GD0Game3CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FIRE_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_CommonSeps__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_UNDERSCORE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-168]
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-48]
    push qword [rbp-48]
    call f_GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS ; jsig &gt;I
    push rax
    call f_jm_create_6__hISODDO ; jsig IIIIIII&gt;I
    add rsp, 56
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L2
.L16:
    push qword [rbp-184]
    push qword [rbp-88]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    push qword [rbp+32]
    call f_GD0Game3CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FireGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L2
.L18:
    push qword [rbp+32]
    call f_GD0Game3CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_FireGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L2
.L19:
    push qword [rbp-184]
    push qword [rbp+32]
    call f_GD0Game3CreateInstance__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_updateGDObject_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L2
.L20:
    push qword [rbp-88]
    push qword [rbp-184]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L2
.L21:
    push qword [rbp-96]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L6:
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
    je .L22
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+32]
    call f_GD0Game3CreateInstance__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game3CreateInstance__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD0Game3CreateInstance__uget_commonStrings ; jsig I&gt;I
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
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L23:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L22:
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L24:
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

<xsl:template name="fragment8">
<xsl:text>;layoutIndex=0
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD0Game4CreateInstance extends Object
; jfield GD0Game4CreateInstance logUtil commonStrings stringUtil nullUtil arrayUtil gdUtil gameGlobals globals gdObjectsFactory
; jreflect GD0Game4CreateInstance logUtil:20:LogUtil commonStrings:18:CommonStrings stringUtil:18:StringUtil nullUtil:18:NullUtil arrayUtil:18:ArrayUtil gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals globals:18:GD0SpecialAnimationGlobals gdObjectsFactory:18:GD0GDObjectsFactory
; jfref GD0Game4CreateInstance logUtil:LogUtil commonStrings:CommonStrings stringUtil:StringUtil nullUtil:NullUtil arrayUtil:ArrayUtil gdUtil:GDUtil gameGlobals:GDGameGlobals globals:GD0SpecialAnimationGlobals gdObjectsFactory:GD0GDObjectsFactory
section .data
g_GD0Game4CreateInstance__sinit: dq 0
g_GD0Game4CreateInstance__sv_instance: dq 0
section .text
f_GD0Game4CreateInstance__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game4CreateInstance__clinit ; jsig &gt;I
    push qword [g_GD0Game4CreateInstance__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0Game4CreateInstance__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game4CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD0Game4CreateInstance__sv_instance]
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
f_GD0Game4CreateInstance__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0Game4CreateInstance__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0Game4CreateInstance__sinit], 1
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
    lea rax, [g_GD0Game4CreateInstance__sv_instance]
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
f_GD0Game4CreateInstance__initFields: ; jsig I&gt;I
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
    call f_GD0Game4CreateInstance__uset_logUtil ; jsig II&gt;I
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
    call f_GD0Game4CreateInstance__uset_commonStrings ; jsig II&gt;I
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
    call f_GD0Game4CreateInstance__uset_stringUtil ; jsig II&gt;I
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
    call f_GD0Game4CreateInstance__uset_nullUtil ; jsig II&gt;I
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
    call f_GD0Game4CreateInstance__uset_arrayUtil ; jsig II&gt;I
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
    call f_GD0Game4CreateInstance__uset_gdUtil ; jsig II&gt;I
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
    call f_GD0Game4CreateInstance__uset_gameGlobals ; jsig II&gt;I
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
    call f_GD0Game4CreateInstance__uset_globals ; jsig II&gt;I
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
    call f_GD0Game4CreateInstance__uset_gdObjectsFactory ; jsig II&gt;I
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
f_GD0Game4CreateInstance__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0Game4CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0Game4CreateInstance__sget_instance ; jsig &gt;I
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
    call f_GD0Game4CreateInstance__new_0 ; jsig &gt;I
    push rax
    call f_GD0Game4CreateInstance__sset_instance ; jsig I&gt;I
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
    call f_GD0Game4CreateInstance__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0Game4CreateInstance ; jsig I&gt;I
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
f_GD0Game4CreateInstance__init_0: ; jsig I&gt;I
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
    call f_GD0Game4CreateInstance__initFields ; jsig I&gt;I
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
f_GD0Game4CreateInstance__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0Game4CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0Game4CreateInstance
    push jsize_GD0Game4CreateInstance
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0Game4CreateInstance__init_0 ; jsig I&gt;I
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
f_GD0Game4CreateInstance__m_init_2__pOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 184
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
    call f_GD0LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD0LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    mov rax, 1
    mov [rbp-56], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-64], rax
    mov rax, [rbp-48]
    mov [rbp-72], rax
    call f_ABToGBUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    push qword [rbp-80]
    call f_jgetf_allBinaryGameLayerManager ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-96], rax
    push qword [rbp-16]
    call f_jgetf_CountRectangle__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationImageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L2
.L7:
    push qword [rbp-16]
    call f_jgetf_CountRectangle__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationImageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-120], rax
    mov rax, 746
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-128], rax
    mov rax, 642
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-136], rax
    push qword [rbp-128]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-136]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GD0Game4CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game4CreateInstance__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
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
    push qword [rbp+32]
    call f_GD0Game4CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jm_ensureCapacity_1__hI__xint ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+32]
    call f_GD0Game4CreateInstance__uget_gdObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountGDObjectFactory__of_org_dallbinary_dgame_dcanvas_dGD0GDObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push qword [rbp-112]
    push qword [rbp+32]
    call f_GD0Game4CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_COUNT_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_3__hIIS__xint_int_String ; jsig IIII&gt;I
    add rsp, 32
    push rax
    call f_jcast_Count ; jsig I&gt;I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L2
.L13:
    push qword [rbp-160]
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-144]
    push qword [rbp-152]
    push 202
    call f_jm_set_4__hSIII__xString_int_int_int ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    push qword [rbp-160]
    push qword [rbp-120]
    call f_jsetf_customScale__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
    push qword [rbp+32]
    call f_GD0Game4CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L2
.L16:
    call f_StringMaker__new_0 ; jsig &gt;I
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    push qword [rbp-24]
    call f_jgetf_CountGDGameLayerFactory__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-176]
    push qword [rbp+32]
    call f_GD0Game4CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_COUNT_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_CommonSeps__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_UNDERSCORE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-168]
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-48]
    push qword [rbp-48]
    call f_GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS ; jsig &gt;I
    push rax
    call f_jm_create_6__hISODDO ; jsig IIIIIII&gt;I
    add rsp, 56
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L2
.L18:
    push qword [rbp-184]
    push qword [rbp-88]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L2
.L19:
    push qword [rbp+32]
    call f_GD0Game4CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L2
.L20:
    push qword [rbp+32]
    call f_GD0Game4CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CountGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L2
.L21:
    push qword [rbp-184]
    push qword [rbp+32]
    call f_GD0Game4CreateInstance__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_updateGDObject_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    jmp .L2
.L22:
    push qword [rbp-88]
    push qword [rbp-184]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    jmp .L2
.L23:
    push qword [rbp-96]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L6:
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
    call f_GD0Game4CreateInstance__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game4CreateInstance__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD0Game4CreateInstance__uget_commonStrings ; jsig I&gt;I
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

<xsl:template name="fragment10">
<xsl:text>;layoutIndex=0
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD0Game5CreateInstance extends Object
; jfield GD0Game5CreateInstance logUtil commonStrings stringUtil nullUtil arrayUtil gdUtil gameGlobals globals gdObjectsFactory
; jreflect GD0Game5CreateInstance logUtil:20:LogUtil commonStrings:18:CommonStrings stringUtil:18:StringUtil nullUtil:18:NullUtil arrayUtil:18:ArrayUtil gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals globals:18:GD0SpecialAnimationGlobals gdObjectsFactory:18:GD0GDObjectsFactory
; jfref GD0Game5CreateInstance logUtil:LogUtil commonStrings:CommonStrings stringUtil:StringUtil nullUtil:NullUtil arrayUtil:ArrayUtil gdUtil:GDUtil gameGlobals:GDGameGlobals globals:GD0SpecialAnimationGlobals gdObjectsFactory:GD0GDObjectsFactory
section .data
g_GD0Game5CreateInstance__sinit: dq 0
g_GD0Game5CreateInstance__sv_instance: dq 0
section .text
f_GD0Game5CreateInstance__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game5CreateInstance__clinit ; jsig &gt;I
    push qword [g_GD0Game5CreateInstance__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0Game5CreateInstance__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game5CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD0Game5CreateInstance__sv_instance]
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
f_GD0Game5CreateInstance__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0Game5CreateInstance__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0Game5CreateInstance__sinit], 1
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
    lea rax, [g_GD0Game5CreateInstance__sv_instance]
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
f_GD0Game5CreateInstance__initFields: ; jsig I&gt;I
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
    call f_GD0Game5CreateInstance__uset_logUtil ; jsig II&gt;I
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
    call f_GD0Game5CreateInstance__uset_commonStrings ; jsig II&gt;I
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
    call f_GD0Game5CreateInstance__uset_stringUtil ; jsig II&gt;I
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
    call f_GD0Game5CreateInstance__uset_nullUtil ; jsig II&gt;I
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
    call f_GD0Game5CreateInstance__uset_arrayUtil ; jsig II&gt;I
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
    call f_GD0Game5CreateInstance__uset_gdUtil ; jsig II&gt;I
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
    call f_GD0Game5CreateInstance__uset_gameGlobals ; jsig II&gt;I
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
    call f_GD0Game5CreateInstance__uset_globals ; jsig II&gt;I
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
    call f_GD0Game5CreateInstance__uset_gdObjectsFactory ; jsig II&gt;I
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
f_GD0Game5CreateInstance__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0Game5CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0Game5CreateInstance__sget_instance ; jsig &gt;I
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
    call f_GD0Game5CreateInstance__new_0 ; jsig &gt;I
    push rax
    call f_GD0Game5CreateInstance__sset_instance ; jsig I&gt;I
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
    call f_GD0Game5CreateInstance__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0Game5CreateInstance ; jsig I&gt;I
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
f_GD0Game5CreateInstance__init_0: ; jsig I&gt;I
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
    call f_GD0Game5CreateInstance__initFields ; jsig I&gt;I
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
f_GD0Game5CreateInstance__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0Game5CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0Game5CreateInstance
    push jsize_GD0Game5CreateInstance
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0Game5CreateInstance__init_0 ; jsig I&gt;I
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
f_GD0Game5CreateInstance__m_init_2__pOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 184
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
    call f_GD0LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD0LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    mov rax, 1
    mov [rbp-56], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-64], rax
    mov rax, [rbp-48]
    mov [rbp-72], rax
    call f_ABToGBUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    push qword [rbp-80]
    call f_jgetf_allBinaryGameLayerManager ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-96], rax
    mov rax, 89
    mov [rbp-104], rax
    mov rax, 20
    mov [rbp-112], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-120], rax
    mov rax, 142
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-128], rax
    mov rax, 5
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-136], rax
    push qword [rbp-128]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-136]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GD0Game5CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game5CreateInstance__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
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
    jz .L7
    push qword [rbp+32]
    call f_GD0Game5CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jm_ensureCapacity_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    jmp .L9
.L7:
    cmp qword [g_jexc], 0
    je .L10
    jmp .L2
.L10:
.L9:
    push qword [rbp+32]
    call f_GD0Game5CreateInstance__uget_gdObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMGDObjectFactory__of_org_dallbinary_dgame_dcanvas_dGD0GDObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push qword [rbp-112]
    push qword [rbp+32]
    call f_GD0Game5CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SCORENUM_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_3__hIIS__xint_int_String ; jsig IIII&gt;I
    add rsp, 32
    push rax
    call f_jcast_ScoreNUM ; jsig I&gt;I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L2
.L11:
    push qword [rbp-160]
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-144]
    push qword [rbp-152]
    push 202
    call f_jm_set_4__hSIII__xString_int_int_int ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L2
.L12:
    push qword [rbp-160]
    push qword [rbp-120]
    call f_jsetf_customScale__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L2
.L13:
    push qword [rbp+32]
    call f_GD0Game5CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    call f_StringMaker__new_0 ; jsig &gt;I
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
    push qword [rbp-24]
    call f_jgetf_ScoreNUMGDGameLayerFactory__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-176]
    push qword [rbp+32]
    call f_GD0Game5CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SCORENUM_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_CommonSeps__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_UNDERSCORE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-168]
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-48]
    push qword [rbp-48]
    call f_GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS ; jsig &gt;I
    push rax
    call f_jm_create_6__hISODDO ; jsig IIIIIII&gt;I
    add rsp, 56
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L2
.L16:
    push qword [rbp-184]
    push qword [rbp-88]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    push qword [rbp+32]
    call f_GD0Game5CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L2
.L18:
    push qword [rbp+32]
    call f_GD0Game5CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreNUMGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L2
.L19:
    push qword [rbp-184]
    push qword [rbp+32]
    call f_GD0Game5CreateInstance__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_updateGDObject_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L2
.L20:
    push qword [rbp-88]
    push qword [rbp-184]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L2
.L21:
    push qword [rbp-96]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L6:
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
    je .L22
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+32]
    call f_GD0Game5CreateInstance__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game5CreateInstance__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD0Game5CreateInstance__uget_commonStrings ; jsig I&gt;I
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
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L23:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L22:
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L24:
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

<xsl:template name="fragment12">
<xsl:text>;layoutIndex=0
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD0Game6CreateInstance extends Object
; jfield GD0Game6CreateInstance logUtil commonStrings stringUtil nullUtil arrayUtil gdUtil gameGlobals globals gdObjectsFactory
; jreflect GD0Game6CreateInstance logUtil:20:LogUtil commonStrings:18:CommonStrings stringUtil:18:StringUtil nullUtil:18:NullUtil arrayUtil:18:ArrayUtil gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals globals:18:GD0SpecialAnimationGlobals gdObjectsFactory:18:GD0GDObjectsFactory
; jfref GD0Game6CreateInstance logUtil:LogUtil commonStrings:CommonStrings stringUtil:StringUtil nullUtil:NullUtil arrayUtil:ArrayUtil gdUtil:GDUtil gameGlobals:GDGameGlobals globals:GD0SpecialAnimationGlobals gdObjectsFactory:GD0GDObjectsFactory
section .data
g_GD0Game6CreateInstance__sinit: dq 0
g_GD0Game6CreateInstance__sv_instance: dq 0
section .text
f_GD0Game6CreateInstance__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game6CreateInstance__clinit ; jsig &gt;I
    push qword [g_GD0Game6CreateInstance__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0Game6CreateInstance__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game6CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD0Game6CreateInstance__sv_instance]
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
f_GD0Game6CreateInstance__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0Game6CreateInstance__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0Game6CreateInstance__sinit], 1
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
    lea rax, [g_GD0Game6CreateInstance__sv_instance]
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
f_GD0Game6CreateInstance__initFields: ; jsig I&gt;I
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
    call f_GD0Game6CreateInstance__uset_logUtil ; jsig II&gt;I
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
    call f_GD0Game6CreateInstance__uset_commonStrings ; jsig II&gt;I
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
    call f_GD0Game6CreateInstance__uset_stringUtil ; jsig II&gt;I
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
    call f_GD0Game6CreateInstance__uset_nullUtil ; jsig II&gt;I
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
    call f_GD0Game6CreateInstance__uset_arrayUtil ; jsig II&gt;I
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
    call f_GD0Game6CreateInstance__uset_gdUtil ; jsig II&gt;I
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
    call f_GD0Game6CreateInstance__uset_gameGlobals ; jsig II&gt;I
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
    call f_GD0Game6CreateInstance__uset_globals ; jsig II&gt;I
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
    call f_GD0Game6CreateInstance__uset_gdObjectsFactory ; jsig II&gt;I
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
f_GD0Game6CreateInstance__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0Game6CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0Game6CreateInstance__sget_instance ; jsig &gt;I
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
    call f_GD0Game6CreateInstance__new_0 ; jsig &gt;I
    push rax
    call f_GD0Game6CreateInstance__sset_instance ; jsig I&gt;I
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
    call f_GD0Game6CreateInstance__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0Game6CreateInstance ; jsig I&gt;I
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
f_GD0Game6CreateInstance__init_0: ; jsig I&gt;I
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
    call f_GD0Game6CreateInstance__initFields ; jsig I&gt;I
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
f_GD0Game6CreateInstance__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0Game6CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0Game6CreateInstance
    push jsize_GD0Game6CreateInstance
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0Game6CreateInstance__init_0 ; jsig I&gt;I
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
f_GD0Game6CreateInstance__m_init_2__pOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 184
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
    call f_GD0LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD0LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    mov rax, 1
    mov [rbp-56], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-64], rax
    mov rax, [rbp-48]
    mov [rbp-72], rax
    call f_ABToGBUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    push qword [rbp-80]
    call f_jgetf_allBinaryGameLayerManager ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-96], rax
    push qword [rbp-16]
    call f_jgetf_ScoreTEXTRectangle__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationImageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L2
.L7:
    push qword [rbp-16]
    call f_jgetf_ScoreTEXTRectangle__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationImageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-120], rax
    mov rax, 6
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-128], rax
    mov rax, 5
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-136], rax
    push qword [rbp-128]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-136]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GD0Game6CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game6CreateInstance__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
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
    push qword [rbp+32]
    call f_GD0Game6CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jm_ensureCapacity_1__hI__xint ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+32]
    call f_GD0Game6CreateInstance__uget_gdObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTGDObjectFactory__of_org_dallbinary_dgame_dcanvas_dGD0GDObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push qword [rbp-112]
    push qword [rbp+32]
    call f_GD0Game6CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SCORETEXT_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_3__hIIS__xint_int_String ; jsig IIII&gt;I
    add rsp, 32
    push rax
    call f_jcast_ScoreTEXT ; jsig I&gt;I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L2
.L13:
    push qword [rbp-160]
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-144]
    push qword [rbp-152]
    push 202
    call f_jm_set_4__hSIII__xString_int_int_int ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    push qword [rbp-160]
    push qword [rbp-120]
    call f_jsetf_customScale__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
    push qword [rbp+32]
    call f_GD0Game6CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L2
.L16:
    call f_StringMaker__new_0 ; jsig &gt;I
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    push qword [rbp-24]
    call f_jgetf_ScoreTEXTGDGameLayerFactory__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-176]
    push qword [rbp+32]
    call f_GD0Game6CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SCORETEXT_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_CommonSeps__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_UNDERSCORE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-168]
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-48]
    push qword [rbp-48]
    call f_GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS ; jsig &gt;I
    push rax
    call f_jm_create_6__hISODDO ; jsig IIIIIII&gt;I
    add rsp, 56
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L2
.L18:
    push qword [rbp-184]
    push qword [rbp-88]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L2
.L19:
    push qword [rbp+32]
    call f_GD0Game6CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L2
.L20:
    push qword [rbp+32]
    call f_GD0Game6CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_ScoreTEXTGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L2
.L21:
    push qword [rbp-184]
    push qword [rbp+32]
    call f_GD0Game6CreateInstance__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_updateGDObject_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    jmp .L2
.L22:
    push qword [rbp-88]
    push qword [rbp-184]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    jmp .L2
.L23:
    push qword [rbp-96]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L6:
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
    call f_GD0Game6CreateInstance__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game6CreateInstance__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD0Game6CreateInstance__uget_commonStrings ; jsig I&gt;I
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

<xsl:template name="fragment14">
<xsl:text>;layoutIndex=0
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD0Game7CreateInstance extends Object
; jfield GD0Game7CreateInstance logUtil commonStrings stringUtil nullUtil arrayUtil gdUtil gameGlobals globals gdObjectsFactory
; jreflect GD0Game7CreateInstance logUtil:20:LogUtil commonStrings:18:CommonStrings stringUtil:18:StringUtil nullUtil:18:NullUtil arrayUtil:18:ArrayUtil gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals globals:18:GD0SpecialAnimationGlobals gdObjectsFactory:18:GD0GDObjectsFactory
; jfref GD0Game7CreateInstance logUtil:LogUtil commonStrings:CommonStrings stringUtil:StringUtil nullUtil:NullUtil arrayUtil:ArrayUtil gdUtil:GDUtil gameGlobals:GDGameGlobals globals:GD0SpecialAnimationGlobals gdObjectsFactory:GD0GDObjectsFactory
section .data
g_GD0Game7CreateInstance__sinit: dq 0
g_GD0Game7CreateInstance__sv_instance: dq 0
section .text
f_GD0Game7CreateInstance__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game7CreateInstance__clinit ; jsig &gt;I
    push qword [g_GD0Game7CreateInstance__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0Game7CreateInstance__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game7CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD0Game7CreateInstance__sv_instance]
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
f_GD0Game7CreateInstance__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0Game7CreateInstance__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0Game7CreateInstance__sinit], 1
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
    lea rax, [g_GD0Game7CreateInstance__sv_instance]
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
f_GD0Game7CreateInstance__initFields: ; jsig I&gt;I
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
    call f_GD0Game7CreateInstance__uset_logUtil ; jsig II&gt;I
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
    call f_GD0Game7CreateInstance__uset_commonStrings ; jsig II&gt;I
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
    call f_GD0Game7CreateInstance__uset_stringUtil ; jsig II&gt;I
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
    call f_GD0Game7CreateInstance__uset_nullUtil ; jsig II&gt;I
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
    call f_GD0Game7CreateInstance__uset_arrayUtil ; jsig II&gt;I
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
    call f_GD0Game7CreateInstance__uset_gdUtil ; jsig II&gt;I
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
    call f_GD0Game7CreateInstance__uset_gameGlobals ; jsig II&gt;I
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
    call f_GD0Game7CreateInstance__uset_globals ; jsig II&gt;I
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
    call f_GD0Game7CreateInstance__uset_gdObjectsFactory ; jsig II&gt;I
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
f_GD0Game7CreateInstance__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0Game7CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0Game7CreateInstance__sget_instance ; jsig &gt;I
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
    call f_GD0Game7CreateInstance__new_0 ; jsig &gt;I
    push rax
    call f_GD0Game7CreateInstance__sset_instance ; jsig I&gt;I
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
    call f_GD0Game7CreateInstance__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0Game7CreateInstance ; jsig I&gt;I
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
f_GD0Game7CreateInstance__init_0: ; jsig I&gt;I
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
    call f_GD0Game7CreateInstance__initFields ; jsig I&gt;I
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
f_GD0Game7CreateInstance__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0Game7CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0Game7CreateInstance
    push jsize_GD0Game7CreateInstance
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0Game7CreateInstance__init_0 ; jsig I&gt;I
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
f_GD0Game7CreateInstance__m_init_2__pOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 184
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
    call f_GD0LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD0LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    mov rax, 1
    mov [rbp-56], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-64], rax
    mov rax, [rbp-48]
    mov [rbp-72], rax
    call f_ABToGBUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    push qword [rbp-80]
    call f_jgetf_allBinaryGameLayerManager ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-96], rax
    push qword [rbp-16]
    call f_jgetf_BombTextNUMRectangle__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationImageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L2
.L7:
    push qword [rbp-16]
    call f_jgetf_BombTextNUMRectangle__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationImageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-120], rax
    mov rax, 667
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-128], rax
    mov rax, 644
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-136], rax
    push qword [rbp-128]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-136]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GD0Game7CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game7CreateInstance__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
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
    push qword [rbp+32]
    call f_GD0Game7CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jm_ensureCapacity_1__hI__xint ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+32]
    call f_GD0Game7CreateInstance__uget_gdObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMGDObjectFactory__of_org_dallbinary_dgame_dcanvas_dGD0GDObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push qword [rbp-112]
    push qword [rbp+32]
    call f_GD0Game7CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMBTEXTNUM_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_3__hIIS__xint_int_String ; jsig IIII&gt;I
    add rsp, 32
    push rax
    call f_jcast_BombTextNUM ; jsig I&gt;I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L2
.L13:
    push qword [rbp-160]
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-144]
    push qword [rbp-152]
    push 202
    call f_jm_set_4__hSIII__xString_int_int_int ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    push qword [rbp-160]
    push qword [rbp-120]
    call f_jsetf_customScale__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
    push qword [rbp+32]
    call f_GD0Game7CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L2
.L16:
    call f_StringMaker__new_0 ; jsig &gt;I
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    push qword [rbp-24]
    call f_jgetf_BombTextNUMGDGameLayerFactory__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-176]
    push qword [rbp+32]
    call f_GD0Game7CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BOMBTEXTNUM_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_CommonSeps__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_UNDERSCORE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-168]
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-48]
    push qword [rbp-48]
    call f_GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS ; jsig &gt;I
    push rax
    call f_jm_create_6__hISODDO ; jsig IIIIIII&gt;I
    add rsp, 56
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L2
.L18:
    push qword [rbp-184]
    push qword [rbp-88]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L2
.L19:
    push qword [rbp+32]
    call f_GD0Game7CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L2
.L20:
    push qword [rbp+32]
    call f_GD0Game7CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BombTextNUMGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L2
.L21:
    push qword [rbp-184]
    push qword [rbp+32]
    call f_GD0Game7CreateInstance__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_updateGDObject_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    jmp .L2
.L22:
    push qword [rbp-88]
    push qword [rbp-184]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    jmp .L2
.L23:
    push qword [rbp-96]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L6:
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
    call f_GD0Game7CreateInstance__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game7CreateInstance__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD0Game7CreateInstance__uget_commonStrings ; jsig I&gt;I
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

<xsl:template name="fragment16">
<xsl:text>;layoutIndex=0
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD0Game8CreateInstance extends Object
; jfield GD0Game8CreateInstance logUtil commonStrings stringUtil nullUtil arrayUtil gdUtil gameGlobals globals gdObjectsFactory
; jreflect GD0Game8CreateInstance logUtil:20:LogUtil commonStrings:18:CommonStrings stringUtil:18:StringUtil nullUtil:18:NullUtil arrayUtil:18:ArrayUtil gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals globals:18:GD0SpecialAnimationGlobals gdObjectsFactory:18:GD0GDObjectsFactory
; jfref GD0Game8CreateInstance logUtil:LogUtil commonStrings:CommonStrings stringUtil:StringUtil nullUtil:NullUtil arrayUtil:ArrayUtil gdUtil:GDUtil gameGlobals:GDGameGlobals globals:GD0SpecialAnimationGlobals gdObjectsFactory:GD0GDObjectsFactory
section .data
g_GD0Game8CreateInstance__sinit: dq 0
g_GD0Game8CreateInstance__sv_instance: dq 0
section .text
f_GD0Game8CreateInstance__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game8CreateInstance__clinit ; jsig &gt;I
    push qword [g_GD0Game8CreateInstance__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0Game8CreateInstance__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD0Game8CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD0Game8CreateInstance__sv_instance]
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
f_GD0Game8CreateInstance__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0Game8CreateInstance__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0Game8CreateInstance__sinit], 1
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
    lea rax, [g_GD0Game8CreateInstance__sv_instance]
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
f_GD0Game8CreateInstance__initFields: ; jsig I&gt;I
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
    call f_GD0Game8CreateInstance__uset_logUtil ; jsig II&gt;I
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
    call f_GD0Game8CreateInstance__uset_commonStrings ; jsig II&gt;I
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
    call f_GD0Game8CreateInstance__uset_stringUtil ; jsig II&gt;I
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
    call f_GD0Game8CreateInstance__uset_nullUtil ; jsig II&gt;I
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
    call f_GD0Game8CreateInstance__uset_arrayUtil ; jsig II&gt;I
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
    call f_GD0Game8CreateInstance__uset_gdUtil ; jsig II&gt;I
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
    call f_GD0Game8CreateInstance__uset_gameGlobals ; jsig II&gt;I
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
    call f_GD0Game8CreateInstance__uset_globals ; jsig II&gt;I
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
    call f_GD0Game8CreateInstance__uset_gdObjectsFactory ; jsig II&gt;I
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
f_GD0Game8CreateInstance__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0Game8CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0Game8CreateInstance__sget_instance ; jsig &gt;I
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
    call f_GD0Game8CreateInstance__new_0 ; jsig &gt;I
    push rax
    call f_GD0Game8CreateInstance__sset_instance ; jsig I&gt;I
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
    call f_GD0Game8CreateInstance__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0Game8CreateInstance ; jsig I&gt;I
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
f_GD0Game8CreateInstance__init_0: ; jsig I&gt;I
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
    call f_GD0Game8CreateInstance__initFields ; jsig I&gt;I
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
f_GD0Game8CreateInstance__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0Game8CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0Game8CreateInstance
    push jsize_GD0Game8CreateInstance
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0Game8CreateInstance__init_0 ; jsig I&gt;I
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
f_GD0Game8CreateInstance__m_init_2__pOO__xGD0SpecialAnimationImageResources_GD0SpecialAnimationGDResources: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 184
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
    call f_GD0LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD0LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    mov rax, 1
    mov [rbp-56], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-64], rax
    mov rax, [rbp-48]
    mov [rbp-72], rax
    call f_ABToGBUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    push qword [rbp-80]
    call f_jgetf_allBinaryGameLayerManager ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-96], rax
    mov rax, 1000
    mov [rbp-104], rax
    mov rax, 600
    mov [rbp-112], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-120], rax
    mov rax, -35
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-128], rax
    mov rax, -32
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-136], rax
    push qword [rbp-128]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-136]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GD0Game8CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game8CreateInstance__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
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
    jz .L7
    push qword [rbp+32]
    call f_GD0Game8CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jm_ensureCapacity_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    jmp .L9
.L7:
    cmp qword [g_jexc], 0
    je .L10
    jmp .L2
.L10:
.L9:
    push qword [rbp+32]
    call f_GD0Game8CreateInstance__uget_gdObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDObjectFactory__of_org_dallbinary_dgame_dcanvas_dGD0GDObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push qword [rbp-112]
    push qword [rbp+32]
    call f_GD0Game8CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_3__hIIS__xint_int_String ; jsig IIII&gt;I
    add rsp, 32
    push rax
    call f_jcast_GD0GDObjectsFactory_Background ; jsig I&gt;I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L2
.L11:
    push qword [rbp-160]
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-144]
    push qword [rbp-152]
    push 0
    call f_jm_set_4__hSIII__xString_int_int_int ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L2
.L12:
    push qword [rbp-160]
    push qword [rbp-120]
    call f_jsetf_customScale__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L2
.L13:
    push qword [rbp+32]
    call f_GD0Game8CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    call f_StringMaker__new_0 ; jsig &gt;I
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
    push qword [rbp-24]
    call f_jgetf_BackgroundGDGameLayerFactory__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-176]
    push qword [rbp+32]
    call f_GD0Game8CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_CommonSeps__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_UNDERSCORE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-168]
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-48]
    push qword [rbp-48]
    call f_GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS ; jsig &gt;I
    push rax
    call f_jm_create_6__hISODDO ; jsig IIIIIII&gt;I
    add rsp, 56
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L2
.L16:
    push qword [rbp-184]
    push qword [rbp-88]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    push qword [rbp+32]
    call f_GD0Game8CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L2
.L18:
    push qword [rbp+32]
    call f_GD0Game8CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD0SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L2
.L19:
    push qword [rbp-184]
    push qword [rbp+32]
    call f_GD0Game8CreateInstance__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_updateGDObject_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L2
.L20:
    push qword [rbp-88]
    push qword [rbp-184]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L2
.L21:
    push qword [rbp-96]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L6:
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
    je .L22
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+32]
    call f_GD0Game8CreateInstance__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD0Game8CreateInstance__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD0Game8CreateInstance__uget_commonStrings ; jsig I&gt;I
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
    jz .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L23:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L22:
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L24:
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

<xsl:template name="fragment18">
<xsl:text>;layoutIndex=1
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD1Game0CreateInstance extends Object
; jfield GD1Game0CreateInstance logUtil commonStrings stringUtil nullUtil arrayUtil gdUtil gameGlobals globals gdObjectsFactory
; jreflect GD1Game0CreateInstance logUtil:20:LogUtil commonStrings:18:CommonStrings stringUtil:18:StringUtil nullUtil:18:NullUtil arrayUtil:18:ArrayUtil gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals globals:18:GD1SpecialAnimationGlobals gdObjectsFactory:18:GD1GDObjectsFactory
; jfref GD1Game0CreateInstance logUtil:LogUtil commonStrings:CommonStrings stringUtil:StringUtil nullUtil:NullUtil arrayUtil:ArrayUtil gdUtil:GDUtil gameGlobals:GDGameGlobals globals:GD1SpecialAnimationGlobals gdObjectsFactory:GD1GDObjectsFactory
section .data
g_GD1Game0CreateInstance__sinit: dq 0
g_GD1Game0CreateInstance__sv_instance: dq 0
section .text
f_GD1Game0CreateInstance__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD1Game0CreateInstance__clinit ; jsig &gt;I
    push qword [g_GD1Game0CreateInstance__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1Game0CreateInstance__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD1Game0CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD1Game0CreateInstance__sv_instance]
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
f_GD1Game0CreateInstance__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD1Game0CreateInstance__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD1Game0CreateInstance__sinit], 1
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
    lea rax, [g_GD1Game0CreateInstance__sv_instance]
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
f_GD1Game0CreateInstance__initFields: ; jsig I&gt;I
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
    call f_GD1Game0CreateInstance__uset_logUtil ; jsig II&gt;I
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
    call f_GD1Game0CreateInstance__uset_commonStrings ; jsig II&gt;I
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
    call f_GD1Game0CreateInstance__uset_stringUtil ; jsig II&gt;I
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
    call f_GD1Game0CreateInstance__uset_nullUtil ; jsig II&gt;I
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
    call f_GD1Game0CreateInstance__uset_arrayUtil ; jsig II&gt;I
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
    call f_GD1Game0CreateInstance__uset_gdUtil ; jsig II&gt;I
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
    call f_GD1Game0CreateInstance__uset_gameGlobals ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1Game0CreateInstance__uset_globals ; jsig II&gt;I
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
    call f_GD1GDObjectsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1Game0CreateInstance__uset_gdObjectsFactory ; jsig II&gt;I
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
f_GD1Game0CreateInstance__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD1Game0CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD1Game0CreateInstance__sget_instance ; jsig &gt;I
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
    call f_GD1Game0CreateInstance__new_0 ; jsig &gt;I
    push rax
    call f_GD1Game0CreateInstance__sset_instance ; jsig I&gt;I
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
    call f_GD1Game0CreateInstance__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD1Game0CreateInstance ; jsig I&gt;I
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
f_GD1Game0CreateInstance__init_0: ; jsig I&gt;I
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
    call f_GD1Game0CreateInstance__initFields ; jsig I&gt;I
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
f_GD1Game0CreateInstance__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD1Game0CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1Game0CreateInstance
    push jsize_GD1Game0CreateInstance
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD1Game0CreateInstance__init_0 ; jsig I&gt;I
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
f_GD1Game0CreateInstance__m_init_2__pOO__xGD1SpecialAnimationImageResources_GD1SpecialAnimationGDResources: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 184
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
    call f_GD1LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD1LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    mov rax, 1
    mov [rbp-56], rax
    call f_GDConfig__s_getInstance_0 ; jsig &gt;I
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    call f_jm_getGameScale_3__hDDD__xfloat_float_float ; jsig IIII&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>    add rsp, 32
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    mov rax, [rbp-48]
    mov [rbp-72], rax
    call f_ABToGBUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    push qword [rbp-80]
    call f_jgetf_allBinaryGameLayerManager ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-96], rax
    mov rax, 339
    mov [rbp-104], rax
    mov rax, 40
    mov [rbp-112], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-120], rax
    mov rax, 338
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-128], rax
    mov rax, 58
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-136], rax
    push qword [rbp-128]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-136]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GD1Game0CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD1Game0CreateInstance__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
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
    jz .L8
    push qword [rbp+32]
    call f_GD1Game0CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jm_ensureCapacity_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    jmp .L2
.L9:
    jmp .L10
.L8:
    cmp qword [g_jexc], 0
    je .L11
    jmp .L2
.L11:
.L10:
    push qword [rbp+32]
    call f_GD1Game0CreateInstance__uget_gdObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleGDObjectFactory__of_org_dallbinary_dgame_dcanvas_dGD1GDObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push qword [rbp-112]
    push qword [rbp+32]
    call f_GD1Game0CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TITLE_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_3__hIIS__xint_int_String ; jsig IIII&gt;I
    add rsp, 32
    push rax
    call f_jcast_Title ; jsig I&gt;I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L2
.L12:
    push qword [rbp-160]
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-144]
    push qword [rbp-152]
    push 201
    call f_jm_set_4__hSIII__xString_int_int_int ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L2
.L13:
    push qword [rbp-160]
    push qword [rbp-120]
    call f_jsetf_customScale__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    push qword [rbp+32]
    call f_GD1Game0CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
    call f_StringMaker__new_0 ; jsig &gt;I
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L2
.L16:
    push qword [rbp-24]
    call f_jgetf_TitleGDGameLayerFactory__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    push qword [rbp-176]
    push qword [rbp+32]
    call f_GD1Game0CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TITLE_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_CommonSeps__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_UNDERSCORE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-168]
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-48]
    push qword [rbp-48]
    call f_GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS ; jsig &gt;I
    push rax
    call f_jm_create_6__hISODDO ; jsig IIIIIII&gt;I
    add rsp, 56
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    push qword [rbp-184]
    push qword [rbp-88]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L2
.L18:
    push qword [rbp+32]
    call f_GD1Game0CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L2
.L19:
    push qword [rbp+32]
    call f_GD1Game0CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TitleGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L2
.L20:
    push qword [rbp-184]
    push qword [rbp+32]
    call f_GD1Game0CreateInstance__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_updateGDObject_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L2
.L21:
    push qword [rbp-88]
    push qword [rbp-184]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    jmp .L2
.L22:
    push qword [rbp-96]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L7:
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
    je .L23
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+32]
    call f_GD1Game0CreateInstance__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD1Game0CreateInstance__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD1Game0CreateInstance__uget_commonStrings ; jsig I&gt;I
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
    jz .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L24:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L23:
    cmp qword [g_jexc], 0
    je .L25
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

</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>;layoutIndex=1
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD1Game1CreateInstance extends Object
; jfield GD1Game1CreateInstance logUtil commonStrings stringUtil nullUtil arrayUtil gdUtil gameGlobals globals gdObjectsFactory
; jreflect GD1Game1CreateInstance logUtil:20:LogUtil commonStrings:18:CommonStrings stringUtil:18:StringUtil nullUtil:18:NullUtil arrayUtil:18:ArrayUtil gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals globals:18:GD1SpecialAnimationGlobals gdObjectsFactory:18:GD1GDObjectsFactory
; jfref GD1Game1CreateInstance logUtil:LogUtil commonStrings:CommonStrings stringUtil:StringUtil nullUtil:NullUtil arrayUtil:ArrayUtil gdUtil:GDUtil gameGlobals:GDGameGlobals globals:GD1SpecialAnimationGlobals gdObjectsFactory:GD1GDObjectsFactory
section .data
g_GD1Game1CreateInstance__sinit: dq 0
g_GD1Game1CreateInstance__sv_instance: dq 0
section .text
f_GD1Game1CreateInstance__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD1Game1CreateInstance__clinit ; jsig &gt;I
    push qword [g_GD1Game1CreateInstance__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1Game1CreateInstance__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD1Game1CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD1Game1CreateInstance__sv_instance]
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
f_GD1Game1CreateInstance__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD1Game1CreateInstance__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD1Game1CreateInstance__sinit], 1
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
    lea rax, [g_GD1Game1CreateInstance__sv_instance]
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
f_GD1Game1CreateInstance__initFields: ; jsig I&gt;I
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
    call f_GD1Game1CreateInstance__uset_logUtil ; jsig II&gt;I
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
    call f_GD1Game1CreateInstance__uset_commonStrings ; jsig II&gt;I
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
    call f_GD1Game1CreateInstance__uset_stringUtil ; jsig II&gt;I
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
    call f_GD1Game1CreateInstance__uset_nullUtil ; jsig II&gt;I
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
    call f_GD1Game1CreateInstance__uset_arrayUtil ; jsig II&gt;I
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
    call f_GD1Game1CreateInstance__uset_gdUtil ; jsig II&gt;I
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
    call f_GD1Game1CreateInstance__uset_gameGlobals ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1Game1CreateInstance__uset_globals ; jsig II&gt;I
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
    call f_GD1GDObjectsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1Game1CreateInstance__uset_gdObjectsFactory ; jsig II&gt;I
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
f_GD1Game1CreateInstance__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD1Game1CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD1Game1CreateInstance__sget_instance ; jsig &gt;I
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
    call f_GD1Game1CreateInstance__new_0 ; jsig &gt;I
    push rax
    call f_GD1Game1CreateInstance__sset_instance ; jsig I&gt;I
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
    call f_GD1Game1CreateInstance__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD1Game1CreateInstance ; jsig I&gt;I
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
f_GD1Game1CreateInstance__init_0: ; jsig I&gt;I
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
    call f_GD1Game1CreateInstance__initFields ; jsig I&gt;I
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
f_GD1Game1CreateInstance__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD1Game1CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1Game1CreateInstance
    push jsize_GD1Game1CreateInstance
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD1Game1CreateInstance__init_0 ; jsig I&gt;I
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
f_GD1Game1CreateInstance__m_init_2__pOO__xGD1SpecialAnimationImageResources_GD1SpecialAnimationGDResources: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 184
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
    call f_GD1LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD1LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    mov rax, 1
    mov [rbp-56], rax
    call f_GDConfig__s_getInstance_0 ; jsig &gt;I
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    call f_jm_getGameScale_3__hDDD__xfloat_float_float ; jsig IIII&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>    add rsp, 32
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    mov rax, [rbp-48]
    mov [rbp-72], rax
    call f_ABToGBUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    push qword [rbp-80]
    call f_jgetf_allBinaryGameLayerManager ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-96], rax
    push qword [rbp-16]
    call f_jgetf_Instruction2Rectangle__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationImageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    push qword [rbp-16]
    call f_jgetf_Instruction2Rectangle__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationImageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    jmp .L2
.L9:
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-120], rax
    mov rax, 313
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-128], rax
    mov rax, 122
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-136], rax
    push qword [rbp-128]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-136]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GD1Game1CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD1Game1CreateInstance__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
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
    jz .L10
    push qword [rbp+32]
    call f_GD1Game1CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jm_ensureCapacity_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L2
.L11:
    jmp .L12
.L10:
    cmp qword [g_jexc], 0
    je .L13
    jmp .L2
.L13:
.L12:
    push qword [rbp+32]
    call f_GD1Game1CreateInstance__uget_gdObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2GDObjectFactory__of_org_dallbinary_dgame_dcanvas_dGD1GDObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push qword [rbp-112]
    push qword [rbp+32]
    call f_GD1Game1CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION2_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_3__hIIS__xint_int_String ; jsig IIII&gt;I
    add rsp, 32
    push rax
    call f_jcast_Instruction2 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    push qword [rbp-160]
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-144]
    push qword [rbp-152]
    push 202
    call f_jm_set_4__hSIII__xString_int_int_int ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
    push qword [rbp-160]
    push qword [rbp-120]
    call f_jsetf_customScale__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L2
.L16:
    push qword [rbp+32]
    call f_GD1Game1CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    call f_StringMaker__new_0 ; jsig &gt;I
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L2
.L18:
    push qword [rbp-24]
    call f_jgetf_Instruction2GDGameLayerFactory__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    push qword [rbp-176]
    push qword [rbp+32]
    call f_GD1Game1CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION2_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_CommonSeps__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_UNDERSCORE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-168]
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-48]
    push qword [rbp-48]
    call f_GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS ; jsig &gt;I
    push rax
    call f_jm_create_6__hISODDO ; jsig IIIIIII&gt;I
    add rsp, 56
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L2
.L19:
    push qword [rbp-184]
    push qword [rbp-88]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L2
.L20:
    push qword [rbp+32]
    call f_GD1Game1CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L2
.L21:
    push qword [rbp+32]
    call f_GD1Game1CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction2GDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    jmp .L2
.L22:
    push qword [rbp-184]
    push qword [rbp+32]
    call f_GD1Game1CreateInstance__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_updateGDObject_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    jmp .L2
.L23:
    push qword [rbp-88]
    push qword [rbp-184]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L24
    jmp .L2
.L24:
    push qword [rbp-96]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L7:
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
    je .L25
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L25
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+32]
    call f_GD1Game1CreateInstance__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD1Game1CreateInstance__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD1Game1CreateInstance__uget_commonStrings ; jsig I&gt;I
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
    jz .L26
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L26:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L25:
    cmp qword [g_jexc], 0
    je .L27
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>    push qword [rbp-8]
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

</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>;layoutIndex=1
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD1Game2CreateInstance extends Object
; jfield GD1Game2CreateInstance logUtil commonStrings stringUtil nullUtil arrayUtil gdUtil gameGlobals globals gdObjectsFactory
; jreflect GD1Game2CreateInstance logUtil:20:LogUtil commonStrings:18:CommonStrings stringUtil:18:StringUtil nullUtil:18:NullUtil arrayUtil:18:ArrayUtil gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals globals:18:GD1SpecialAnimationGlobals gdObjectsFactory:18:GD1GDObjectsFactory
; jfref GD1Game2CreateInstance logUtil:LogUtil commonStrings:CommonStrings stringUtil:StringUtil nullUtil:NullUtil arrayUtil:ArrayUtil gdUtil:GDUtil gameGlobals:GDGameGlobals globals:GD1SpecialAnimationGlobals gdObjectsFactory:GD1GDObjectsFactory
section .data
g_GD1Game2CreateInstance__sinit: dq 0
g_GD1Game2CreateInstance__sv_instance: dq 0
section .text
f_GD1Game2CreateInstance__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD1Game2CreateInstance__clinit ; jsig &gt;I
    push qword [g_GD1Game2CreateInstance__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1Game2CreateInstance__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD1Game2CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD1Game2CreateInstance__sv_instance]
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
f_GD1Game2CreateInstance__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD1Game2CreateInstance__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD1Game2CreateInstance__sinit], 1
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
    lea rax, [g_GD1Game2CreateInstance__sv_instance]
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
f_GD1Game2CreateInstance__initFields: ; jsig I&gt;I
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
    call f_GD1Game2CreateInstance__uset_logUtil ; jsig II&gt;I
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
    call f_GD1Game2CreateInstance__uset_commonStrings ; jsig II&gt;I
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
    call f_GD1Game2CreateInstance__uset_stringUtil ; jsig II&gt;I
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
    call f_GD1Game2CreateInstance__uset_nullUtil ; jsig II&gt;I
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
    call f_GD1Game2CreateInstance__uset_arrayUtil ; jsig II&gt;I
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
    call f_GD1Game2CreateInstance__uset_gdUtil ; jsig II&gt;I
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
    call f_GD1Game2CreateInstance__uset_gameGlobals ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1Game2CreateInstance__uset_globals ; jsig II&gt;I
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
    call f_GD1GDObjectsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1Game2CreateInstance__uset_gdObjectsFactory ; jsig II&gt;I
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
f_GD1Game2CreateInstance__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD1Game2CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD1Game2CreateInstance__sget_instance ; jsig &gt;I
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
    call f_GD1Game2CreateInstance__new_0 ; jsig &gt;I
    push rax
    call f_GD1Game2CreateInstance__sset_instance ; jsig I&gt;I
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
    call f_GD1Game2CreateInstance__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD1Game2CreateInstance ; jsig I&gt;I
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
f_GD1Game2CreateInstance__init_0: ; jsig I&gt;I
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
    call f_GD1Game2CreateInstance__initFields ; jsig I&gt;I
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
f_GD1Game2CreateInstance__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD1Game2CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1Game2CreateInstance
    push jsize_GD1Game2CreateInstance
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD1Game2CreateInstance__init_0 ; jsig I&gt;I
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
f_GD1Game2CreateInstance__m_init_2__pOO__xGD1SpecialAnimationImageResources_GD1SpecialAnimationGDResources: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 184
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
    call f_GD1LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD1LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    mov rax, 1
    mov [rbp-56], rax
    call f_GDConfig__s_getInstance_0 ; jsig &gt;I
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    call f_jm_getGameScale_3__hDDD__xfloat_float_float ; jsig IIII&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>    add rsp, 32
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    mov rax, [rbp-48]
    mov [rbp-72], rax
    call f_ABToGBUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    push qword [rbp-80]
    call f_jgetf_allBinaryGameLayerManager ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-96], rax
    mov rax, 1077
    mov [rbp-104], rax
    mov rax, 557
    mov [rbp-112], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-120], rax
    mov rax, -15
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-128], rax
    mov rax, -14
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-136], rax
    push qword [rbp-128]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-136]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GD1Game2CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD1Game2CreateInstance__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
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
    jz .L8
    push qword [rbp+32]
    call f_GD1Game2CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jm_ensureCapacity_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    jmp .L2
.L9:
    jmp .L10
.L8:
    cmp qword [g_jexc], 0
    je .L11
    jmp .L2
.L11:
.L10:
    push qword [rbp+32]
    call f_GD1Game2CreateInstance__uget_gdObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDObjectFactory__of_org_dallbinary_dgame_dcanvas_dGD1GDObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push qword [rbp-112]
    push qword [rbp+32]
    call f_GD1Game2CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_3__hIIS__xint_int_String ; jsig IIII&gt;I
    add rsp, 32
    push rax
    call f_jcast_GD1GDObjectsFactory_Background ; jsig I&gt;I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L2
.L12:
    push qword [rbp-160]
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-144]
    push qword [rbp-152]
    push 197
    call f_jm_set_4__hSIII__xString_int_int_int ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L2
.L13:
    push qword [rbp-160]
    push qword [rbp-120]
    call f_jsetf_customScale__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    push qword [rbp+32]
    call f_GD1Game2CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
    call f_StringMaker__new_0 ; jsig &gt;I
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L2
.L16:
    push qword [rbp-24]
    call f_jgetf_BackgroundGDGameLayerFactory__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    push qword [rbp-176]
    push qword [rbp+32]
    call f_GD1Game2CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BACKGROUND_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_CommonSeps__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_UNDERSCORE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-168]
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-48]
    push qword [rbp-48]
    call f_GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS ; jsig &gt;I
    push rax
    call f_jm_create_6__hISODDO ; jsig IIIIIII&gt;I
    add rsp, 56
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    push qword [rbp-184]
    push qword [rbp-88]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L2
.L18:
    push qword [rbp+32]
    call f_GD1Game2CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L2
.L19:
    push qword [rbp+32]
    call f_GD1Game2CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_BackgroundGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L2
.L20:
    push qword [rbp-184]
    push qword [rbp+32]
    call f_GD1Game2CreateInstance__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_updateGDObject_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L2
.L21:
    push qword [rbp-88]
    push qword [rbp-184]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    jmp .L2
.L22:
    push qword [rbp-96]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L7:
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
    je .L23
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+32]
    call f_GD1Game2CreateInstance__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD1Game2CreateInstance__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD1Game2CreateInstance__uget_commonStrings ; jsig I&gt;I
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
    jz .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L24:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L23:
    cmp qword [g_jexc], 0
    je .L25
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

</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>;layoutIndex=1
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD1Game3CreateInstance extends Object
; jfield GD1Game3CreateInstance logUtil commonStrings stringUtil nullUtil arrayUtil gdUtil gameGlobals globals gdObjectsFactory
; jreflect GD1Game3CreateInstance logUtil:20:LogUtil commonStrings:18:CommonStrings stringUtil:18:StringUtil nullUtil:18:NullUtil arrayUtil:18:ArrayUtil gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals globals:18:GD1SpecialAnimationGlobals gdObjectsFactory:18:GD1GDObjectsFactory
; jfref GD1Game3CreateInstance logUtil:LogUtil commonStrings:CommonStrings stringUtil:StringUtil nullUtil:NullUtil arrayUtil:ArrayUtil gdUtil:GDUtil gameGlobals:GDGameGlobals globals:GD1SpecialAnimationGlobals gdObjectsFactory:GD1GDObjectsFactory
section .data
g_GD1Game3CreateInstance__sinit: dq 0
g_GD1Game3CreateInstance__sv_instance: dq 0
section .text
f_GD1Game3CreateInstance__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD1Game3CreateInstance__clinit ; jsig &gt;I
    push qword [g_GD1Game3CreateInstance__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1Game3CreateInstance__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD1Game3CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD1Game3CreateInstance__sv_instance]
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
f_GD1Game3CreateInstance__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD1Game3CreateInstance__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD1Game3CreateInstance__sinit], 1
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
    lea rax, [g_GD1Game3CreateInstance__sv_instance]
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
f_GD1Game3CreateInstance__initFields: ; jsig I&gt;I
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
    call f_GD1Game3CreateInstance__uset_logUtil ; jsig II&gt;I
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
    call f_GD1Game3CreateInstance__uset_commonStrings ; jsig II&gt;I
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
    call f_GD1Game3CreateInstance__uset_stringUtil ; jsig II&gt;I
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
    call f_GD1Game3CreateInstance__uset_nullUtil ; jsig II&gt;I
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
    call f_GD1Game3CreateInstance__uset_arrayUtil ; jsig II&gt;I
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
    call f_GD1Game3CreateInstance__uset_gdUtil ; jsig II&gt;I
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
    call f_GD1Game3CreateInstance__uset_gameGlobals ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1Game3CreateInstance__uset_globals ; jsig II&gt;I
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
    call f_GD1GDObjectsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1Game3CreateInstance__uset_gdObjectsFactory ; jsig II&gt;I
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
f_GD1Game3CreateInstance__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD1Game3CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD1Game3CreateInstance__sget_instance ; jsig &gt;I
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
    call f_GD1Game3CreateInstance__new_0 ; jsig &gt;I
    push rax
    call f_GD1Game3CreateInstance__sset_instance ; jsig I&gt;I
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
    call f_GD1Game3CreateInstance__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD1Game3CreateInstance ; jsig I&gt;I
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
f_GD1Game3CreateInstance__init_0: ; jsig I&gt;I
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
    call f_GD1Game3CreateInstance__initFields ; jsig I&gt;I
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
f_GD1Game3CreateInstance__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD1Game3CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1Game3CreateInstance
    push jsize_GD1Game3CreateInstance
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD1Game3CreateInstance__init_0 ; jsig I&gt;I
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
f_GD1Game3CreateInstance__m_init_2__pOO__xGD1SpecialAnimationImageResources_GD1SpecialAnimationGDResources: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 184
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
    call f_GD1LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD1LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    mov rax, 1
    mov [rbp-56], rax
    call f_GDConfig__s_getInstance_0 ; jsig &gt;I
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    call f_jm_getGameScale_3__hDDD__xfloat_float_float ; jsig IIII&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment26">
<xsl:text>    add rsp, 32
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    mov rax, [rbp-48]
    mov [rbp-72], rax
    call f_ABToGBUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    push qword [rbp-80]
    call f_jgetf_allBinaryGameLayerManager ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-96], rax
    push qword [rbp-16]
    call f_jgetf_Instruction1Rectangle__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationImageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    push qword [rbp-16]
    call f_jgetf_Instruction1Rectangle__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationImageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    jmp .L2
.L9:
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-120], rax
    mov rax, 255
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-128], rax
    mov rax, 186
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-136], rax
    push qword [rbp-128]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-136]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GD1Game3CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD1Game3CreateInstance__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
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
    jz .L10
    push qword [rbp+32]
    call f_GD1Game3CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jm_ensureCapacity_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L2
.L11:
    jmp .L12
.L10:
    cmp qword [g_jexc], 0
    je .L13
    jmp .L2
.L13:
.L12:
    push qword [rbp+32]
    call f_GD1Game3CreateInstance__uget_gdObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1GDObjectFactory__of_org_dallbinary_dgame_dcanvas_dGD1GDObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push qword [rbp-112]
    push qword [rbp+32]
    call f_GD1Game3CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION1_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_3__hIIS__xint_int_String ; jsig IIII&gt;I
    add rsp, 32
    push rax
    call f_jcast_Instruction1 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    push qword [rbp-160]
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-144]
    push qword [rbp-152]
    push 204
    call f_jm_set_4__hSIII__xString_int_int_int ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
    push qword [rbp-160]
    push qword [rbp-120]
    call f_jsetf_customScale__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L2
.L16:
    push qword [rbp+32]
    call f_GD1Game3CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    call f_StringMaker__new_0 ; jsig &gt;I
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L2
.L18:
    push qword [rbp-24]
    call f_jgetf_Instruction1GDGameLayerFactory__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    push qword [rbp-176]
    push qword [rbp+32]
    call f_GD1Game3CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION1_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_CommonSeps__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_UNDERSCORE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-168]
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-48]
    push qword [rbp-48]
    call f_GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS ; jsig &gt;I
    push rax
    call f_jm_create_6__hISODDO ; jsig IIIIIII&gt;I
    add rsp, 56
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L2
.L19:
    push qword [rbp-184]
    push qword [rbp-88]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L2
.L20:
    push qword [rbp+32]
    call f_GD1Game3CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1GDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L2
.L21:
    push qword [rbp+32]
    call f_GD1Game3CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1GDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    jmp .L2
.L22:
    push qword [rbp-184]
    push qword [rbp+32]
    call f_GD1Game3CreateInstance__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_updateGDObject_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    jmp .L2
.L23:
    push qword [rbp-88]
    push qword [rbp-184]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L24
    jmp .L2
.L24:
    push qword [rbp-96]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L7:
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
    je .L25
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L25
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+32]
    call f_GD1Game3CreateInstance__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD1Game3CreateInstance__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD1Game3CreateInstance__uget_commonStrings ; jsig I&gt;I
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
    jz .L26
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L26:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L25:
    cmp qword [g_jexc], 0
    je .L27
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>    push qword [rbp-8]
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

</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>;layoutIndex=1
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD1Game4CreateInstance extends Object
; jfield GD1Game4CreateInstance logUtil commonStrings stringUtil nullUtil arrayUtil gdUtil gameGlobals globals gdObjectsFactory
; jreflect GD1Game4CreateInstance logUtil:20:LogUtil commonStrings:18:CommonStrings stringUtil:18:StringUtil nullUtil:18:NullUtil arrayUtil:18:ArrayUtil gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals globals:18:GD1SpecialAnimationGlobals gdObjectsFactory:18:GD1GDObjectsFactory
; jfref GD1Game4CreateInstance logUtil:LogUtil commonStrings:CommonStrings stringUtil:StringUtil nullUtil:NullUtil arrayUtil:ArrayUtil gdUtil:GDUtil gameGlobals:GDGameGlobals globals:GD1SpecialAnimationGlobals gdObjectsFactory:GD1GDObjectsFactory
section .data
g_GD1Game4CreateInstance__sinit: dq 0
g_GD1Game4CreateInstance__sv_instance: dq 0
section .text
f_GD1Game4CreateInstance__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD1Game4CreateInstance__clinit ; jsig &gt;I
    push qword [g_GD1Game4CreateInstance__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1Game4CreateInstance__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD1Game4CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD1Game4CreateInstance__sv_instance]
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
f_GD1Game4CreateInstance__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD1Game4CreateInstance__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD1Game4CreateInstance__sinit], 1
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
    lea rax, [g_GD1Game4CreateInstance__sv_instance]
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
f_GD1Game4CreateInstance__initFields: ; jsig I&gt;I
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
    call f_GD1Game4CreateInstance__uset_logUtil ; jsig II&gt;I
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
    call f_GD1Game4CreateInstance__uset_commonStrings ; jsig II&gt;I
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
    call f_GD1Game4CreateInstance__uset_stringUtil ; jsig II&gt;I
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
    call f_GD1Game4CreateInstance__uset_nullUtil ; jsig II&gt;I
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
    call f_GD1Game4CreateInstance__uset_arrayUtil ; jsig II&gt;I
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
    call f_GD1Game4CreateInstance__uset_gdUtil ; jsig II&gt;I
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
    call f_GD1Game4CreateInstance__uset_gameGlobals ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1Game4CreateInstance__uset_globals ; jsig II&gt;I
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
    call f_GD1GDObjectsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1Game4CreateInstance__uset_gdObjectsFactory ; jsig II&gt;I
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
f_GD1Game4CreateInstance__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD1Game4CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD1Game4CreateInstance__sget_instance ; jsig &gt;I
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
    call f_GD1Game4CreateInstance__new_0 ; jsig &gt;I
    push rax
    call f_GD1Game4CreateInstance__sset_instance ; jsig I&gt;I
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
    call f_GD1Game4CreateInstance__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD1Game4CreateInstance ; jsig I&gt;I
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
f_GD1Game4CreateInstance__init_0: ; jsig I&gt;I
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
    call f_GD1Game4CreateInstance__initFields ; jsig I&gt;I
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
f_GD1Game4CreateInstance__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD1Game4CreateInstance__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1Game4CreateInstance
    push jsize_GD1Game4CreateInstance
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD1Game4CreateInstance__init_0 ; jsig I&gt;I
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
f_GD1Game4CreateInstance__m_init_2__pOO__xGD1SpecialAnimationImageResources_GD1SpecialAnimationGDResources: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 184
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
    call f_GD1LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD1LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    mov rax, 1
    mov [rbp-56], rax
    call f_GDConfig__s_getInstance_0 ; jsig &gt;I
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    mov rax, 4607182418800017408 ; 1.0
    push rax
    call f_jm_getGameScale_3__hDDD__xfloat_float_float ; jsig IIII&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment29">
<xsl:text>    add rsp, 32
    mov [rbp-64], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    mov rax, [rbp-48]
    mov [rbp-72], rax
    call f_ABToGBUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    push qword [rbp-80]
    call f_jgetf_allBinaryGameLayerManager ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-88]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-96], rax
    push qword [rbp-16]
    call f_jgetf_Instruction1bRectangle__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationImageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    push qword [rbp-16]
    call f_jgetf_Instruction1bRectangle__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationImageResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-112], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    jmp .L2
.L9:
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-120], rax
    mov rax, 379
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-128], rax
    mov rax, 237
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-72]
    movq xmm0, rax
    movq xmm1, rcx
    mulsd xmm0, xmm1
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov [rbp-136], rax
    push qword [rbp-128]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-144], rax
    push qword [rbp-136]
    call f_jr_d2i ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GD1Game4CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_objectArray__of_org_dallbinary_dutil_dBasicArrayList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD1Game4CreateInstance__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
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
    jz .L10
    push qword [rbp+32]
    call f_GD1Game4CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jm_ensureCapacity_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L2
.L11:
    jmp .L12
.L10:
    cmp qword [g_jexc], 0
    je .L13
    jmp .L2
.L13:
.L12:
    push qword [rbp+32]
    call f_GD1Game4CreateInstance__uget_gdObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bGDObjectFactory__of_org_dallbinary_dgame_dcanvas_dGD1GDObjectsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-104]
    push qword [rbp-112]
    push qword [rbp+32]
    call f_GD1Game4CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION1B_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_get_3__hIIS__xint_int_String ; jsig IIII&gt;I
    add rsp, 32
    push rax
    call f_jcast_Instruction1b ; jsig I&gt;I
    add rsp, 8
    mov [rbp-160], rax
    push qword [rbp-160]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    push qword [rbp-160]
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-144]
    push qword [rbp-152]
    push 205
    call f_jm_set_4__hSIII__xString_int_int_int ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
    push qword [rbp-160]
    push qword [rbp-120]
    call f_jsetf_customScale__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L2
.L16:
    push qword [rbp+32]
    call f_GD1Game4CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-168], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    call f_StringMaker__new_0 ; jsig &gt;I
    mov [rbp-176], rax
    push qword [rbp-176]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L2
.L18:
    push qword [rbp-24]
    call f_jgetf_Instruction1bGDGameLayerFactory__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGDResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    push qword [rbp-176]
    push qword [rbp+32]
    call f_GD1Game4CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_INSTRUCTION1B_OBJECT_NAME__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_CommonSeps__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_UNDERSCORE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-168]
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-160]
    push qword [rbp-48]
    push qword [rbp-48]
    call f_GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS ; jsig &gt;I
    push rax
    call f_jm_create_6__hISODDO ; jsig IIIIIII&gt;I
    add rsp, 56
    mov [rbp-184], rax
    push qword [rbp-184]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L2
.L19:
    push qword [rbp-184]
    push qword [rbp-88]
    call f_jm_setAllBinaryGameLayerManager_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L2
.L20:
    push qword [rbp+32]
    call f_GD1Game4CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L2
.L21:
    push qword [rbp+32]
    call f_GD1Game4CreateInstance__uget_globals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_Instruction1bGDInstanceGDGameLayerList__of_org_dallbinary_dgame_dcanvas_dGD1SpecialAnimationGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-184]
    call f_jm_add_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    jmp .L2
.L22:
    push qword [rbp-184]
    push qword [rbp+32]
    call f_GD1Game4CreateInstance__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_globalsGameTickTimeDelayHelper__of_org_dallbinary_dgame_dlayout_dGDUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_timeDelta ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_updateGDObject_1__hL__xlong ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    jmp .L2
.L23:
    push qword [rbp-88]
    push qword [rbp-184]
    call f_jm_insert_1__hO__xGDGameLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L24
    jmp .L2
.L24:
    push qword [rbp-96]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L7:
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
    je .L25
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L25
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+32]
    call f_GD1Game4CreateInstance__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GD1Game4CreateInstance__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GD1Game4CreateInstance__uget_commonStrings ; jsig I&gt;I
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
    jz .L26
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L26:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L25:
    cmp qword [g_jexc], 0
</xsl:text>
</xsl:template>

<xsl:template name="fragment30">
<xsl:text>    je .L27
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

</xsl:text>
</xsl:template>
</xsl:stylesheet>
