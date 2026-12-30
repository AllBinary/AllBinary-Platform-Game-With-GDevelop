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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomMaskCollidableBehavior</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>; Generated Code Do Not Modify
; jpackage org.allbinary.game.layer.special

; jclass GDCustomMaskCollidableBehavior extends CollidableBaseBehavior
; jfield GDCustomMaskCollidableBehavior stringUtil rectangleCollisionUtil conditionWIthGroupActions COLLISION_MASK_COLOR basicColorUtil
; jreflect GDCustomMaskCollidableBehavior stringUtil:18:StringUtil rectangleCollisionUtil:18:RectangleCollisionUtil conditionWIthGroupActions:17:GDConditionWithGroupActions COLLISION_MASK_COLOR:18:BasicColor basicColorUtil:20:BasicColorSetUtil
; jfref GDCustomMaskCollidableBehavior stringUtil:StringUtil rectangleCollisionUtil:RectangleCollisionUtil conditionWIthGroupActions:GDConditionWithGroupActions COLLISION_MASK_COLOR:BasicColor basicColorUtil:BasicColorSetUtil
section .data
g_GDCustomMaskCollidableBehavior__sinit: dq 0
section .text
f_GDCustomMaskCollidableBehavior__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDCustomMaskCollidableBehavior__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDCustomMaskCollidableBehavior__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_CollidableBaseBehavior__clinit ; jsig &gt;I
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
f_GDCustomMaskCollidableBehavior__initFields: ; jsig I&gt;I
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
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDCustomMaskCollidableBehavior__uset_stringUtil ; jsig II&gt;I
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
    call f_RectangleCollisionUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDCustomMaskCollidableBehavior__uset_rectangleCollisionUtil ; jsig II&gt;I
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
    call f_BasicColorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_YELLOW ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDCustomMaskCollidableBehavior__uset_COLLISION_MASK_COLOR ; jsig II&gt;I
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
    call f_BasicColorSetUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDCustomMaskCollidableBehavior__uset_basicColorUtil ; jsig II&gt;I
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
f_GDCustomMaskCollidableBehavior__init_2: ; jsig III&gt;I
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
    push qword [rbp+32]
    push qword [rbp-24]
    call f_CollidableBaseBehavior__init_1 ; jsig II&gt;I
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
    push qword [rbp+32]
    call f_GDCustomMaskCollidableBehavior__initFields ; jsig I&gt;I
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
    push qword [rbp+32]
    push qword [rbp-16]
    call f_GDCustomMaskCollidableBehavior__uset_conditionWIthGroupActions ; jsig II&gt;I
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
f_GDCustomMaskCollidableBehavior__new_2: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDCustomMaskCollidableBehavior__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GDCustomMaskCollidableBehavior
    push jsize_GDCustomMaskCollidableBehavior
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDCustomMaskCollidableBehavior__init_2 ; jsig III&gt;I
    add rsp, 24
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
f_GDCustomMaskCollidableBehavior__m_update_0: ; jsig I&gt;I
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
    call f_GDCustomMaskCollidableBehavior__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NOT_IMPLEMENTED ; jsig I&gt;I
    add rsp, 8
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
f_GDCustomMaskCollidableBehavior__m_isCollision_2__pOO__xCollidableCompositeLayer_CollidableCompositeLayer: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 152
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
    mov rax, [rbp-16]
    cmp rax, [rbp-24]
    jne .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    call f_GDGameGlobals__s_getInstance_0 ; jsig &gt;I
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
    push qword [rbp-24]
    call f_jcast_GDCustomGameLayer ; jsig I&gt;I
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
    push qword [rbp-16]
    call f_jcast_GDCustomGameLayer ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-48]
    call f_jm_getIndexedAnimationInterface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getFrame_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-56], rax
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
    push qword [rbp-48]
    call f_jgetf_rectangleArrayOfArrays__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    mov [rbp-64], rax
    push qword [rbp-64]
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
    push qword [rbp-64]
    call f_jm_getPoint_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp-16]
    call f_jm_getViewPosition_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp-80]
    call f_jm_getX_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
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
    push qword [rbp-80]
    call f_jm_getY_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-96], rax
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>.L10:
    push qword [rbp-40]
    call f_jm_getViewPosition_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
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
    push qword [rbp-104]
    call f_jm_getX_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-112], rax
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
    push qword [rbp-104]
    call f_jm_getY_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-120], rax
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
    push qword [rbp-40]
    call f_jm_hasCollisionMask_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L14
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-128], rax
    push qword [rbp-40]
    call f_jm_getIndexedAnimationInterface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getFrame_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-136], rax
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
    push qword [rbp-40]
    call f_jgetf_rectangleArrayOfArrays__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-136]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    mov [rbp-144], rax
    push qword [rbp-144]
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
    push qword [rbp-144]
    call f_jm_getPoint_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-152]
    call f_jr_lin ; jsig I&gt;I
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDCustomMaskCollidableBehavior__uget_rectangleCollisionUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    mov rax, [rbp-88]
    push rax
    push qword [rbp-72]
    call f_jm_getX_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-96]
    push rax
    push qword [rbp-72]
    call f_jm_getY_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-88]
    push rax
    push qword [rbp-72]
    call f_jm_getX_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-64]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-96]
    push rax
    push qword [rbp-72]
    call f_jm_getY_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-64]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-112]
    push rax
    push qword [rbp-152]
    call f_jm_getX_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-120]
    push rax
    push qword [rbp-152]
    call f_jm_getY_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-112]
    push rax
    push qword [rbp-152]
    call f_jm_getX_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-144]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-120]
    push rax
    push qword [rbp-152]
    call f_jm_getY_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-144]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_isCollision_8__hUUUUUUUU ; jsig IIIIIIIII&gt;I
    add rsp, 72
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L18
.L14:
    cmp qword [g_jexc], 0
    je .L19
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L20
.L19:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDCustomMaskCollidableBehavior__uget_rectangleCollisionUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    mov rax, [rbp-88]
    push rax
    push qword [rbp-72]
    call f_jm_getX_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-96]
    push rax
    push qword [rbp-72]
    call f_jm_getY_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-88]
    push rax
    push qword [rbp-72]
    call f_jm_getX_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-64]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-96]
    push rax
    push qword [rbp-72]
    call f_jm_getY_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-64]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-112]
    push qword [rbp-120]
    mov rax, [rbp-112]
    push rax
    push qword [rbp-40]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-120]
    push rax
    push qword [rbp-40]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_isCollision_8__hUUUUIIII ; jsig IIIIIIIII&gt;I
    add rsp, 72
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L20:
.L18:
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
f_GDCustomMaskCollidableBehavior__m_isCollision2_2__pOO__xCollidableCompositeLayer_CollidableCompositeLayer: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 152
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
    mov rax, [rbp-16]
    cmp rax, [rbp-24]
    jne .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-24]
    call f_jcast_GDCustomGameLayer ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jm_getCollidableInferface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jcast_GDCustomCollidableBehavior ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_conditionWIthGroupActions__of_org_dallbinary_dgame_dlayer_dspecial_dGDCustomCollidableBehavior ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_groupWithActionsList__of_org_dallbinary_dgame_dlayer_dspecial_dGDConditionWithGroupActions ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jm_getGroupInterface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-24]
    call f_jm_getGroupInterface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    mov rcx, rax
    pop rax
    cmp rax, rcx
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L4
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-16]
    call f_jcast_GDCustomGameLayer ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp-48]
    call f_jm_getIndexedAnimationInterface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getFrame_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-56], rax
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
    push qword [rbp-48]
    call f_jgetf_rectangleArrayOfArrays__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    mov [rbp-64], rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    push qword [rbp-64]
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
    push qword [rbp-64]
    call f_jm_getPoint_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp-16]
    call f_jm_getViewPosition_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp-80]
    call f_jm_getX_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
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
    push qword [rbp-80]
    call f_jm_getY_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-96], rax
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
    push qword [rbp-32]
    call f_jm_getViewPosition_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-104], rax
    push qword [rbp-104]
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
    push qword [rbp-104]
    call f_jm_getX_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-112], rax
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
    push qword [rbp-104]
    call f_jm_getY_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-120], rax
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
    push qword [rbp-32]
    call f_jm_hasCollisionMask_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L15
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-128], rax
    push qword [rbp-32]
    call f_jm_getIndexedAnimationInterface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getFrame_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-136], rax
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
    push qword [rbp-32]
    call f_jgetf_rectangleArrayOfArrays__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-136]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    mov [rbp-144], rax
    push qword [rbp-144]
    call f_jr_lin ; jsig I&gt;I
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
    push qword [rbp-144]
    call f_jm_getPoint_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-152], rax
    push qword [rbp-152]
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
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDCustomMaskCollidableBehavior__uget_rectangleCollisionUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    mov rax, [rbp-88]
    push rax
    push qword [rbp-72]
    call f_jm_getX_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-96]
    push rax
    push qword [rbp-72]
    call f_jm_getY_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-88]
    push rax
    push qword [rbp-72]
    call f_jm_getX_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-64]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-96]
    push rax
    push qword [rbp-72]
    call f_jm_getY_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-64]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-112]
    push rax
    push qword [rbp-152]
    call f_jm_getX_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-120]
    push rax
    push qword [rbp-152]
    call f_jm_getY_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-112]
    push rax
    push qword [rbp-152]
    call f_jm_getX_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-144]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-120]
    push rax
    push qword [rbp-152]
    call f_jm_getY_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-144]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_isCollision_8__hUUUUUUUU ; jsig IIIIIIIII&gt;I
    add rsp, 72
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L19
.L15:
    cmp qword [g_jexc], 0
    je .L20
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L21
.L20:
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDCustomMaskCollidableBehavior__uget_rectangleCollisionUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    mov rax, [rbp-88]
    push rax
    push qword [rbp-72]
    call f_jm_getX_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-96]
    push rax
    push qword [rbp-72]
    call f_jm_getY_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-88]
    push rax
    push qword [rbp-72]
    call f_jm_getX_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-64]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-96]
    push rax
    push qword [rbp-72]
    call f_jm_getY_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-64]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-112]
    push qword [rbp-120]
    mov rax, [rbp-112]
    push rax
    push qword [rbp-32]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-120]
    push rax
    push qword [rbp-32]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_isCollision_8__hUUUUIIII ; jsig IIIIIIIII&gt;I
    add rsp, 72
    push rax
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L21:
.L19:
    push qword [rbp-40]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L22
.L4:
    cmp qword [g_jexc], 0
    je .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L23:
.L22:
    jmp .L24
.L3:
    cmp qword [g_jexc], 0
    je .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L26
.L25:
.L26:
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
f_GDCustomMaskCollidableBehavior__m_collide_2__pOO__xCollidableCompositeLayer_CollidableCompositeLayer: ; jsig III&gt;I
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
    mov rax, [rbp+24]
    mov [rbp-16], rax
    mov rax, [rbp+16]
    mov [rbp-24], rax
    push qword [rbp-8]
    push qword [rbp-24]
    call f_jcast_CollidableDestroyableDamageableLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isDestroyed_0 ; jsig I&gt;I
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
    push qword [rbp-8]
    push qword [rbp-16]
    call f_jcast_CollidableDestroyableDamageableLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isDestroyed_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L5
.L4:
    cmp qword [g_jexc], 0
    je .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L6:
.L5:
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    push qword [rbp+32]
    call f_GDCustomMaskCollidableBehavior__uget_conditionWIthGroupActions ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_groupWithActionsList__of_org_dallbinary_dgame_dlayer_dspecial_dGDConditionWithGroupActions ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_size_0 ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    setg al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L7
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    push qword [rbp-24]
    call f_jm_getGroupInterface_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp-40]
    call f_jr_alen ; jsig I&gt;I
    add rsp, 8
    mov [rbp-48], rax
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
    xor eax, eax
    mov [rbp-56], rax
    xor eax, eax
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    mov [rbp-72], rax
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-80], rax
    xor eax, eax
    mov [rbp-88], rax
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-96], rax
    mov rax, 1
    mov [rbp-104], rax
.L10:
    push qword [rbp-96]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [rbp-104], 0
    jnz .L12
    mov rax, [rbp-88]
    add rax, 1
    movsxd rax, eax
    mov [rbp-88], rax
.L12:
    mov qword [rbp-104], 0
    mov rax, [rbp-88]
    cmp rax, [rbp-48]
    jl .L13
    jmp .L11
.L13:
    lea rax, [rbp-56]
    push rax
    push qword [rbp+32]
    call f_GDCustomMaskCollidableBehavior__uget_conditionWIthGroupActions ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_groupWithActionsList__of_org_dallbinary_dgame_dlayer_dspecial_dGDConditionWithGroupActions ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    push qword [rbp-88]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_indexOf_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jasg ; jsig II&gt;I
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
    cmp qword [rbp-56], 0
    jl .L15
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-112], rax
    push qword [rbp-72]
    lea rax, [rbp-64]
    push rax
    push qword [rbp+32]
    call f_GDCustomMaskCollidableBehavior__uget_conditionWIthGroupActions ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_actionForGroupsList__of_org_dallbinary_dgame_dlayer_dspecial_dGDConditionWithGroupActions ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_get_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jcast_GDNode ; jsig I&gt;I
    add rsp, 8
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
    call f_RuntimeException__new_0 ; jsig &gt;I
    push rax
    call f_jthrow ; jsig I&gt;I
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
.L17:
    call f_TempGameLayerUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-120], rax
    push qword [rbp-120]
    call f_jr_lin ; jsig I&gt;I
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
    push qword [rbp-120]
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
    push qword [rbp-120]
    call f_jgetf_gameLayerArray__of_org_dallbinary_dgame_dlayer_dspecial_dTempGameLayerUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    push qword [rbp-16]
    call f_jr_aset ; jsig III&gt;I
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
    push qword [rbp-120]
    call f_jgetf_gameLayerArray__of_org_dallbinary_dgame_dlayer_dspecial_dTempGameLayerUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    push qword [rbp-24]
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
    push qword [rbp-120]
    call f_jm_clear2_0 ; jsig I&gt;I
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
    push qword [rbp-112]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L15:
    jmp .L10
.L11:
    push qword [rbp-80]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L24
.L7:
    cmp qword [g_jexc], 0
    je .L25
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L26
.L25:
.L26:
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
; jstr 156c905bd3ffc8ce802d 14 78 111 32 76 111 110 103 101 114 32 85 115 101 100
f_GDCustomMaskCollidableBehavior__m_isCollisionInterface_2__pOO__xCollidableCompositeLayer_CollidableInterfaceCompositeInterface: ; jsig III&gt;I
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
    lea rax, [jlso_156c905bd3ffc8ce802d]
    shr rax, 3
    push rax
    push qword [rbp+32]
    call f_ForcedLogUtil__s_log_2__hSO ; jsig II&gt;I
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
; jstr 156c905bd3ffc8ce802d 14 78 111 32 76 111 110 103 101 114 32 85 115 101 100
f_GDCustomMaskCollidableBehavior__m_collideInterface_2__pOO__xCollidableCompositeLayer_CollidableInterfaceCompositeInterface: ; jsig III&gt;I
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
    lea rax, [jlso_156c905bd3ffc8ce802d]
    shr rax, 3
    push rax
    push qword [rbp+32]
    call f_ForcedLogUtil__s_log_2__hSO ; jsig II&gt;I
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
f_GDCustomMaskCollidableBehavior__m_paint_2__pOO__xCollidableCompositeLayer_Graphics: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 96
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
    push qword [rbp-16]
    call f_jcast_GDCustomGameLayer ; jsig I&gt;I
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
    jmp .L2
.L3:
    push qword [rbp-48]
    call f_jm_getIndexedAnimationInterface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getFrame_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-56], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    push qword [rbp-48]
    call f_jgetf_rectangleArrayOfArrays__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jgetf_gdObject__of_org_dallbinary_dgame_dlayer_dGDGameLayer ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_animation__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-56]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    push qword [rbp-64]
    call f_jm_getPoint_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-72], rax
    push qword [rbp-72]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    push qword [rbp-16]
    call f_jm_getViewPosition_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-80], rax
    push qword [rbp-80]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L2
.L7:
    push qword [rbp-80]
    call f_jm_getX_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-88], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    push qword [rbp-80]
    call f_jm_getY_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-96], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    jz .L9
    jmp .L2
.L9:
    push qword [rbp+32]
    call f_GDCustomMaskCollidableBehavior__uget_basicColorUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push qword [rbp+32]
    call f_GDCustomMaskCollidableBehavior__uget_COLLISION_MASK_COLOR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setBasicColorP_2__hOO__xGraphics_BasicColor ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    jmp .L2
.L10:
    push qword [rbp-24]
    mov rax, [rbp-88]
    push rax
    push qword [rbp-72]
    call f_jm_getX_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    mov rax, [rbp-96]
    push rax
    push qword [rbp-72]
    call f_jm_getY_0 ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    add rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp-64]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_drawRect_4__hIIII__xint_int_int_int ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L2
.L11:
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
    je .L12
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+32]
    call f_GDCustomMaskCollidableBehavior__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDCustomMaskCollidableBehavior__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_strOf ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getName_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_concat ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp+32]
    push qword [rbp+32]
    call f_GDCustomMaskCollidableBehavior__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_put_4__hSOUO ; jsig IIIII&gt;I
    add rsp, 40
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
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L12:
    cmp qword [g_jexc], 0
    je .L14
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
; jstr c41912f75657b27133f2 4 32 33 61 32
f_GDCustomMaskCollidableBehavior__m_toString_3__pOOO__xCollidableCompositeLayer_CollidableCompositeLayer_StringMaker: ; jsig IIII&gt;I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp-16]
    call f_jm_getGroupInterface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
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
    xor eax, eax
    mov [rbp-48], rax
    mov rax, 1
    mov [rbp-56], rax
.L2:
    cmp qword [rbp-56], 0
    jnz .L4
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    mov [rbp-48], rax
.L4:
    mov qword [rbp-56], 0
    mov rax, [rbp-48]
    cmp rax, [rbp-40]
    jl .L5
    jmp .L3
.L5:
    push qword [rbp-32]
    push qword [rbp+40]
    call f_GDCustomMaskCollidableBehavior__uget_stringUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getGroupInterface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_1__hU ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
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
    jmp .L2
.L3:
    push qword [rbp-32]
    lea rax, [jlso_c41912f75657b27133f2]
    shr rax, 3
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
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
    lea rax, [rbp-40]
    push rax
    push qword [rbp-24]
    call f_jm_getGroupInterface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jasg ; jsig II&gt;I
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
    mov [rbp-48], rax
    mov rax, 1
    mov [rbp-56], rax
.L9:
    cmp qword [rbp-56], 0
    jnz .L11
    mov rax, [rbp-48]
    add rax, 1
    movsxd rax, eax
    mov [rbp-48], rax
.L11:
    mov qword [rbp-56], 0
    mov rax, [rbp-48]
    cmp rax, [rbp-40]
    jl .L12
    jmp .L10
.L12:
    push qword [rbp-32]
    push qword [rbp+40]
    call f_GDCustomMaskCollidableBehavior__uget_stringUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_getGroupInterface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_1__hU ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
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
    jmp .L9
.L10:
    push qword [rbp-8]
    push qword [rbp-32]
    call f_jm_toString_0 ; jsig I&gt;I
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
