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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayerFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>; Generated Code Do Not Modify
; jpackage org.allbinary.game.layer

; jclass GDCustomGameLayerFactory extends GDGameLayerFactory
; jfield GDCustomGameLayerFactory primitiveDrawingAnimationFactory width height
; jreflect GDCustomGameLayerFactory primitiveDrawingAnimationFactory:18:AnimationInterfaceFactoryInterface width:18:int height:18:int
; jprim GDCustomGameLayerFactory width height
; jfref GDCustomGameLayerFactory primitiveDrawingAnimationFactory:AnimationInterfaceFactoryInterface
section .data
g_GDCustomGameLayerFactory__sinit: dq 0
section .text
f_GDCustomGameLayerFactory__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDCustomGameLayerFactory__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDCustomGameLayerFactory__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_GDGameLayerFactory__clinit ; jsig &gt;I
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
f_GDCustomGameLayerFactory__initFields: ; jsig I&gt;I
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
f_GDCustomGameLayerFactory__init_10: ; jsig IIIIIIIIIII&gt;I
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
    mov rax, [rbp+88]
    mov [rbp-16], rax
    mov rax, [rbp+80]
    mov [rbp-24], rax
    mov rax, [rbp+72]
    mov [rbp-32], rax
    mov rax, [rbp+64]
    mov [rbp-40], rax
    mov rax, [rbp+56]
    mov [rbp-48], rax
    mov rax, [rbp+48]
    mov [rbp-56], rax
    mov rax, [rbp+40]
    mov [rbp-64], rax
    mov rax, [rbp+32]
    mov [rbp-72], rax
    mov rax, [rbp+24]
    mov [rbp-80], rax
    mov rax, [rbp+16]
    mov [rbp-88], rax
    push qword [rbp+96]
    push qword [rbp-24]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    push qword [rbp-56]
    push qword [rbp-64]
    push qword [rbp-72]
    push qword [rbp-80]
    push qword [rbp-88]
    push 1
    call f_GDGameLayerFactory__init_10 ; jsig IIIIIIIIIII&gt;I
    add rsp, 88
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
    push qword [rbp+96]
    call f_GDCustomGameLayerFactory__initFields ; jsig I&gt;I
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
    push qword [rbp+96]
    push qword [rbp-16]
    call f_GDCustomGameLayerFactory__uset_primitiveDrawingAnimationFactory ; jsig II&gt;I
    add rsp, 16
    push qword [rbp+96]
    push qword [rbp-72]
    call f_jm_getWidth_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDCustomGameLayerFactory__uset_width ; jsig II&gt;I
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
    push qword [rbp+96]
    push qword [rbp-72]
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDCustomGameLayerFactory__uset_height ; jsig II&gt;I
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
f_GDCustomGameLayerFactory__new_10: ; jsig IIIIIIIIII&gt;I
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
    push jcid_GDCustomGameLayerFactory
    push jsize_GDCustomGameLayerFactory
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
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
; jstr 8e1aafd1b09b11886b7c 17 32 48 71 68 79 98 106 101 99 116 32 110 97 109 101 58 32
; jstr 8fb9dd60997045f7a940 47 32 97 110 105 109 97 116 105 111 110 73 110 116 101 114 102 97 99 101 70 97 99 116 111 114 121 73 110 116 101 114 102 97 99 101 65 114 114 97 121 32 115 105 122 101 58 32
; jstr 60e1ae497bf08cec1f22 45 32 97 110 105 109 97 116 105 111 110 73 110 116 101 114 102 97 99 101 70 97 99 116 111 114 121 73 110 116 101 114 102 97 99 101 65 114 114 97 121 91 48 93 58 32
; jstr 5063fe67fa58a8c706bd 6 99 114 101 97 116 101
f_GDCustomGameLayerFactory__m_create_6__pISODDO__xint_String_GDObject_float_float_GDConditionWithGroupActions: ; jsig IIIIIII&gt;I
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
    mov rax, [rbp+56]
    mov [rbp-16], rax
    mov rax, [rbp+48]
    mov [rbp-24], rax
    mov rax, [rbp+40]
    mov [rbp-32], rax
    mov rax, [rbp+32]
    mov [rbp-40], rax
    mov rax, [rbp+24]
    mov [rbp-48], rax
    mov rax, [rbp+16]
    mov [rbp-56], rax
    push qword [rbp-8]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jgetf_name__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_startsWith_1__hS ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L1
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-64], rax
    call f_StringUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-72], rax
    push qword [rbp-72]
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
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_StringMaker__new_0 ; jsig &gt;I
    push rax
    push qword [rbp-24]
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    lea rax, [jlso_8e1aafd1b09b11886b7c]
    shr rax, 3
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-32]
    call f_jgetf_name__of_org_dallbinary_dgame_dlayout_dGDObject ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    lea rax, [jlso_8fb9dd60997045f7a940]
    shr rax, 3
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_animationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_alen ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    lea rax, [jlso_60e1ae497bf08cec1f22]
    shr rax, 3
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-72]
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_animationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+64]
    lea rax, [jlso_5063fe67fa58a8c706bd]
    shr rax, 3
    push rax
    call f_Exception__new_0 ; jsig &gt;I
    push rax
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    push qword [rbp-64]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L4
.L1:
    cmp qword [g_jexc], 0
    je .L5
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L5:
.L4:
    push qword [rbp-32]
    push 0
    call f_jm_Width_1__hN ; jsig II&gt;I
    add rsp, 16
    mov [rbp-64], rax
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
    push qword [rbp-32]
    push 0
    call f_jm_Height_1__hN ; jsig II&gt;I
    add rsp, 16
    mov [rbp-72], rax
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
    cmp qword [rbp-64], 0
    je .L9
    cmp qword [rbp-72], 0
    je .L9
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_width ; jsig I&gt;I
    add rsp, 8
    cmp rax, [rbp-64]
    jne .L11
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_height ; jsig I&gt;I
    add rsp, 8
    cmp rax, [rbp-72]
    je .L9
.L11:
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
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-64]
    call f_jm_setWidth_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L12:
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-72]
    call f_jm_setHeight_1__hI__xint ; jsig II&gt;I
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
    jmp .L14
.L8:
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_width ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setWidth_1__hI__xint ; jsig II&gt;I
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
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_height ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setHeight_1__hI__xint ; jsig II&gt;I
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
.L14:
    push qword [rbp+64]
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-48]
    call f_jm_init_3__hODD__xGDObject_float_float ; jsig IIII&gt;I
    add rsp, 32
    mov [rbp-80], rax
    push qword [rbp-80]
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
    push qword [rbp-16]
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_primitiveDrawingAnimationFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jm_getInstance_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_gameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_gameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_behaviorList ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_RemoteInfo__sget_REMOTE_INFO ; jsig &gt;I
    push rax
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_groupInterface ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_animationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_proceduralAnimationInterfaceFactoryInterfaceArray ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-80]
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_rectangleArrayOfArrays ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_animationBehaviorFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_create_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+64]
    call f_GDCustomGameLayerFactory__uget_resetAnimationBehavior ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDCustomGameLayer__new_15 ; jsig IIIIIIIIIIIIIII&gt;I
    add rsp, 120
    mov [rbp-88], rax
    push qword [rbp-88]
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
    push qword [rbp-88]
    call f_jm_hasCollisionMask_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L19
    push qword [rbp-88]
    push qword [rbp-56]
    push 1
    call f_GDCustomMaskCollidableBehavior__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_setCollidableInferface_1__hO__xGDCustomMaskCollidableBehavior ; jsig II&gt;I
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
    jmp .L21
.L19:
    cmp qword [g_jexc], 0
    je .L22
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L23
.L22:
    push qword [rbp-88]
    push qword [rbp-56]
    push 1
    call f_GDCustomCollidableBehavior__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_setCollidableInferface_1__hO__xGDCustomCollidableBehavior ; jsig II&gt;I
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
.L23:
.L21:
    push qword [rbp-8]
    push qword [rbp-88]
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDCustomGameLayerFactory__m_init_3__pODD__xGDObject_float_float: ; jsig IIII&gt;I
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
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_updateScale_2__hDD__xfloat_float ; jsig III&gt;I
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
    call f_PointFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_ZERO_ZERO ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDCustomGameLayerFactory__uget_layerInfo ; jsig I&gt;I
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
    mov rcx, [rbp-24]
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
    push qword [rbp+40]
    call f_GDCustomGameLayerFactory__uget_layerInfo ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getHeight_0 ; jsig I&gt;I
    add rsp, 8
    cvtsi2sd xmm0, rax
    movq rax, xmm0
    movq xmm0, rax
    cvtsd2ss xmm0, xmm0
    cvtss2sd xmm0, xmm0
    movq rax, xmm0
    mov rcx, [rbp-32]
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
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp-40]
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
