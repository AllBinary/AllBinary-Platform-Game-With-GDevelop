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
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;objectsGroupsAsString=,Enemy,
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD0SpecialAnimationOtherEventGDNodes extends SpecialAnimation
; jfield GD0SpecialAnimationOtherEventGDNodes stringUtil nullUtil arrayUtil gameTickDisplayInfoSingleton smallIntegerSingletonFactory objectStrings gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources
; jreflect GD0SpecialAnimationOtherEventGDNodes stringUtil:18:StringUtil nullUtil:18:NullUtil arrayUtil:18:ArrayUtil gameTickDisplayInfoSingleton:18:GameTickDisplayInfoSingleton smallIntegerSingletonFactory:18:SmallIntegerSingletonFactory objectStrings:18:GDObjectStrings gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals gdExtensionGDNodes:18:GDExtensionGDNodes globals:18:GD0SpecialAnimationGlobals gdObjectsFactory:18:GD0GDObjectsFactory imageResources:18:GD0SpecialAnimationImageResources resources:18:GD0SpecialAnimationGDResources
; jfref GD0SpecialAnimationOtherEventGDNodes stringUtil:StringUtil nullUtil:NullUtil arrayUtil:ArrayUtil gameTickDisplayInfoSingleton:GameTickDisplayInfoSingleton smallIntegerSingletonFactory:SmallIntegerSingletonFactory objectStrings:GDObjectStrings gdUtil:GDUtil gameGlobals:GDGameGlobals gdExtensionGDNodes:GDExtensionGDNodes globals:GD0SpecialAnimationGlobals gdObjectsFactory:GD0GDObjectsFactory imageResources:GD0SpecialAnimationImageResources resources:GD0SpecialAnimationGDResources
section .data
g_GD0SpecialAnimationOtherEventGDNodes__sinit: dq 0
g_GD0SpecialAnimationOtherEventGDNodes__sv_instance: dq 0
section .text
f_GD0SpecialAnimationOtherEventGDNodes__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD0SpecialAnimationOtherEventGDNodes__clinit ; jsig &gt;I
    push qword [g_GD0SpecialAnimationOtherEventGDNodes__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationOtherEventGDNodes__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD0SpecialAnimationOtherEventGDNodes__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD0SpecialAnimationOtherEventGDNodes__sv_instance]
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
f_GD0SpecialAnimationOtherEventGDNodes__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0SpecialAnimationOtherEventGDNodes__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0SpecialAnimationOtherEventGDNodes__sinit], 1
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
    lea rax, [g_GD0SpecialAnimationOtherEventGDNodes__sv_instance]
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
f_GD0SpecialAnimationOtherEventGDNodes__initFields: ; jsig I&gt;I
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
    call f_GD0SpecialAnimationOtherEventGDNodes__uset_stringUtil ; jsig II&gt;I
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
    call f_NullUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationOtherEventGDNodes__uset_nullUtil ; jsig II&gt;I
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
    call f_ArrayUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationOtherEventGDNodes__uset_arrayUtil ; jsig II&gt;I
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
    call f_GameTickDisplayInfoSingleton__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationOtherEventGDNodes__uset_gameTickDisplayInfoSingleton ; jsig II&gt;I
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
    call f_SmallIntegerSingletonFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationOtherEventGDNodes__uset_smallIntegerSingletonFactory ; jsig II&gt;I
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
    call f_GDObjectStrings__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationOtherEventGDNodes__uset_objectStrings ; jsig II&gt;I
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
    call f_GDUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationOtherEventGDNodes__uset_gdUtil ; jsig II&gt;I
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
    call f_GDGameGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationOtherEventGDNodes__uset_gameGlobals ; jsig II&gt;I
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
    call f_GDExtensionGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationOtherEventGDNodes__uset_gdExtensionGDNodes ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationOtherEventGDNodes__uset_globals ; jsig II&gt;I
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
    call f_GD0GDObjectsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationOtherEventGDNodes__uset_gdObjectsFactory ; jsig II&gt;I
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
    call f_GD0SpecialAnimationImageResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationOtherEventGDNodes__uset_imageResources ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGDResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationOtherEventGDNodes__uset_resources ; jsig II&gt;I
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
f_GD0SpecialAnimationOtherEventGDNodes__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0SpecialAnimationOtherEventGDNodes__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0SpecialAnimationOtherEventGDNodes__sget_instance ; jsig &gt;I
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
    call f_GD0SpecialAnimationOtherEventGDNodes__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationOtherEventGDNodes__sset_instance ; jsig I&gt;I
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
    call f_GD0SpecialAnimationOtherEventGDNodes__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0SpecialAnimationOtherEventGDNodes ; jsig I&gt;I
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
; jstr 90c182601bc157123684 5 49 55 48 57 49
; jstr b1eb64e4945640c5594d 5 49 55 49 49 52
; jstr d5979e88454075485613 5 49 55 52 49 54
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>; jstr 6b6c41cf1ceaa43fb6b8 5 49 55 52 54 49
; jstr feaecc96338825671f84 5 49 55 53 48 54
; jstr 8c81c6951496f7cc3595 5 49 55 53 53 49
; jstr df4ea0d289c861aecd63 5 49 55 54 50 54
; jstr e7416aa5ecc1e1615e5c 5 49 55 54 56 56
; jstr 6bb20311b638e7d4ad18 5 49 55 55 50 50
; jstr 2c56e8fea4fc7d936a78 5 49 55 55 55 51
; jstr 235e69e9d3869a664ebf 5 49 55 56 51 49
; jstr e7be716263f8c8673d22 5 49 55 56 53 57
; jstr a79d26c003b72c671cad 5 49 55 57 49 48
; jstr a93bf999055af9abe570 5 49 55 57 53 54
; jstr 657ad70a14b5babdd16d 5 49 55 57 55 57
; jstr 2812624edec202acd9df 5 49 56 49 50 55
; jstr a7ddc7b143396eca3661 5 49 56 49 56 56
; jstr 5d90a0a8218332f0b539 5 49 56 50 52 49
; jstr 6b563c0069eff764936b 5 49 56 51 48 49
; jstr e514985a5e4b1a570056 5 49 56 51 55 53
; jstr d6c647e610a3c890b2a9 5 49 56 51 57 55
; jstr 0987820efe2a3118fad2 5 49 56 52 53 54
; jstr 0291f2071d5a9173fac4 5 49 56 53 53 49
; jstr c41e1658029e853575c4 5 49 56 54 49 48
; jstr 89b8b197e4a3951a8d74 5 49 56 55 48 49
; jstr 550bf782a8dd69c91cf4 5 49 56 55 49 49
; jstr f116fd75a252963294d0 5 49 56 55 55 48
; jstr bbf363d1d8ae554c867e 5 49 56 56 57 48
; jstr e0491d6b65e3cbf43fe4 5 49 56 57 54 53
; jstr 9605d80c2a9551dd65c1 5 49 56 57 55 48
; jstr fb21e600314c8ae01b8d 5 49 57 48 50 57
; jstr 39a4801f5fbb1db81eb0 5 49 57 48 55 50
; jstr 647f2a70593483552524 5 49 57 49 54 54
; jstr d7b51cd93fdd09d6da41 5 49 57 50 51 54
; jstr 00de2b81719475f5145a 5 49 57 50 57 54
; jstr 604f8c088009ce93e190 5 49 57 51 53 54
; jstr 0e0b25ebb09f7349a887 5 49 57 52 49 54
; jstr d26ef39102df173978e7 5 49 57 52 55 54
; jstr 20ba526223d2fe3542b2 5 49 57 53 51 54
; jstr b326b0b7ce0837ae59ca 5 49 57 53 53 57
; jstr 3241402c7e2711b6d701 5 49 57 54 53 50
; jstr 971ed593a2e3a0b943ea 5 49 57 54 55 54
; jstr 0163fd7a37172af39fa1 5 49 57 55 49 57
; jstr 7ff7e027e2eab2cf8b61 5 49 57 55 52 51
; jstr c3199ea41a082278b3f8 5 49 57 55 56 54
; jstr 9f43b7129b1e4a57b39d 5 49 57 56 49 48
; jstr 377053117f051fdd4059 5 49 57 56 56 51
; jstr c49156447ab129bb8f13 5 49 57 57 48 54
; jstr 1ab871c39f235dcaaac2 5 49 57 57 50 53
; jstr 6565a164866342068260 5 49 57 57 54 56
; jstr d227ace6ecbe8b74f4b5 5 49 57 57 56 55
; jstr 61f499e8d58397a8e1f1 5 50 48 48 51 48
; jstr 4b182848ee02c103ee7a 5 50 48 48 52 57
; jstr 09fc5a0e3d65cb26e247 5 50 48 49 50 49
; jstr d1c8255c5ce6cb858f3b 5 50 48 49 52 52
; jstr eacca2f7c7c4303c952c 5 50 48 50 53 56
; jstr 633801653f4504f5ebc4 5 50 48 51 53 52
; jstr f344d61cc854ffd166e9 5 50 48 52 51 50
; jstr 5e5bed7f5731b96e8106 5 50 48 52 53 53
; jstr 8cc1119b103b082ed2b4 5 50 48 52 57 55
; jstr 039987438bccb5b89088 5 50 48 53 50 48
; jstr 750cd63b1eb67f3732f8 5 50 48 53 52 51
; jstr e2ece47d919c73bfd7a6 5 50 48 54 48 51
; jstr 8a9fde655f26a8124844 5 50 48 54 57 57
; jstr 054e16c767071d82f972 5 50 48 55 50 50
; jstr 2a66b10e51b6fe6025c7 5 50 48 55 52 52
; jstr 825aec1fa6afc835e260 5 50 48 56 48 53
; jstr 9e64b6c14af93c002fab 5 50 48 56 50 56
; jstr 8b70a261818a4b2dfab0 5 50 48 56 55 55
; jstr 63cdc963598afe150c28 5 50 48 57 57 49
; jstr 362dcd28a8c2389d9d27 5 50 49 48 49 52
; jstr 902dc2d51c5e0ad064fa 5 50 49 48 55 50
; jstr 080e4346a0b06c6be187 5 50 49 48 57 53
; jstr 9360a260520bda9b6f8c 5 50 49 49 49 57
; jstr ea8bdffba4ebdffad858 5 50 49 49 55 50
; jstr 40496d27e1133c7b544a 5 50 49 50 52 49
; jstr 74ba0ba7d304fdfdfff6 5 50 49 50 54 55
f_GD0SpecialAnimationOtherEventGDNodes__init_0: ; jsig I&gt;I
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
    call f_GD0SpecialAnimationOtherEventGDNodes__initFields ; jsig I&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-16], rax
.L3:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_commonStrings ; jsig I&gt;I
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
    jz .L5
    jmp .L4
.L5:
    call f_GD0LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD0LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L4
.L6:
    mov rax, 1
    mov [rbp-32], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-40], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L7
    lea rax, [jlso_90c182601bc157123684]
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
    jz .L8
    jmp .L4
.L8:
    jmp .L9
.L7:
    cmp qword [g_jexc], 0
    je .L10
    jmp .L4
.L10:
.L9:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L4
.L11:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L12
    lea rax, [jlso_b1eb64e4945640c5594d]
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
    jz .L13
    jmp .L4
.L13:
    jmp .L14
.L12:
    cmp qword [g_jexc], 0
    je .L15
    jmp .L4
.L15:
.L14:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L4
.L16:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L17
    lea rax, [jlso_d5979e88454075485613]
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
    jz .L18
    jmp .L4
.L18:
    jmp .L19
.L17:
    cmp qword [g_jexc], 0
    je .L20
    jmp .L4
.L20:
.L19:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L21
    jmp .L4
.L21:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L22
    lea rax, [jlso_6b6c41cf1ceaa43fb6b8]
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
    jz .L23
    jmp .L4
.L23:
    jmp .L24
.L22:
    cmp qword [g_jexc], 0
    je .L25
    jmp .L4
.L25:
.L24:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L26
    jmp .L4
.L26:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L27
    lea rax, [jlso_feaecc96338825671f84]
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
    jz .L28
    jmp .L4
.L28:
    jmp .L29
.L27:
    cmp qword [g_jexc], 0
    je .L30
    jmp .L4
.L30:
.L29:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L31
    jmp .L4
.L31:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L32
    lea rax, [jlso_8c81c6951496f7cc3595]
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
    jz .L33
    jmp .L4
.L33:
    jmp .L34
.L32:
    cmp qword [g_jexc], 0
    je .L35
    jmp .L4
.L35:
.L34:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L36
    jmp .L4
.L36:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L37
    lea rax, [jlso_df4ea0d289c861aecd63]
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
    jz .L38
    jmp .L4
.L38:
    jmp .L39
.L37:
    cmp qword [g_jexc], 0
    je .L40
    jmp .L4
.L40:
.L39:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L41
    jmp .L4
.L41:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17688__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L42
    lea rax, [jlso_e7416aa5ecc1e1615e5c]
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
    jz .L43
    jmp .L4
.L43:
    jmp .L44
.L42:
    cmp qword [g_jexc], 0
    je .L45
    jmp .L4
.L45:
.L44:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17688__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_17688__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L46
    jmp .L4
.L46:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17722__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L47
    lea rax, [jlso_6bb20311b638e7d4ad18]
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
    jz .L48
    jmp .L4
.L48:
    jmp .L49
.L47:
    cmp qword [g_jexc], 0
    je .L50
    jmp .L4
.L50:
.L49:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17722__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_17722__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L51
    jmp .L4
.L51:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17773__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L52
    lea rax, [jlso_2c56e8fea4fc7d936a78]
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
    jz .L53
    jmp .L4
.L53:
    jmp .L54
.L52:
    cmp qword [g_jexc], 0
    je .L55
    jmp .L4
.L55:
.L54:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17773__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_17773__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L56
    jmp .L4
.L56:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17831__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L57
    lea rax, [jlso_235e69e9d3869a664ebf]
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
    jz .L58
    jmp .L4
.L58:
    jmp .L59
.L57:
    cmp qword [g_jexc], 0
    je .L60
    jmp .L4
.L60:
.L59:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17831__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_17831__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L61
    jmp .L4
.L61:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17859__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L62
    lea rax, [jlso_e7be716263f8c8673d22]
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
    jz .L63
    jmp .L4
.L63:
    jmp .L64
.L62:
    cmp qword [g_jexc], 0
    je .L65
    jmp .L4
.L65:
.L64:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17859__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_17859__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L66
    jmp .L4
.L66:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17910__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L67
    lea rax, [jlso_a79d26c003b72c671cad]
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
    jz .L68
    jmp .L4
.L68:
    jmp .L69
.L67:
    cmp qword [g_jexc], 0
    je .L70
    jmp .L4
.L70:
.L69:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17910__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_17910__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L71
    jmp .L4
.L71:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17956__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L72
    lea rax, [jlso_a93bf999055af9abe570]
    shr rax, 3
    push rax
    call f_RuntimeException__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L73
    jmp .L4
.L73:
    jmp .L74
.L72:
    cmp qword [g_jexc], 0
    je .L75
    jmp .L4
.L75:
.L74:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17956__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_17956__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L76
    jmp .L4
.L76:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17979__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L77
    lea rax, [jlso_657ad70a14b5babdd16d]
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
    jz .L78
    jmp .L4
.L78:
    jmp .L79
.L77:
    cmp qword [g_jexc], 0
    je .L80
    jmp .L4
.L80:
.L79:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17979__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_17979__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L81
    jmp .L4
.L81:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18127__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L82
    lea rax, [jlso_2812624edec202acd9df]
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
    jz .L83
    jmp .L4
.L83:
    jmp .L84
.L82:
    cmp qword [g_jexc], 0
    je .L85
    jmp .L4
.L85:
.L84:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18127__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18127__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L86
    jmp .L4
.L86:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18188__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L87
    lea rax, [jlso_a7ddc7b143396eca3661]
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
    jz .L88
    jmp .L4
.L88:
    jmp .L89
.L87:
    cmp qword [g_jexc], 0
    je .L90
    jmp .L4
.L90:
.L89:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18188__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18188__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L91
    jmp .L4
.L91:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18241__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L92
    lea rax, [jlso_5d90a0a8218332f0b539]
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
    jz .L93
    jmp .L4
.L93:
    jmp .L94
.L92:
    cmp qword [g_jexc], 0
    je .L95
    jmp .L4
.L95:
.L94:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18241__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18241__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L96
    jmp .L4
.L96:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18301__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L97
    lea rax, [jlso_6b563c0069eff764936b]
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
    jz .L98
    jmp .L4
.L98:
    jmp .L99
.L97:
    cmp qword [g_jexc], 0
    je .L100
    jmp .L4
.L100:
.L99:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18301__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18301__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L101
    jmp .L4
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>.L101:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18375__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L102
    lea rax, [jlso_e514985a5e4b1a570056]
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
    jz .L103
    jmp .L4
.L103:
    jmp .L104
.L102:
    cmp qword [g_jexc], 0
    je .L105
    jmp .L4
.L105:
.L104:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18375__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18375__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L106
    jmp .L4
.L106:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18397__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L107
    lea rax, [jlso_d6c647e610a3c890b2a9]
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
    jz .L108
    jmp .L4
.L108:
    jmp .L109
.L107:
    cmp qword [g_jexc], 0
    je .L110
    jmp .L4
.L110:
.L109:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18397__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18397__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L111
    jmp .L4
.L111:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18456__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L112
    lea rax, [jlso_0987820efe2a3118fad2]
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
    jz .L113
    jmp .L4
.L113:
    jmp .L114
.L112:
    cmp qword [g_jexc], 0
    je .L115
    jmp .L4
.L115:
.L114:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18456__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18456__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L116
    jmp .L4
.L116:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18551__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L117
    lea rax, [jlso_0291f2071d5a9173fac4]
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
    jz .L118
    jmp .L4
.L118:
    jmp .L119
.L117:
    cmp qword [g_jexc], 0
    je .L120
    jmp .L4
.L120:
.L119:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18551__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18551__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L121
    jmp .L4
.L121:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18610__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L122
    lea rax, [jlso_c41e1658029e853575c4]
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
    jz .L123
    jmp .L4
.L123:
    jmp .L124
.L122:
    cmp qword [g_jexc], 0
    je .L125
    jmp .L4
.L125:
.L124:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18610__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18610__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L126
    jmp .L4
.L126:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18701__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L127
    lea rax, [jlso_89b8b197e4a3951a8d74]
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
    jz .L128
    jmp .L4
.L128:
    jmp .L129
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>.L127:
    cmp qword [g_jexc], 0
    je .L130
    jmp .L4
.L130:
.L129:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18701__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18701__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L131
    jmp .L4
.L131:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18711__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L132
    lea rax, [jlso_550bf782a8dd69c91cf4]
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
    jz .L133
    jmp .L4
.L133:
    jmp .L134
.L132:
    cmp qword [g_jexc], 0
    je .L135
    jmp .L4
.L135:
.L134:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18711__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18711__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L136
    jmp .L4
.L136:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18770__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L137
    lea rax, [jlso_f116fd75a252963294d0]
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
    jz .L138
    jmp .L4
.L138:
    jmp .L139
.L137:
    cmp qword [g_jexc], 0
    je .L140
    jmp .L4
.L140:
.L139:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18770__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18770__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L141
    jmp .L4
.L141:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18890__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L142
    lea rax, [jlso_bbf363d1d8ae554c867e]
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
    jz .L143
    jmp .L4
.L143:
    jmp .L144
.L142:
    cmp qword [g_jexc], 0
    je .L145
    jmp .L4
.L145:
.L144:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18890__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18890__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L146
    jmp .L4
.L146:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18965__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L147
    lea rax, [jlso_e0491d6b65e3cbf43fe4]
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
    jz .L148
    jmp .L4
.L148:
    jmp .L149
.L147:
    cmp qword [g_jexc], 0
    je .L150
    jmp .L4
.L150:
.L149:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18965__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18965__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L151
    jmp .L4
.L151:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18970__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L152
    lea rax, [jlso_9605d80c2a9551dd65c1]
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
    jz .L153
    jmp .L4
.L153:
    jmp .L154
.L152:
    cmp qword [g_jexc], 0
    je .L155
    jmp .L4
.L155:
.L154:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18970__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18970__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L156
    jmp .L4
.L156:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19029__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L157
    lea rax, [jlso_fb21e600314c8ae01b8d]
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
    jz .L158
    jmp .L4
.L158:
    jmp .L159
.L157:
    cmp qword [g_jexc], 0
    je .L160
    jmp .L4
.L160:
.L159:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19029__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19029__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L161
    jmp .L4
.L161:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19072__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L162
    lea rax, [jlso_39a4801f5fbb1db81eb0]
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
    jz .L163
    jmp .L4
.L163:
    jmp .L164
.L162:
    cmp qword [g_jexc], 0
    je .L165
    jmp .L4
.L165:
.L164:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19072__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19072__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L166
    jmp .L4
.L166:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19166__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L167
    lea rax, [jlso_647f2a70593483552524]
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
    jz .L168
    jmp .L4
.L168:
    jmp .L169
.L167:
    cmp qword [g_jexc], 0
    je .L170
    jmp .L4
.L170:
.L169:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19166__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19166__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L171
    jmp .L4
.L171:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19236__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L172
    lea rax, [jlso_d7b51cd93fdd09d6da41]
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
    jz .L173
    jmp .L4
.L173:
    jmp .L174
.L172:
    cmp qword [g_jexc], 0
    je .L175
    jmp .L4
.L175:
.L174:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19236__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19236__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L176
    jmp .L4
.L176:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19296__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L177
    lea rax, [jlso_00de2b81719475f5145a]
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
    jz .L178
    jmp .L4
.L178:
    jmp .L179
.L177:
    cmp qword [g_jexc], 0
    je .L180
    jmp .L4
.L180:
.L179:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19296__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19296__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L181
    jmp .L4
.L181:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19356__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L182
    lea rax, [jlso_604f8c088009ce93e190]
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
    jz .L183
    jmp .L4
.L183:
    jmp .L184
.L182:
    cmp qword [g_jexc], 0
    je .L185
    jmp .L4
.L185:
.L184:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19356__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19356__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L186
    jmp .L4
.L186:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19416__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L187
    lea rax, [jlso_0e0b25ebb09f7349a887]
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
    jz .L188
    jmp .L4
.L188:
    jmp .L189
.L187:
    cmp qword [g_jexc], 0
    je .L190
    jmp .L4
.L190:
.L189:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19416__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19416__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L191
    jmp .L4
.L191:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19476__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L192
    lea rax, [jlso_d26ef39102df173978e7]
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
    jz .L193
    jmp .L4
.L193:
    jmp .L194
.L192:
    cmp qword [g_jexc], 0
    je .L195
    jmp .L4
.L195:
.L194:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19476__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19476__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L196
    jmp .L4
.L196:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L197
    lea rax, [jlso_20ba526223d2fe3542b2]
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
    jz .L198
    jmp .L4
.L198:
    jmp .L199
.L197:
    cmp qword [g_jexc], 0
    je .L200
    jmp .L4
.L200:
.L199:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L201
    jmp .L4
.L201:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19559__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L202
    lea rax, [jlso_b326b0b7ce0837ae59ca]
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
    jz .L203
    jmp .L4
.L203:
    jmp .L204
.L202:
    cmp qword [g_jexc], 0
    je .L205
    jmp .L4
.L205:
.L204:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19559__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19559__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L206
    jmp .L4
.L206:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19652__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L207
    lea rax, [jlso_3241402c7e2711b6d701]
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
    jz .L208
    jmp .L4
.L208:
    jmp .L209
.L207:
    cmp qword [g_jexc], 0
    je .L210
    jmp .L4
.L210:
.L209:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19652__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19652__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L211
    jmp .L4
.L211:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19676__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L212
    lea rax, [jlso_971ed593a2e3a0b943ea]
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
    jz .L213
    jmp .L4
.L213:
    jmp .L214
.L212:
    cmp qword [g_jexc], 0
    je .L215
    jmp .L4
.L215:
.L214:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19676__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19676__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L216
    jmp .L4
.L216:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19719__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L217
    lea rax, [jlso_0163fd7a37172af39fa1]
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
    jz .L218
    jmp .L4
.L218:
    jmp .L219
.L217:
    cmp qword [g_jexc], 0
    je .L220
    jmp .L4
.L220:
.L219:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19719__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19719__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L221
    jmp .L4
.L221:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19743__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L222
    lea rax, [jlso_7ff7e027e2eab2cf8b61]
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
    jz .L223
    jmp .L4
.L223:
    jmp .L224
.L222:
    cmp qword [g_jexc], 0
    je .L225
    jmp .L4
.L225:
.L224:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19743__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19743__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L226
    jmp .L4
.L226:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19786__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L227
    lea rax, [jlso_c3199ea41a082278b3f8]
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
    jz .L228
    jmp .L4
.L228:
    jmp .L229
.L227:
    cmp qword [g_jexc], 0
    je .L230
    jmp .L4
.L230:
.L229:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19786__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19786__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L231
    jmp .L4
.L231:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19810__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L232
    lea rax, [jlso_9f43b7129b1e4a57b39d]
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
    jz .L233
    jmp .L4
.L233:
    jmp .L234
.L232:
    cmp qword [g_jexc], 0
    je .L235
    jmp .L4
.L235:
.L234:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19810__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19810__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L236
    jmp .L4
.L236:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19883__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L237
    lea rax, [jlso_377053117f051fdd4059]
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
    jz .L238
    jmp .L4
.L238:
    jmp .L239
.L237:
    cmp qword [g_jexc], 0
    je .L240
    jmp .L4
.L240:
.L239:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19883__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19883__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L241
    jmp .L4
.L241:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19906__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L242
    lea rax, [jlso_c49156447ab129bb8f13]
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
    jz .L243
    jmp .L4
.L243:
    jmp .L244
.L242:
    cmp qword [g_jexc], 0
    je .L245
    jmp .L4
.L245:
.L244:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19906__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19906__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L246
    jmp .L4
.L246:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19925__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L247
    lea rax, [jlso_1ab871c39f235dcaaac2]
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
    jz .L248
    jmp .L4
.L248:
    jmp .L249
.L247:
    cmp qword [g_jexc], 0
    je .L250
    jmp .L4
.L250:
.L249:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19925__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19925__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L251
    jmp .L4
.L251:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19968__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L252
    lea rax, [jlso_6565a164866342068260]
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
    jz .L253
    jmp .L4
.L253:
    jmp .L254
.L252:
    cmp qword [g_jexc], 0
    je .L255
    jmp .L4
.L255:
.L254:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19968__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19968__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L256
    jmp .L4
.L256:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19987__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L257
    lea rax, [jlso_d227ace6ecbe8b74f4b5]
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
    jz .L258
    jmp .L4
.L258:
    jmp .L259
.L257:
    cmp qword [g_jexc], 0
    je .L260
    jmp .L4
.L260:
.L259:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19987__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19987__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L261
    jmp .L4
.L261:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20030__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L262
    lea rax, [jlso_61f499e8d58397a8e1f1]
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
    jz .L263
    jmp .L4
.L263:
    jmp .L264
.L262:
    cmp qword [g_jexc], 0
    je .L265
    jmp .L4
.L265:
.L264:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20030__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20030__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L266
    jmp .L4
.L266:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20049__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L267
    lea rax, [jlso_4b182848ee02c103ee7a]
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
    jz .L268
    jmp .L4
.L268:
    jmp .L269
.L267:
    cmp qword [g_jexc], 0
    je .L270
    jmp .L4
.L270:
.L269:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20049__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20049__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L271
    jmp .L4
.L271:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20121__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L272
    lea rax, [jlso_09fc5a0e3d65cb26e247]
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
    jz .L273
    jmp .L4
.L273:
    jmp .L274
.L272:
    cmp qword [g_jexc], 0
    je .L275
    jmp .L4
.L275:
.L274:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20121__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20121__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L276
    jmp .L4
.L276:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20144__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L277
    lea rax, [jlso_d1c8255c5ce6cb858f3b]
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
    jz .L278
    jmp .L4
.L278:
    jmp .L279
.L277:
    cmp qword [g_jexc], 0
    je .L280
    jmp .L4
.L280:
.L279:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20144__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20144__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L281
    jmp .L4
.L281:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20258__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L282
    lea rax, [jlso_eacca2f7c7c4303c952c]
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
    jz .L283
    jmp .L4
.L283:
    jmp .L284
.L282:
    cmp qword [g_jexc], 0
    je .L285
    jmp .L4
.L285:
.L284:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20258__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20258__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L286
    jmp .L4
.L286:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20354__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L287
    lea rax, [jlso_633801653f4504f5ebc4]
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
    jz .L288
    jmp .L4
.L288:
    jmp .L289
.L287:
    cmp qword [g_jexc], 0
    je .L290
    jmp .L4
.L290:
.L289:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20354__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20354__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L291
    jmp .L4
.L291:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20432__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L292
    lea rax, [jlso_f344d61cc854ffd166e9]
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
    jz .L293
    jmp .L4
.L293:
    jmp .L294
.L292:
    cmp qword [g_jexc], 0
    je .L295
    jmp .L4
.L295:
.L294:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20432__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20432__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L296
    jmp .L4
.L296:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20455__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L297
    lea rax, [jlso_5e5bed7f5731b96e8106]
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
    jz .L298
    jmp .L4
.L298:
    jmp .L299
.L297:
    cmp qword [g_jexc], 0
    je .L300
    jmp .L4
.L300:
.L299:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20455__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20455__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L301
    jmp .L4
.L301:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20497__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L302
    lea rax, [jlso_8cc1119b103b082ed2b4]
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
    jz .L303
    jmp .L4
.L303:
    jmp .L304
.L302:
    cmp qword [g_jexc], 0
    je .L305
    jmp .L4
.L305:
.L304:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20497__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20497__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L306
    jmp .L4
.L306:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20520__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L307
    lea rax, [jlso_039987438bccb5b89088]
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
    jz .L308
    jmp .L4
.L308:
    jmp .L309
.L307:
    cmp qword [g_jexc], 0
    je .L310
    jmp .L4
.L310:
.L309:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20520__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20520__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L311
    jmp .L4
.L311:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20543__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L312
    lea rax, [jlso_750cd63b1eb67f3732f8]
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
    jz .L313
    jmp .L4
.L313:
    jmp .L314
.L312:
    cmp qword [g_jexc], 0
    je .L315
    jmp .L4
.L315:
.L314:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20543__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20543__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L316
    jmp .L4
.L316:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20603__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L317
    lea rax, [jlso_e2ece47d919c73bfd7a6]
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
    jz .L318
    jmp .L4
.L318:
    jmp .L319
.L317:
    cmp qword [g_jexc], 0
    je .L320
    jmp .L4
.L320:
.L319:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20603__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20603__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L321
    jmp .L4
.L321:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>    push rax
    call f_jgetf_NODE_20699__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L322
    lea rax, [jlso_8a9fde655f26a8124844]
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
    jz .L323
    jmp .L4
.L323:
    jmp .L324
.L322:
    cmp qword [g_jexc], 0
    je .L325
    jmp .L4
.L325:
.L324:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20699__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20699__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L326
    jmp .L4
.L326:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20722__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L327
    lea rax, [jlso_054e16c767071d82f972]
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
    jz .L328
    jmp .L4
.L328:
    jmp .L329
.L327:
    cmp qword [g_jexc], 0
    je .L330
    jmp .L4
.L330:
.L329:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20722__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20722__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L331
    jmp .L4
.L331:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20744__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L332
    lea rax, [jlso_2a66b10e51b6fe6025c7]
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
    jz .L333
    jmp .L4
.L333:
    jmp .L334
.L332:
    cmp qword [g_jexc], 0
    je .L335
    jmp .L4
.L335:
.L334:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20744__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20744__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L336
    jmp .L4
.L336:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20805__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L337
    lea rax, [jlso_825aec1fa6afc835e260]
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
    jz .L338
    jmp .L4
.L338:
    jmp .L339
.L337:
    cmp qword [g_jexc], 0
    je .L340
    jmp .L4
.L340:
.L339:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20805__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20805__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L341
    jmp .L4
.L341:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20828__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L342
    lea rax, [jlso_9e64b6c14af93c002fab]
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
    jz .L343
    jmp .L4
.L343:
    jmp .L344
.L342:
    cmp qword [g_jexc], 0
    je .L345
    jmp .L4
.L345:
.L344:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20828__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20828__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L346
    jmp .L4
.L346:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20877__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L347
    lea rax, [jlso_8b70a261818a4b2dfab0]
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
    jz .L348
    jmp .L4
.L348:
    jmp .L349
.L347:
    cmp qword [g_jexc], 0
    je .L350
    jmp .L4
.L350:
.L349:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_NODE_20877__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20877__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L351
    jmp .L4
.L351:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20991__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L352
    lea rax, [jlso_63cdc963598afe150c28]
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
    jz .L353
    jmp .L4
.L353:
    jmp .L354
.L352:
    cmp qword [g_jexc], 0
    je .L355
    jmp .L4
.L355:
.L354:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20991__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20991__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L356
    jmp .L4
.L356:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21014__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L357
    lea rax, [jlso_362dcd28a8c2389d9d27]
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
    jz .L358
    jmp .L4
.L358:
    jmp .L359
.L357:
    cmp qword [g_jexc], 0
    je .L360
    jmp .L4
.L360:
.L359:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21014__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_21014__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L361
    jmp .L4
.L361:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21072__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L362
    lea rax, [jlso_902dc2d51c5e0ad064fa]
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
    jz .L363
    jmp .L4
.L363:
    jmp .L364
.L362:
    cmp qword [g_jexc], 0
    je .L365
    jmp .L4
.L365:
.L364:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21072__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_21072__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L366
    jmp .L4
.L366:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21095__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L367
    lea rax, [jlso_080e4346a0b06c6be187]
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
    jz .L368
    jmp .L4
.L368:
    jmp .L369
.L367:
    cmp qword [g_jexc], 0
    je .L370
    jmp .L4
.L370:
.L369:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21095__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_21095__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L371
    jmp .L4
.L371:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L372
    lea rax, [jlso_9360a260520bda9b6f8c]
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
    jz .L373
    jmp .L4
.L373:
    jmp .L374
.L372:
    cmp qword [g_jexc], 0
    je .L375
    jmp .L4
.L375:
.L374:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L376
    jmp .L4
.L376:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_NODE_21172__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L377
    lea rax, [jlso_ea8bdffba4ebdffad858]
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
    jz .L378
    jmp .L4
.L378:
    jmp .L379
.L377:
    cmp qword [g_jexc], 0
    je .L380
    jmp .L4
.L380:
.L379:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21172__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_21172__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L381
    jmp .L4
.L381:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21241__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L382
    lea rax, [jlso_40496d27e1133c7b544a]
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
    jz .L383
    jmp .L4
.L383:
    jmp .L384
.L382:
    cmp qword [g_jexc], 0
    je .L385
    jmp .L4
.L385:
.L384:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21241__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_21241__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L386
    jmp .L4
.L386:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21267__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L387
    lea rax, [jlso_74ba0ba7d304fdfdfff6]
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
    jz .L388
    jmp .L4
.L388:
    jmp .L389
.L387:
    cmp qword [g_jexc], 0
    je .L390
    jmp .L4
.L390:
.L389:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21267__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_21267__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD0BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L391
    jmp .L4
.L391:
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_commonStrings ; jsig I&gt;I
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
    jz .L392
    jmp .L4
.L392:
    jmp .L4
    jmp .L3
.L4:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L393
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L393
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationOtherEventGDNodes__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hUOUO ; jsig IIIII&gt;I
    add rsp, 40
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L394
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L394:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L393:
    cmp qword [g_jexc], 0
    je .L395
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L395:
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
f_GD0SpecialAnimationOtherEventGDNodes__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0SpecialAnimationOtherEventGDNodes__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0SpecialAnimationOtherEventGDNodes
    push jsize_GD0SpecialAnimationOtherEventGDNodes
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0SpecialAnimationOtherEventGDNodes__init_0 ; jsig I&gt;I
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

</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>;objectsGroupsAsString=,
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD1SpecialAnimationOtherEventGDNodes extends SpecialAnimation
; jfield GD1SpecialAnimationOtherEventGDNodes stringUtil nullUtil arrayUtil gameTickDisplayInfoSingleton smallIntegerSingletonFactory objectStrings gdUtil gameGlobals gdExtensionGDNodes globals gdObjectsFactory imageResources resources
; jreflect GD1SpecialAnimationOtherEventGDNodes stringUtil:18:StringUtil nullUtil:18:NullUtil arrayUtil:18:ArrayUtil gameTickDisplayInfoSingleton:18:GameTickDisplayInfoSingleton smallIntegerSingletonFactory:18:SmallIntegerSingletonFactory objectStrings:18:GDObjectStrings gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals gdExtensionGDNodes:18:GDExtensionGDNodes globals:18:GD1SpecialAnimationGlobals gdObjectsFactory:18:GD1GDObjectsFactory imageResources:18:GD1SpecialAnimationImageResources resources:18:GD1SpecialAnimationGDResources
; jfref GD1SpecialAnimationOtherEventGDNodes stringUtil:StringUtil nullUtil:NullUtil arrayUtil:ArrayUtil gameTickDisplayInfoSingleton:GameTickDisplayInfoSingleton smallIntegerSingletonFactory:SmallIntegerSingletonFactory objectStrings:GDObjectStrings gdUtil:GDUtil gameGlobals:GDGameGlobals gdExtensionGDNodes:GDExtensionGDNodes globals:GD1SpecialAnimationGlobals gdObjectsFactory:GD1GDObjectsFactory imageResources:GD1SpecialAnimationImageResources resources:GD1SpecialAnimationGDResources
section .data
g_GD1SpecialAnimationOtherEventGDNodes__sinit: dq 0
g_GD1SpecialAnimationOtherEventGDNodes__sv_instance: dq 0
section .text
f_GD1SpecialAnimationOtherEventGDNodes__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD1SpecialAnimationOtherEventGDNodes__clinit ; jsig &gt;I
    push qword [g_GD1SpecialAnimationOtherEventGDNodes__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationOtherEventGDNodes__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD1SpecialAnimationOtherEventGDNodes__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD1SpecialAnimationOtherEventGDNodes__sv_instance]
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
f_GD1SpecialAnimationOtherEventGDNodes__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD1SpecialAnimationOtherEventGDNodes__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD1SpecialAnimationOtherEventGDNodes__sinit], 1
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
    lea rax, [g_GD1SpecialAnimationOtherEventGDNodes__sv_instance]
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
f_GD1SpecialAnimationOtherEventGDNodes__initFields: ; jsig I&gt;I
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
    call f_GD1SpecialAnimationOtherEventGDNodes__uset_stringUtil ; jsig II&gt;I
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
    call f_NullUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationOtherEventGDNodes__uset_nullUtil ; jsig II&gt;I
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
    call f_ArrayUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationOtherEventGDNodes__uset_arrayUtil ; jsig II&gt;I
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
    call f_GameTickDisplayInfoSingleton__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationOtherEventGDNodes__uset_gameTickDisplayInfoSingleton ; jsig II&gt;I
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
    call f_SmallIntegerSingletonFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationOtherEventGDNodes__uset_smallIntegerSingletonFactory ; jsig II&gt;I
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
    call f_GDObjectStrings__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationOtherEventGDNodes__uset_objectStrings ; jsig II&gt;I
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
    call f_GDUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationOtherEventGDNodes__uset_gdUtil ; jsig II&gt;I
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
    call f_GDGameGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationOtherEventGDNodes__uset_gameGlobals ; jsig II&gt;I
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
    call f_GDExtensionGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationOtherEventGDNodes__uset_gdExtensionGDNodes ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationOtherEventGDNodes__uset_globals ; jsig II&gt;I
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
    call f_GD1GDObjectsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationOtherEventGDNodes__uset_gdObjectsFactory ; jsig II&gt;I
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
    call f_GD1SpecialAnimationImageResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationOtherEventGDNodes__uset_imageResources ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGDResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationOtherEventGDNodes__uset_resources ; jsig II&gt;I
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
f_GD1SpecialAnimationOtherEventGDNodes__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD1SpecialAnimationOtherEventGDNodes__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD1SpecialAnimationOtherEventGDNodes__sget_instance ; jsig &gt;I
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
    call f_GD1SpecialAnimationOtherEventGDNodes__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationOtherEventGDNodes__sset_instance ; jsig I&gt;I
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
    call f_GD1SpecialAnimationOtherEventGDNodes__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD1SpecialAnimationOtherEventGDNodes ; jsig I&gt;I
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
; jstr cae51f748bdb80584bde 5 50 50 50 53 48
; jstr d2464229739815f302f9 5 50 50 51 56 55
; jstr 53acd07b9d3a64797025 5 50 50 52 50 52
f_GD1SpecialAnimationOtherEventGDNodes__init_0: ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>    push rbp
    mov rbp, rsp
    sub rsp, 40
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
    call f_GD1SpecialAnimationOtherEventGDNodes__initFields ; jsig I&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-16], rax
.L3:
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_commonStrings ; jsig I&gt;I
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
    jz .L5
    jmp .L4
.L5:
    call f_GD1LayoutUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_scale__of_org_dallbinary_dgame_dcanvas_dGD1LayoutUtil ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L4
.L6:
    mov rax, 1
    mov [rbp-32], rax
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
    mov [rbp-40], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L4
.L7:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22250__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L8
    lea rax, [jlso_cae51f748bdb80584bde]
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
    jz .L9
    jmp .L4
.L9:
    jmp .L10
.L8:
    cmp qword [g_jexc], 0
    je .L11
    jmp .L4
.L11:
.L10:
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22250__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_22250__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD1BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L4
.L12:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22387__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L13
    lea rax, [jlso_d2464229739815f302f9]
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
    jz .L14
    jmp .L4
.L14:
    jmp .L15
.L13:
    cmp qword [g_jexc], 0
    je .L16
    jmp .L4
.L16:
.L15:
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22387__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1BuiltIn1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_22387__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD1BuiltIn1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L4
.L17:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22424__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L18
    lea rax, [jlso_53acd07b9d3a64797025]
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
    jz .L19
    jmp .L4
.L19:
    jmp .L20
.L18:
    cmp qword [g_jexc], 0
    je .L21
    jmp .L4
.L21:
.L20:
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22424__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1BuiltIn0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_22424__of_org_dallbinary_dgame_dcanvas_dnode_dbuiltin_dGD1BuiltIn0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L22
    jmp .L4
.L22:
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_commonStrings ; jsig I&gt;I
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
    jz .L23
    jmp .L4
.L23:
    jmp .L4
    jmp .L3
.L4:
    push qword [rbp-16]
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
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationOtherEventGDNodes__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_CONSTRUCTOR ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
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
    push qword [rbp-16]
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
f_GD1SpecialAnimationOtherEventGDNodes__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD1SpecialAnimationOtherEventGDNodes__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1SpecialAnimationOtherEventGDNodes
    push jsize_GD1SpecialAnimationOtherEventGDNodes
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD1SpecialAnimationOtherEventGDNodes__init_0 ; jsig I&gt;I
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

</xsl:text>
</xsl:template>
</xsl:stylesheet>
