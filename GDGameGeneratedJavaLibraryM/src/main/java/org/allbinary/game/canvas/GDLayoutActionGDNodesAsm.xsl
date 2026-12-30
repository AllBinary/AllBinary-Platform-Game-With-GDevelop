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
<xsl:variable name="node17130" select="number(substring(generate-id($actions[1]),2)) - 65536"/>
<xsl:variable name="node17144" select="number(substring(generate-id($actions[2]),2)) - 65536"/>
<xsl:variable name="node17158" select="number(substring(generate-id($actions[3]),2)) - 65536"/>
<xsl:variable name="node17176" select="number(substring(generate-id($actions[4]),2)) - 65536"/>
<xsl:variable name="node17194" select="number(substring(generate-id($actions[5]),2)) - 65536"/>
<xsl:variable name="node17212" select="number(substring(generate-id($actions[6]),2)) - 65536"/>
<xsl:variable name="node17230" select="number(substring(generate-id($actions[7]),2)) - 65536"/>
<xsl:variable name="node17248" select="number(substring(generate-id($actions[8]),2)) - 65536"/>
<xsl:variable name="node17266" select="number(substring(generate-id($actions[9]),2)) - 65536"/>
<xsl:variable name="node17284" select="number(substring(generate-id($actions[10]),2)) - 65536"/>
<xsl:variable name="node17302" select="number(substring(generate-id($actions[11]),2)) - 65536"/>
<xsl:variable name="node17320" select="number(substring(generate-id($actions[12]),2)) - 65536"/>
<xsl:variable name="node17338" select="number(substring(generate-id($actions[13]),2)) - 65536"/>
<xsl:variable name="node17421" select="number(substring(generate-id($actions[14]),2)) - 65536"/>
<xsl:variable name="node17439" select="number(substring(generate-id($actions[15]),2)) - 65536"/>
<xsl:variable name="node17466" select="number(substring(generate-id($actions[16]),2)) - 65536"/>
<xsl:variable name="node17484" select="number(substring(generate-id($actions[17]),2)) - 65536"/>
<xsl:variable name="node17511" select="number(substring(generate-id($actions[18]),2)) - 65536"/>
<xsl:variable name="node17529" select="number(substring(generate-id($actions[19]),2)) - 65536"/>
<xsl:variable name="node17556" select="number(substring(generate-id($actions[20]),2)) - 65536"/>
<xsl:variable name="node17574" select="number(substring(generate-id($actions[21]),2)) - 65536"/>
<xsl:variable name="node17836" select="number(substring(generate-id($conditions[3]),2)) - 65536"/>
<xsl:variable name="node18005" select="number(substring(generate-id($actions[34]),2)) - 65536"/>
<xsl:variable name="node18556" select="number(substring(generate-id($events[27]),2)) - 65536"/>
<xsl:variable name="node18820" select="number(substring(generate-id($events[32]),2)) - 65536"/>
<xsl:variable name="node19766" select="number(substring(generate-id($conditions[32]),2)) - 65536"/>
<xsl:variable name="node20214" select="number(substring(generate-id($conditions[40]),2)) - 65536"/>
<xsl:variable name="node20310" select="number(substring(generate-id($events[64]),2)) - 65536"/>
<xsl:variable name="node21053" select="number(substring(generate-id($conditions[51]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/><xsl:call-template name="fragment20"/><xsl:call-template name="fragment21"/><xsl:call-template name="fragment22"/><xsl:call-template name="fragment23"/><xsl:call-template name="fragment24"/><xsl:call-template name="fragment25"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment26"/><xsl:call-template name="fragment27"/><xsl:call-template name="fragment28"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;objectsGroupsAsString=,Enemy,
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD0SpecialAnimationActionGDNodes extends SpecialAnimation
; jfield GD0SpecialAnimationActionGDNodes gdUtil gameGlobals gdExtensionGDNodes abeClientInformation
; jreflect GD0SpecialAnimationActionGDNodes gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals gdExtensionGDNodes:18:GDExtensionGDNodes abeClientInformation:18:AbeClientInformationInterface
; jfref GD0SpecialAnimationActionGDNodes gdUtil:GDUtil gameGlobals:GDGameGlobals gdExtensionGDNodes:GDExtensionGDNodes abeClientInformation:AbeClientInformationInterface
section .data
g_GD0SpecialAnimationActionGDNodes__sinit: dq 0
g_GD0SpecialAnimationActionGDNodes__sv_instance: dq 0
section .text
f_GD0SpecialAnimationActionGDNodes__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD0SpecialAnimationActionGDNodes__clinit ; jsig &gt;I
    push qword [g_GD0SpecialAnimationActionGDNodes__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationActionGDNodes__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD0SpecialAnimationActionGDNodes__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD0SpecialAnimationActionGDNodes__sv_instance]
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
f_GD0SpecialAnimationActionGDNodes__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0SpecialAnimationActionGDNodes__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0SpecialAnimationActionGDNodes__sinit], 1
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
    lea rax, [g_GD0SpecialAnimationActionGDNodes__sv_instance]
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
f_GD0SpecialAnimationActionGDNodes__initFields: ; jsig I&gt;I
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
    call f_GD0SpecialAnimationActionGDNodes__uset_gdUtil ; jsig II&gt;I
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
    call f_GD0SpecialAnimationActionGDNodes__uset_gameGlobals ; jsig II&gt;I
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
    call f_GDExtensionGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationActionGDNodes__uset_gdExtensionGDNodes ; jsig II&gt;I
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
    call f_GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION ; jsig &gt;I
    push rax
    call f_jcast_AbeClientInformationInterface ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationActionGDNodes__uset_abeClientInformation ; jsig II&gt;I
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
f_GD0SpecialAnimationActionGDNodes__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0SpecialAnimationActionGDNodes__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0SpecialAnimationActionGDNodes__sget_instance ; jsig &gt;I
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
    call f_GD0SpecialAnimationActionGDNodes__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationActionGDNodes__sset_instance ; jsig I&gt;I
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
    call f_GD0SpecialAnimationActionGDNodes__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0SpecialAnimationActionGDNodes ; jsig I&gt;I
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
; jstr 1f9c5331583b3fe73c49 5 49 55 49 51 48
; jstr 076be659ee07ec23656c 5 49 55 49 52 52
; jstr 4da7d45fef4d964842a7 5 49 55 49 53 56
; jstr 153834209c98b6ccc4dc 5 49 55 49 55 54
; jstr 7c7cc8e97f537378b05a 5 49 55 49 57 52
; jstr bd895f094239e1a081d0 5 49 55 50 49 50
; jstr e0447d840ad984ae30cd 5 49 55 50 51 48
; jstr d57f10a40791018fe2be 5 49 55 50 52 56
; jstr 4ddc983970ef6d6501ba 5 49 55 50 54 54
; jstr be649a93d999041ef61b 5 49 55 50 56 52
; jstr 9ea388b4c374b36e2c06 5 49 55 51 48 50
; jstr 182816669de9e12ca983 5 49 55 51 50 48
; jstr a5bc06bb3ef973452da4 5 49 55 51 51 56
; jstr 51b13fd43fdb91242922 5 49 55 52 50 49
; jstr 9a17b09dbacb913a295f 5 49 55 52 51 57
; jstr faa1ba49ff0a4f67db25 5 49 55 52 54 54
; jstr 3c9f50c0989fc735646f 5 49 55 52 56 52
; jstr b18b5fe1e7ef551187df 5 49 55 53 49 49
; jstr 5f4dcafd58a4ef9175ab 5 49 55 53 50 57
; jstr 1fca62ef7ae7a0003daf 5 49 55 53 53 54
; jstr f3981a4f770cb4148fd5 5 49 55 53 55 52
; jstr 791020d5ef2fbac8e120 5 49 55 54 51 52
; jstr 832a87302cc6e19c4419 5 49 55 54 57 57
; jstr ca50a81d2a0dca0f7ce4 5 49 55 55 50 55
; jstr 698eeaf3eaa8a425ddb4 5 49 55 55 52 56
; jstr 750264977550916db890 5 49 55 55 55 56
; jstr b545432413b8f4186f48 5 49 55 56 51 54
; jstr 0913a38a83c4cf084885 5 49 55 56 54 52
; jstr ea9c03b5fc424bef5223 5 49 55 56 56 53
; jstr c2434673a7378b9e66fa 5 49 55 57 49 53
; jstr 5f5767a4ed83cbd5598b 5 49 55 57 51 51
; jstr 7ac0b91faaa2bda1b4d3 5 49 56 48 48 53
; jstr 61a94aa2aa5edd63cfa7 5 49 56 48 50 55
; jstr 916b937996e87399411d 5 49 56 48 52 53
; jstr 87dadf94c6c8db8bf31a 5 49 56 48 54 55
; jstr 15e9410b1d3882c65533 5 49 56 48 56 53
; jstr ae0638617be8d690fa98 5 49 56 49 48 55
; jstr 32bf3e4a4bce23d86e65 5 49 56 49 51 50
; jstr 39a301e197199e5419c7 5 49 56 49 53 48
; jstr db2f7b39c43a40ac8a7b 5 49 56 49 54 56
; jstr 43e2443d29b3814677fb 5 49 56 50 54 52
; jstr 9157c2023d106a5a6575 5 49 56 50 56 50
; jstr 3df95021831e4b262707 5 49 56 51 50 52
; jstr f718321d124748c69e1f 5 49 56 51 51 56
; jstr 8fb6bb29f6a7b5d1127f 5 49 56 51 53 48
; jstr a1d0e664091619bba696 5 49 56 51 54 50
; jstr 62de39a9f33d9c010a09 5 49 56 52 48 50
; jstr 7dbaa91a33062778cad6 5 49 56 52 50 48
; jstr 3fa48ea5d1a719bd6ec7 5 49 56 52 51 56
; jstr eccdeb66a168e90bf635 5 49 56 53 48 54
; jstr d55e26f01bee8f87ba32 5 49 56 53 50 56
; jstr 3d327791c949cb55e3fe 5 49 56 53 53 54
; jstr d88a04bbdff93bc6f871 5 49 56 53 55 52
; jstr e8bbade9daf17b1219c5 5 49 56 53 57 50
; jstr 356525f9697025b79455 5 49 56 54 54 48
; jstr 39c3a2f5dfb67a8b5503 5 49 56 54 56 50
; jstr c48106928ce35c0042d2 5 49 56 55 49 54
; jstr 5059da37033661e62b85 5 49 56 55 51 52
; jstr 5a7c8640c71e56ac4256 5 49 56 55 53 50
; jstr 248036b3e767025f1fd6 5 49 56 56 50 48
; jstr ea9f5e22e58a77fa160f 5 49 56 56 52 50
; jstr 99ae6289fda3542785bc 5 49 56 56 54 48
; jstr 2106b3cb897951d55a4e 5 49 56 56 57 53
; jstr 8fa5cac9e55e528b5e8c 5 49 56 57 48 57
; jstr a2c37fe5342982c6c75a 5 49 56 57 57 51
; jstr 7954f6687f8f746e5af7 5 49 57 48 49 49
; jstr 62f54afbc6118afc16b8 5 49 57 48 53 50
; jstr 51826e7e54bf6616ef34 5 49 57 48 57 53
; jstr 05a599d4f63c4536a91d 5 49 57 49 49 51
; jstr 7d8b0c2699588a61c650 5 49 57 49 57 48
; jstr bb7eaff4183dc9d37bf9 5 49 57 50 53 57
; jstr 98446af9ec355b90e79e 5 49 57 50 55 55
; jstr 4262fb99a95506797164 5 49 57 51 49 57
; jstr 2fb541c92925b88bfa03 5 49 57 51 51 55
; jstr c4768949f50402869efb 5 49 57 51 55 57
; jstr 30826eb333005e24802e 5 49 57 51 57 55
; jstr 500c2ea25d3feb82085d 5 49 57 52 51 57
; jstr 424f711a444f2958dce5 5 49 57 52 53 55
; jstr 238fdfda6b52f3da746d 5 49 57 52 57 57
; jstr 7b37a6a8b412093c346d 5 49 57 53 49 55
; jstr f74ba6ecf8b477d85ed6 5 49 57 53 55 56
; jstr 34b1f5f7a7c0e12a08af 5 49 57 53 57 50
; jstr 7131c06da8028fea41b6 5 49 57 54 48 54
; jstr a0b7d541e57f33169433 5 49 57 54 50 48
; jstr 483ebad671f7b6bd57f0 5 49 57 54 51 52
; jstr 0aad7c55d26ab7688b4b 5 49 57 54 57 57
; jstr b3f68f40c9472c068866 5 49 57 55 54 54
; jstr 9e862f7cad7cedabcd98 5 49 57 56 51 51
; jstr 8bb</xsl:text><xsl:value-of select="$node17439"/><xsl:text>b1cf54bcfd99 5 49 57 56 53 53
; jstr db6d492f908ea2945375 5 49 57 57 52 56
; jstr 7f27b7c3f363c10d41d3 5 50 48 48 49 48
; jstr b667b06f1fd26c3d2390 5 50 48 48 55 50
; jstr f2876656d04171f2e883 5 50 48 48 57 52
; jstr 4b09c9bc384eb4214a52 5 50 48 49 54 56
; jstr 1ff6b515ed5bdf322f71 5 50 48 49 56 50
; jstr f78159e61f4e69220ca3 5 50 48 49 57 54
; jstr bfbcd8fbb0de060f75b1 5 50 48 50 49 52
; jstr 166d6cc0d5229122bd5f 5 50 48 50 51 50
; jstr 7f5dfbadbca98c6b8bed 5 50 48 50 56 50
; jstr 046543c8b5b48b798f02 5 50 48 50 57 54
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>; jstr 313a5702a0b3e2cfe97f 5 50 48 51 49 48
; jstr 5d95e178752a85429497 5 50 48 51 50 56
; jstr 9439fad9b32fe708d803 5 50 48 51 55 56
; jstr 7907914088d08936bfc0 5 50 48 51 57 50
; jstr fc0ea757d2cec93ed0b8 5 50 48 52 48 54
; jstr 568ca828d161cc002521 5 50 48 52 51 55
; jstr 0ab37b1e939a5c38d72b 5 50 48 52 55 56
; jstr aa45626d36cdee379977 5 50 48 53 50 53
; jstr 594c00594315ab4f230c 5 50 48 53 54 54
; jstr ba35e405fa906be91291 5 50 48 53 56 48
; jstr 2dc08c28968b35e0304e 5 50 48 54 50 55
; jstr 01add27c69bf9e8729d1 5 50 48 54 52 49
; jstr 19da2999a96d8e6143ff 5 50 48 54 53 53
; jstr f8031b4a12589274795e 5 50 48 54 55 51
; jstr 4266eeaec46dd5da56ba 5 50 48 55 54 55
; jstr c832d61ff5504d8e0717 5 50 48 55 56 57
; jstr 97d864e1ac8c91199543 5 50 48 56 49 48
; jstr fce6ede0e8b9923535cc 5 50 48 56 52 55
; jstr 758aa941219ddae320fe 5 50 48 57 48 49
; jstr 14d8a1c8f3ea41b1ea55 5 50 48 57 49 53
; jstr 71ac7ddfab0ccf9f3aed 5 50 48 57 50 57
; jstr 3ba3825f5b9e0d12d58c 5 50 48 57 52 55
; jstr 451fae13ad01d39b9382 5 50 48 57 54 53
; jstr a3a3b90e686e6fa512e6 5 50 49 48 51 55
; jstr 428fbaf2f703da120ebf 5 50 49 48 53 51
; jstr de358235cb60d783b5a8 5 50 49 49 48 48
; jstr edff5f7c57794a94e972 5 50 49 50 50 52
; jstr f7f4394ebf9ba59a4759 5 50 49 50 55 50
; jstr 00874dc10cd9dbbe5725 5 50 49 50 57 48
f_GD0SpecialAnimationActionGDNodes__init_0: ; jsig I&gt;I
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
    call f_GD0SpecialAnimationActionGDNodes__initFields ; jsig I&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_commonStrings ; jsig I&gt;I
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
    mov [rbp-32], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L4
.L6:
    mov rax, 1
    mov [rbp-40], rax
    mov rax, 4607182418800017408 ; 1.0
    mov [rbp-48], rax
    call f_GDGlobalSpecialAnimationImageResources__s_getInstanceOrCreate_0 ; jsig &gt;I
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L4
.L7:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    lea rax, [jlso_1f9c5331583b3fe73c49]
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
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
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
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    lea rax, [jlso_076be659ee07ec23656c]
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
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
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
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    lea rax, [jlso_4da7d45fef4d964842a7]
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
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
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
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L23
    lea rax, [jlso_153834209c98b6ccc4dc]
    shr rax, 3
    push rax
    call f_RuntimeException__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L24
    jmp .L4
.L24:
    jmp .L25
.L23:
    cmp qword [g_jexc], 0
    je .L26
    jmp .L4
.L26:
.L25:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L27
    jmp .L4
.L27:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L28
    lea rax, [jlso_7c7cc8e97f537378b05a]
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
    jz .L29
    jmp .L4
.L29:
    jmp .L30
.L28:
    cmp qword [g_jexc], 0
    je .L31
    jmp .L4
.L31:
.L30:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L32
    jmp .L4
.L32:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L33
    lea rax, [jlso_bd895f094239e1a081d0]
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
    jz .L34
    jmp .L4
.L34:
    jmp .L35
.L33:
    cmp qword [g_jexc], 0
    je .L36
    jmp .L4
.L36:
.L35:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L37
    jmp .L4
.L37:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L38
    lea rax, [jlso_e0447d840ad984ae30cd]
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
    jz .L39
    jmp .L4
.L39:
    jmp .L40
.L38:
    cmp qword [g_jexc], 0
    je .L41
    jmp .L4
.L41:
.L40:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L42
    jmp .L4
.L42:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L43
    lea rax, [jlso_d57f10a40791018fe2be]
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
    jz .L44
    jmp .L4
.L44:
    jmp .L45
.L43:
    cmp qword [g_jexc], 0
    je .L46
    jmp .L4
.L46:
.L45:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L47
    jmp .L4
.L47:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L48
    lea rax, [jlso_4ddc983970ef6d6501ba]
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
    jz .L49
    jmp .L4
.L49:
    jmp .L50
.L48:
    cmp qword [g_jexc], 0
    je .L51
    jmp .L4
.L51:
.L50:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L52
    jmp .L4
.L52:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L53
    lea rax, [jlso_be649a93d999041ef61b]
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
    jz .L54
    jmp .L4
.L54:
    jmp .L55
.L53:
    cmp qword [g_jexc], 0
    je .L56
    jmp .L4
.L56:
.L55:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L57
    jmp .L4
.L57:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L58
    lea rax, [jlso_9ea388b4c374b36e2c06]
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
    jz .L59
    jmp .L4
.L59:
    jmp .L60
.L58:
    cmp qword [g_jexc], 0
    je .L61
    jmp .L4
.L61:
.L60:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L62
    jmp .L4
.L62:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L63
    lea rax, [jlso_182816669de9e12ca983]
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
    jz .L64
    jmp .L4
.L64:
    jmp .L65
.L63:
    cmp qword [g_jexc], 0
    je .L66
    jmp .L4
.L66:
.L65:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L67
    jmp .L4
.L67:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L68
    lea rax, [jlso_a5bc06bb3ef973452da4]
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
    jz .L69
    jmp .L4
.L69:
    jmp .L70
.L68:
    cmp qword [g_jexc], 0
    je .L71
    jmp .L4
.L71:
.L70:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L72
    jmp .L4
.L72:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L73
    lea rax, [jlso_51b13fd43fdb91242922]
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
    jz .L74
    jmp .L4
.L74:
    jmp .L75
.L73:
    cmp qword [g_jexc], 0
    je .L76
    jmp .L4
.L76:
.L75:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L77
    jmp .L4
.L77:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L78
    lea rax, [jlso_9a17b09dbacb913a295f]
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
    jz .L79
    jmp .L4
.L79:
    jmp .L80
.L78:
    cmp qword [g_jexc], 0
    je .L81
    jmp .L4
.L81:
.L80:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L82
    jmp .L4
.L82:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L83
    lea rax, [jlso_faa1ba49ff0a4f67db25]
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
    jz .L84
    jmp .L4
.L84:
    jmp .L85
.L83:
    cmp qword [g_jexc], 0
    je .L86
    jmp .L4
.L86:
.L85:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L87
    jmp .L4
.L87:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L88
    lea rax, [jlso_3c9f50c0989fc735646f]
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
    jz .L89
    jmp .L4
.L89:
    jmp .L90
.L88:
    cmp qword [g_jexc], 0
    je .L91
    jmp .L4
.L91:
.L90:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L92
    jmp .L4
.L92:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L93
    lea rax, [jlso_b18b5fe1e7ef551187df]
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
    jz .L94
    jmp .L4
.L94:
    jmp .L95
.L93:
    cmp qword [g_jexc], 0
    je .L96
    jmp .L4
.L96:
.L95:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L97
    jmp .L4
.L97:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L98
    lea rax, [jlso_5f4dcafd58a4ef9175ab]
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
    jz .L99
    jmp .L4
.L99:
    jmp .L100
.L98:
    cmp qword [g_jexc], 0
    je .L101
    jmp .L4
.L101:
.L100:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L102
    jmp .L4
.L102:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L103
    lea rax, [jlso_1fca62ef7ae7a0003daf]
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
    jz .L104
    jmp .L4
.L104:
    jmp .L105
.L103:
    cmp qword [g_jexc], 0
    je .L106
    jmp .L4
.L106:
.L105:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L107
    jmp .L4
.L107:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L108
    lea rax, [jlso_f3981a4f770cb4148fd5]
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
    jz .L109
    jmp .L4
.L109:
    jmp .L110
.L108:
    cmp qword [g_jexc], 0
    je .L111
    jmp .L4
.L111:
.L110:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L112
    jmp .L4
.L112:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17634__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L113
    lea rax, [jlso_791020d5ef2fbac8e120]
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
    jz .L114
    jmp .L4
.L114:
    jmp .L115
.L113:
    cmp qword [g_jexc], 0
    je .L116
    jmp .L4
.L116:
.L115:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17634__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_17634__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L117
    jmp .L4
.L117:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17699__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L118
    lea rax, [jlso_832a87302cc6e19c4419]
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
    jz .L119
    jmp .L4
.L119:
    jmp .L120
.L118:
    cmp qword [g_jexc], 0
    je .L121
    jmp .L4
.L121:
.L120:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17699__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_17699__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L122
    jmp .L4
.L122:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17727__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L123
    lea rax, [jlso_ca50a81d2a0dca0f7ce4]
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
    jz .L124
    jmp .L4
.L124:
    jmp .L125
.L123:
    cmp qword [g_jexc], 0
    je .L126
    jmp .L4
.L126:
.L125:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17727__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_17727__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L127
    jmp .L4
.L127:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17748__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L128
    lea rax, [jlso_698eeaf3eaa8a425ddb4]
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
    jz .L129
    jmp .L4
.L129:
    jmp .L130
.L128:
    cmp qword [g_jexc], 0
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    je .L131
    jmp .L4
.L131:
.L130:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17748__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_17748__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L132
    jmp .L4
.L132:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17778__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L133
    lea rax, [jlso_750264977550916db890]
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
    jz .L134
    jmp .L4
.L134:
    jmp .L135
.L133:
    cmp qword [g_jexc], 0
    je .L136
    jmp .L4
.L136:
.L135:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17778__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_17778__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L137
    jmp .L4
.L137:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L138
    lea rax, [jlso_b545432413b8f4186f48]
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
    jz .L139
    jmp .L4
.L139:
    jmp .L140
.L138:
    cmp qword [g_jexc], 0
    je .L141
    jmp .L4
.L141:
.L140:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L142
    jmp .L4
.L142:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17864__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L143
    lea rax, [jlso_0913a38a83c4cf084885]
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
    jz .L144
    jmp .L4
.L144:
    jmp .L145
.L143:
    cmp qword [g_jexc], 0
    je .L146
    jmp .L4
.L146:
.L145:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17864__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_17864__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L147
    jmp .L4
.L147:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17885__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L148
    lea rax, [jlso_ea9c03b5fc424bef5223]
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
    jz .L149
    jmp .L4
.L149:
    jmp .L150
.L148:
    cmp qword [g_jexc], 0
    je .L151
    jmp .L4
.L151:
.L150:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17885__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_17885__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L152
    jmp .L4
.L152:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17915__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L153
    lea rax, [jlso_c2434673a7378b9e66fa]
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
    jz .L154
    jmp .L4
.L154:
    jmp .L155
.L153:
    cmp qword [g_jexc], 0
    je .L156
    jmp .L4
.L156:
.L155:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17915__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_17915__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L157
    jmp .L4
.L157:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17933__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L158
    lea rax, [jlso_5f5767a4ed83cbd5598b]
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
    jz .L159
    jmp .L4
.L159:
    jmp .L160
.L158:
    cmp qword [g_jexc], 0
    je .L161
    jmp .L4
.L161:
.L160:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_17933__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_17933__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L162
    jmp .L4
.L162:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L163
    lea rax, [jlso_7ac0b91faaa2bda1b4d3]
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
    jz .L164
    jmp .L4
.L164:
    jmp .L165
.L163:
    cmp qword [g_jexc], 0
    je .L166
    jmp .L4
.L166:
.L165:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L167
    jmp .L4
.L167:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18027__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L168
    lea rax, [jlso_61a94aa2aa5edd63cfa7]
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
    jz .L169
    jmp .L4
.L169:
    jmp .L170
.L168:
    cmp qword [g_jexc], 0
    je .L171
    jmp .L4
.L171:
.L170:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18027__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18027__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L172
    jmp .L4
.L172:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18045__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L173
    lea rax, [jlso_916b937996e87399411d]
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
    jz .L174
    jmp .L4
.L174:
    jmp .L175
.L173:
    cmp qword [g_jexc], 0
    je .L176
    jmp .L4
.L176:
.L175:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18045__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18045__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L177
    jmp .L4
.L177:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18067__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L178
    lea rax, [jlso_87dadf94c6c8db8bf31a]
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
    jz .L179
    jmp .L4
.L179:
    jmp .L180
.L178:
    cmp qword [g_jexc], 0
    je .L181
    jmp .L4
.L181:
.L180:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18067__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18067__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L182
    jmp .L4
.L182:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18085__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L183
    lea rax, [jlso_15e9410b1d3882c65533]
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
    jz .L184
    jmp .L4
.L184:
    jmp .L185
.L183:
    cmp qword [g_jexc], 0
    je .L186
    jmp .L4
.L186:
.L185:
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18085__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18085__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L187
    jmp .L4
.L187:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18107__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L188
    lea rax, [jlso_ae0638617be8d690fa98]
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
    jz .L189
    jmp .L4
.L189:
    jmp .L190
.L188:
    cmp qword [g_jexc], 0
    je .L191
    jmp .L4
.L191:
.L190:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18107__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18107__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L192
    jmp .L4
.L192:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18132__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L193
    lea rax, [jlso_32bf3e4a4bce23d86e65]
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
    jz .L194
    jmp .L4
.L194:
    jmp .L195
.L193:
    cmp qword [g_jexc], 0
    je .L196
    jmp .L4
.L196:
.L195:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18132__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18132__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L197
    jmp .L4
.L197:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18150__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L198
    lea rax, [jlso_39a301e197199e5419c7]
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
    jz .L199
    jmp .L4
.L199:
    jmp .L200
.L198:
    cmp qword [g_jexc], 0
    je .L201
    jmp .L4
.L201:
.L200:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18150__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18150__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L202
    jmp .L4
.L202:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18168__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L203
    lea rax, [jlso_db2f7b39c43a40ac8a7b]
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
    jz .L204
    jmp .L4
.L204:
    jmp .L205
.L203:
    cmp qword [g_jexc], 0
    je .L206
    jmp .L4
.L206:
.L205:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18168__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18168__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L207
    jmp .L4
.L207:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18264__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L208
    lea rax, [jlso_43e2443d29b3814677fb]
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
    jz .L209
    jmp .L4
.L209:
    jmp .L210
.L208:
    cmp qword [g_jexc], 0
    je .L211
    jmp .L4
.L211:
.L210:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18264__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18264__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L212
    jmp .L4
.L212:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18282__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L213
    lea rax, [jlso_9157c2023d106a5a6575]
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
    jz .L214
    jmp .L4
.L214:
    jmp .L215
.L213:
    cmp qword [g_jexc], 0
    je .L216
    jmp .L4
.L216:
.L215:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18282__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18282__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L217
    jmp .L4
.L217:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18324__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L218
    lea rax, [jlso_3df95021831e4b262707]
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
    jz .L219
    jmp .L4
.L219:
    jmp .L220
.L218:
    cmp qword [g_jexc], 0
    je .L221
    jmp .L4
.L221:
.L220:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18324__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18324__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L222
    jmp .L4
.L222:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18338__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L223
    lea rax, [jlso_f718321d124748c69e1f]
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
    jz .L224
    jmp .L4
.L224:
    jmp .L225
.L223:
    cmp qword [g_jexc], 0
    je .L226
    jmp .L4
.L226:
.L225:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18338__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18338__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L227
    jmp .L4
.L227:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18350__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L228
    lea rax, [jlso_8fb6bb29f6a7b5d1127f]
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
    jz .L229
    jmp .L4
.L229:
    jmp .L230
.L228:
    cmp qword [g_jexc], 0
    je .L231
    jmp .L4
.L231:
.L230:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18350__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18350__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L232
    jmp .L4
.L232:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18362__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L233
    lea rax, [jlso_a1d0e664091619bba696]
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
    jz .L234
    jmp .L4
.L234:
    jmp .L235
.L233:
    cmp qword [g_jexc], 0
    je .L236
    jmp .L4
.L236:
.L235:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18362__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18362__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L237
    jmp .L4
.L237:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18402__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L238
    lea rax, [jlso_62de39a9f33d9c010a09]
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
    jz .L239
    jmp .L4
.L239:
    jmp .L240
.L238:
    cmp qword [g_jexc], 0
    je .L241
    jmp .L4
.L241:
.L240:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_NODE_18402__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18402__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L242
    jmp .L4
.L242:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18420__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L243
    lea rax, [jlso_7dbaa91a33062778cad6]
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
    jz .L244
    jmp .L4
.L244:
    jmp .L245
.L243:
    cmp qword [g_jexc], 0
    je .L246
    jmp .L4
.L246:
.L245:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18420__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18420__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L247
    jmp .L4
.L247:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18438__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L248
    lea rax, [jlso_3fa48ea5d1a719bd6ec7]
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
    jz .L249
    jmp .L4
.L249:
    jmp .L250
.L248:
    cmp qword [g_jexc], 0
    je .L251
    jmp .L4
.L251:
.L250:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18438__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18438__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L252
    jmp .L4
.L252:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18506__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L253
    lea rax, [jlso_eccdeb66a168e90bf635]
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
    jz .L254
    jmp .L4
.L254:
    jmp .L255
.L253:
    cmp qword [g_jexc], 0
    je .L256
    jmp .L4
.L256:
.L255:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18506__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18506__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L257
    jmp .L4
.L257:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18528__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L258
    lea rax, [jlso_d55e26f01bee8f87ba32]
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
    jz .L259
    jmp .L4
.L259:
    jmp .L260
.L258:
    cmp qword [g_jexc], 0
    je .L261
    jmp .L4
.L261:
.L260:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18528__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18528__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L262
    jmp .L4
.L262:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L263
    lea rax, [jlso_3d327791c949cb55e3fe]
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
    jz .L264
    jmp .L4
.L264:
    jmp .L265
.L263:
    cmp qword [g_jexc], 0
    je .L266
    jmp .L4
.L266:
.L265:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L267
    jmp .L4
.L267:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18574__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>    add rsp, 8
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
    jz .L268
    lea rax, [jlso_d88a04bbdff93bc6f871]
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
    jz .L269
    jmp .L4
.L269:
    jmp .L270
.L268:
    cmp qword [g_jexc], 0
    je .L271
    jmp .L4
.L271:
.L270:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18574__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18574__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L272
    jmp .L4
.L272:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18592__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L273
    lea rax, [jlso_e8bbade9daf17b1219c5]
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
    jz .L274
    jmp .L4
.L274:
    jmp .L275
.L273:
    cmp qword [g_jexc], 0
    je .L276
    jmp .L4
.L276:
.L275:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18592__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18592__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L277
    jmp .L4
.L277:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18660__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L278
    lea rax, [jlso_356525f9697025b79455]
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
    jz .L279
    jmp .L4
.L279:
    jmp .L280
.L278:
    cmp qword [g_jexc], 0
    je .L281
    jmp .L4
.L281:
.L280:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18660__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18660__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L282
    jmp .L4
.L282:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18682__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L283
    lea rax, [jlso_39c3a2f5dfb67a8b5503]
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
    jz .L284
    jmp .L4
.L284:
    jmp .L285
.L283:
    cmp qword [g_jexc], 0
    je .L286
    jmp .L4
.L286:
.L285:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18682__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18682__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L287
    jmp .L4
.L287:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18716__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L288
    lea rax, [jlso_c48106928ce35c0042d2]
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
    jz .L289
    jmp .L4
.L289:
    jmp .L290
.L288:
    cmp qword [g_jexc], 0
    je .L291
    jmp .L4
.L291:
.L290:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18716__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18716__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L292
    jmp .L4
.L292:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18734__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L293
    lea rax, [jlso_5059da37033661e62b85]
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
    jz .L294
    jmp .L4
.L294:
    jmp .L295
.L293:
    cmp qword [g_jexc], 0
    je .L296
    jmp .L4
.L296:
.L295:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18734__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>    push rax
    call f_jgetf_NODE_18734__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L297
    jmp .L4
.L297:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18752__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L298
    lea rax, [jlso_5a7c8640c71e56ac4256]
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
    jz .L299
    jmp .L4
.L299:
    jmp .L300
.L298:
    cmp qword [g_jexc], 0
    je .L301
    jmp .L4
.L301:
.L300:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18752__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18752__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L302
    jmp .L4
.L302:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L303
    lea rax, [jlso_248036b3e767025f1fd6]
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
    jz .L304
    jmp .L4
.L304:
    jmp .L305
.L303:
    cmp qword [g_jexc], 0
    je .L306
    jmp .L4
.L306:
.L305:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L307
    jmp .L4
.L307:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18842__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L308
    lea rax, [jlso_ea9f5e22e58a77fa160f]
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
    jz .L309
    jmp .L4
.L309:
    jmp .L310
.L308:
    cmp qword [g_jexc], 0
    je .L311
    jmp .L4
.L311:
.L310:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18842__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18842__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L312
    jmp .L4
.L312:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18860__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L313
    lea rax, [jlso_99ae6289fda3542785bc]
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
    jz .L314
    jmp .L4
.L314:
    jmp .L315
.L313:
    cmp qword [g_jexc], 0
    je .L316
    jmp .L4
.L316:
.L315:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18860__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18860__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L317
    jmp .L4
.L317:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18895__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L318
    lea rax, [jlso_2106b3cb897951d55a4e]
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
    jz .L319
    jmp .L4
.L319:
    jmp .L320
.L318:
    cmp qword [g_jexc], 0
    je .L321
    jmp .L4
.L321:
.L320:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18895__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18895__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L322
    jmp .L4
.L322:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18909__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>    add rsp, 16
    test rax, rax
    jz .L323
    lea rax, [jlso_8fa5cac9e55e528b5e8c]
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
    jz .L324
    jmp .L4
.L324:
    jmp .L325
.L323:
    cmp qword [g_jexc], 0
    je .L326
    jmp .L4
.L326:
.L325:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18909__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18909__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L327
    jmp .L4
.L327:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18993__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L328
    lea rax, [jlso_a2c37fe5342982c6c75a]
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
    jz .L329
    jmp .L4
.L329:
    jmp .L330
.L328:
    cmp qword [g_jexc], 0
    je .L331
    jmp .L4
.L331:
.L330:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_18993__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_18993__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L332
    jmp .L4
.L332:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19011__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L333
    lea rax, [jlso_7954f6687f8f746e5af7]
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
    jz .L334
    jmp .L4
.L334:
    jmp .L335
.L333:
    cmp qword [g_jexc], 0
    je .L336
    jmp .L4
.L336:
.L335:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19011__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19011__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L337
    jmp .L4
.L337:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19052__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L338
    lea rax, [jlso_62f54afbc6118afc16b8]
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
    jz .L339
    jmp .L4
.L339:
    jmp .L340
.L338:
    cmp qword [g_jexc], 0
    je .L341
    jmp .L4
.L341:
.L340:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19052__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19052__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L342
    jmp .L4
.L342:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19095__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L343
    lea rax, [jlso_51826e7e54bf6616ef34]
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
    jz .L344
    jmp .L4
.L344:
    jmp .L345
.L343:
    cmp qword [g_jexc], 0
    je .L346
    jmp .L4
.L346:
.L345:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19095__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19095__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L347
    jmp .L4
.L347:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19113__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L348
    lea rax, [jlso_05a599d4f63c4536a91d]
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
    jz .L349
    jmp .L4
.L349:
    jmp .L350
.L348:
    cmp qword [g_jexc], 0
    je .L351
    jmp .L4
.L351:
.L350:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19113__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19113__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L352
    jmp .L4
.L352:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19190__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L353
    lea rax, [jlso_7d8b0c2699588a61c650]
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
    jz .L354
    jmp .L4
.L354:
    jmp .L355
.L353:
    cmp qword [g_jexc], 0
    je .L356
    jmp .L4
.L356:
.L355:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19190__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19190__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L357
    jmp .L4
.L357:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19259__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L358
    lea rax, [jlso_bb7eaff4183dc9d37bf9]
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
    jz .L359
    jmp .L4
.L359:
    jmp .L360
.L358:
    cmp qword [g_jexc], 0
    je .L361
    jmp .L4
.L361:
.L360:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19259__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19259__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L362
    jmp .L4
.L362:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19277__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L363
    lea rax, [jlso_98446af9ec355b90e79e]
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
    jz .L364
    jmp .L4
.L364:
    jmp .L365
.L363:
    cmp qword [g_jexc], 0
    je .L366
    jmp .L4
.L366:
.L365:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19277__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19277__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L367
    jmp .L4
.L367:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19319__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L368
    lea rax, [jlso_4262fb99a95506797164]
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
    jz .L369
    jmp .L4
.L369:
    jmp .L370
.L368:
    cmp qword [g_jexc], 0
    je .L371
    jmp .L4
.L371:
.L370:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19319__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19319__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L372
    jmp .L4
.L372:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19337__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L373
    lea rax, [jlso_2fb541c92925b88bfa03]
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
    jz .L374
    jmp .L4
.L374:
    jmp .L375
.L373:
    cmp qword [g_jexc], 0
    je .L376
    jmp .L4
.L376:
.L375:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19337__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19337__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L377
    jmp .L4
.L377:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19379__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L378
    lea rax, [jlso_c4768949f50402869efb]
    shr rax, 3
    push rax
    call f_RuntimeException__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>    add rsp, 8
    test rax, rax
    jz .L379
    jmp .L4
.L379:
    jmp .L380
.L378:
    cmp qword [g_jexc], 0
    je .L381
    jmp .L4
.L381:
.L380:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19379__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19379__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L382
    jmp .L4
.L382:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19397__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L383
    lea rax, [jlso_30826eb333005e24802e]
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
    jz .L384
    jmp .L4
.L384:
    jmp .L385
.L383:
    cmp qword [g_jexc], 0
    je .L386
    jmp .L4
.L386:
.L385:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19397__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19397__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L387
    jmp .L4
.L387:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19439__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L388
    lea rax, [jlso_500c2ea25d3feb82085d]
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
    jz .L389
    jmp .L4
.L389:
    jmp .L390
.L388:
    cmp qword [g_jexc], 0
    je .L391
    jmp .L4
.L391:
.L390:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19439__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19439__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L392
    jmp .L4
.L392:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19457__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L393
    lea rax, [jlso_424f711a444f2958dce5]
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
    jz .L394
    jmp .L4
.L394:
    jmp .L395
.L393:
    cmp qword [g_jexc], 0
    je .L396
    jmp .L4
.L396:
.L395:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19457__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19457__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L397
    jmp .L4
.L397:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19499__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L398
    lea rax, [jlso_238fdfda6b52f3da746d]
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
    jz .L399
    jmp .L4
.L399:
    jmp .L400
.L398:
    cmp qword [g_jexc], 0
    je .L401
    jmp .L4
.L401:
.L400:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19499__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19499__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L402
    jmp .L4
.L402:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19517__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L403
    lea rax, [jlso_7b37a6a8b412093c346d]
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
    jz .L404
    jmp .L4
.L404:
    jmp .L405
.L403:
    cmp qword [g_jexc], 0
    je .L406
    jmp .L4
.L406:
.L405:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19517__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19517__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L407
    jmp .L4
.L407:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19578__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L408
    lea rax, [jlso_f74ba6ecf8b477d85ed6]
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
    jz .L409
    jmp .L4
.L409:
    jmp .L410
.L408:
    cmp qword [g_jexc], 0
    je .L411
    jmp .L4
.L411:
.L410:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19578__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19578__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L412
    jmp .L4
.L412:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19592__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L413
    lea rax, [jlso_34b1f5f7a7c0e12a08af]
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
    jz .L414
    jmp .L4
.L414:
    jmp .L415
.L413:
    cmp qword [g_jexc], 0
    je .L416
    jmp .L4
.L416:
.L415:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19592__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19592__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L417
    jmp .L4
.L417:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19606__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L418
    lea rax, [jlso_7131c06da8028fea41b6]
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
    jz .L419
    jmp .L4
.L419:
    jmp .L420
.L418:
    cmp qword [g_jexc], 0
    je .L421
    jmp .L4
.L421:
.L420:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19606__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19606__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L422
    jmp .L4
.L422:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19620__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L423
    lea rax, [jlso_a0b7d541e57f33169433]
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
    jz .L424
    jmp .L4
.L424:
    jmp .L425
.L423:
    cmp qword [g_jexc], 0
    je .L426
    jmp .L4
.L426:
.L425:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19620__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19620__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L427
    jmp .L4
.L427:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19634__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L428
    lea rax, [jlso_483ebad671f7b6bd57f0]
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
    jz .L429
    jmp .L4
.L429:
    jmp .L430
.L428:
    cmp qword [g_jexc], 0
    je .L431
    jmp .L4
.L431:
.L430:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19634__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19634__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L432
    jmp .L4
.L432:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19699__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L433
    lea rax, [jlso_0aad7c55d26ab7688b4b]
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
    jz .L434
    jmp .L4
.L434:
    jmp .L435
.L433:
    cmp qword [g_jexc], 0
    je .L436
    jmp .L4
.L436:
.L435:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19699__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19699__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L437
    jmp .L4
.L437:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L438
    lea rax, [jlso_b3f68f40c9472c068866]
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
    jz .L439
    jmp .L4
.L439:
    jmp .L440
.L438:
    cmp qword [g_jexc], 0
    je .L441
    jmp .L4
.L441:
.L440:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L442
    jmp .L4
.L442:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19833__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L443
    lea rax, [jlso_9e862f7cad7cedabcd98]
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
    jz .L444
    jmp .L4
.L444:
    jmp .L445
.L443:
    cmp qword [g_jexc], 0
    je .L446
    jmp .L4
.L446:
.L445:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19833__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19833__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L447
    jmp .L4
.L447:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19855__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L448
    lea rax, [jlso_8bb</xsl:text><xsl:value-of select="$node17439"/><xsl:text>b1cf54bcfd99]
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
    jz .L449
    jmp .L4
.L449:
    jmp .L450
.L448:
    cmp qword [g_jexc], 0
    je .L451
    jmp .L4
.L451:
.L450:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19855__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19855__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L452
    jmp .L4
.L452:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19948__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L453
    lea rax, [jlso_db6d492f908ea2945375]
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
    jz .L454
    jmp .L4
.L454:
    jmp .L455
.L453:
    cmp qword [g_jexc], 0
    je .L456
    jmp .L4
.L456:
.L455:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_19948__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_19948__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L457
    jmp .L4
.L457:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20010__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L458
    lea rax, [jlso_7f27b7c3f363c10d41d3]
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
    jz .L459
    jmp .L4
.L459:
    jmp .L460
.L458:
    cmp qword [g_jexc], 0
    je .L461
    jmp .L4
.L461:
.L460:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20010__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20010__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L462
    jmp .L4
.L462:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
</xsl:text>
</xsl:template>

<xsl:template name="fragment18">
<xsl:text>    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20072__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L463
    lea rax, [jlso_b667b06f1fd26c3d2390]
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
    jz .L464
    jmp .L4
.L464:
    jmp .L465
.L463:
    cmp qword [g_jexc], 0
    je .L466
    jmp .L4
.L466:
.L465:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20072__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20072__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L467
    jmp .L4
.L467:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20094__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L468
    lea rax, [jlso_f2876656d04171f2e883]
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
    jz .L469
    jmp .L4
.L469:
    jmp .L470
.L468:
    cmp qword [g_jexc], 0
    je .L471
    jmp .L4
.L471:
.L470:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20094__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20094__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L472
    jmp .L4
.L472:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20168__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L473
    lea rax, [jlso_4b09c9bc384eb4214a52]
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
    jz .L474
    jmp .L4
.L474:
    jmp .L475
.L473:
    cmp qword [g_jexc], 0
    je .L476
    jmp .L4
.L476:
.L475:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20168__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20168__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L477
    jmp .L4
.L477:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20182__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L478
    lea rax, [jlso_1ff6b515ed5bdf322f71]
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
    jz .L479
    jmp .L4
.L479:
    jmp .L480
.L478:
    cmp qword [g_jexc], 0
    je .L481
    jmp .L4
.L481:
.L480:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20182__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20182__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L482
    jmp .L4
.L482:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20196__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L483
    lea rax, [jlso_f78159e61f4e69220ca3]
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
    jz .L484
    jmp .L4
.L484:
    jmp .L485
.L483:
    cmp qword [g_jexc], 0
    je .L486
    jmp .L4
.L486:
.L485:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20196__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20196__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L487
    jmp .L4
.L487:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L488
    lea rax, [jlso_bfbcd8fbb0de060f75b1]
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
    jz .L489
    jmp .L4
.L489:
    jmp .L490
.L488:
    cmp qword [g_jexc], 0
    je .L491
    jmp .L4
.L491:
.L490:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L492
    jmp .L4
.L492:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20232__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L493
    lea rax, [jlso_166d6cc0d5229122bd5f]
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
    jz .L494
    jmp .L4
.L494:
    jmp .L495
.L493:
    cmp qword [g_jexc], 0
    je .L496
    jmp .L4
.L496:
.L495:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20232__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20232__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L497
    jmp .L4
.L497:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20282__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L498
    lea rax, [jlso_7f5dfbadbca98c6b8bed]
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
    jz .L499
    jmp .L4
.L499:
    jmp .L500
.L498:
    cmp qword [g_jexc], 0
    je .L501
    jmp .L4
.L501:
.L500:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20282__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20282__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L502
    jmp .L4
.L502:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20296__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L503
    lea rax, [jlso_046543c8b5b48b798f02]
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
    jz .L504
    jmp .L4
.L504:
    jmp .L505
.L503:
    cmp qword [g_jexc], 0
    je .L506
    jmp .L4
.L506:
.L505:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20296__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20296__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L507
    jmp .L4
.L507:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L508
    lea rax, [jlso_313a5702a0b3e2cfe97f]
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
    jz .L509
    jmp .L4
.L509:
    jmp .L510
.L508:
    cmp qword [g_jexc], 0
    je .L511
    jmp .L4
.L511:
.L510:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L512
    jmp .L4
.L512:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20328__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L513
    lea rax, [jlso_5d95e178752a85429497]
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
    jz .L514
    jmp .L4
.L514:
    jmp .L515
.L513:
    cmp qword [g_jexc], 0
    je .L516
    jmp .L4
.L516:
.L515:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20328__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20328__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L517
    jmp .L4
.L517:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
</xsl:text>
</xsl:template>

<xsl:template name="fragment20">
<xsl:text>    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20378__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L518
    lea rax, [jlso_9439fad9b32fe708d803]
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
    jz .L519
    jmp .L4
.L519:
    jmp .L520
.L518:
    cmp qword [g_jexc], 0
    je .L521
    jmp .L4
.L521:
.L520:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20378__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20378__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L522
    jmp .L4
.L522:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20392__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L523
    lea rax, [jlso_7907914088d08936bfc0]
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
    jz .L524
    jmp .L4
.L524:
    jmp .L525
.L523:
    cmp qword [g_jexc], 0
    je .L526
    jmp .L4
.L526:
.L525:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20392__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20392__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L527
    jmp .L4
.L527:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20406__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L528
    lea rax, [jlso_fc0ea757d2cec93ed0b8]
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
    jz .L529
    jmp .L4
.L529:
    jmp .L530
.L528:
    cmp qword [g_jexc], 0
    je .L531
    jmp .L4
.L531:
.L530:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20406__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20406__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L532
    jmp .L4
.L532:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20437__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L533
    lea rax, [jlso_568ca828d161cc002521]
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
    jz .L534
    jmp .L4
.L534:
    jmp .L535
.L533:
    cmp qword [g_jexc], 0
    je .L536
    jmp .L4
.L536:
.L535:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20437__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20437__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L537
    jmp .L4
.L537:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20478__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L538
    lea rax, [jlso_0ab37b1e939a5c38d72b]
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
    jz .L539
    jmp .L4
.L539:
    jmp .L540
.L538:
    cmp qword [g_jexc], 0
    je .L541
    jmp .L4
.L541:
.L540:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20478__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20478__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L542
    jmp .L4
.L542:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20525__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L543
    lea rax, [jlso_aa45626d36cdee379977]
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
    jz .L544
    jmp .L4
.L544:
    jmp .L545
.L543:
    cmp qword [g_jexc], 0
    je .L546
    jmp .L4
.L546:
.L545:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment21">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_NODE_20525__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20525__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L547
    jmp .L4
.L547:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20566__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L548
    lea rax, [jlso_594c00594315ab4f230c]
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
    jz .L549
    jmp .L4
.L549:
    jmp .L550
.L548:
    cmp qword [g_jexc], 0
    je .L551
    jmp .L4
.L551:
.L550:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20566__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20566__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L552
    jmp .L4
.L552:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20580__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L553
    lea rax, [jlso_ba35e405fa906be91291]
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
    jz .L554
    jmp .L4
.L554:
    jmp .L555
.L553:
    cmp qword [g_jexc], 0
    je .L556
    jmp .L4
.L556:
.L555:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20580__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20580__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L557
    jmp .L4
.L557:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20627__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L558
    lea rax, [jlso_2dc08c28968b35e0304e]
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
    jz .L559
    jmp .L4
.L559:
    jmp .L560
.L558:
    cmp qword [g_jexc], 0
    je .L561
    jmp .L4
.L561:
.L560:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20627__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20627__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L562
    jmp .L4
.L562:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20641__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L563
    lea rax, [jlso_01add27c69bf9e8729d1]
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
    jz .L564
    jmp .L4
.L564:
    jmp .L565
.L563:
    cmp qword [g_jexc], 0
    je .L566
    jmp .L4
.L566:
.L565:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20641__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20641__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L567
    jmp .L4
.L567:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20655__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L568
    lea rax, [jlso_19da2999a96d8e6143ff]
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
    jz .L569
    jmp .L4
.L569:
    jmp .L570
.L568:
    cmp qword [g_jexc], 0
    je .L571
    jmp .L4
.L571:
.L570:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20655__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20655__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L572
    jmp .L4
.L572:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20673__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    setne al
    movzx eax, al
</xsl:text>
</xsl:template>

<xsl:template name="fragment22">
<xsl:text>    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L573
    lea rax, [jlso_f8031b4a12589274795e]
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
    jz .L574
    jmp .L4
.L574:
    jmp .L575
.L573:
    cmp qword [g_jexc], 0
    je .L576
    jmp .L4
.L576:
.L575:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20673__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20673__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L577
    jmp .L4
.L577:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20767__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L578
    lea rax, [jlso_4266eeaec46dd5da56ba]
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
    jz .L579
    jmp .L4
.L579:
    jmp .L580
.L578:
    cmp qword [g_jexc], 0
    je .L581
    jmp .L4
.L581:
.L580:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20767__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20767__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L582
    jmp .L4
.L582:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20789__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L583
    lea rax, [jlso_c832d61ff5504d8e0717]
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
    jz .L584
    jmp .L4
.L584:
    jmp .L585
.L583:
    cmp qword [g_jexc], 0
    je .L586
    jmp .L4
.L586:
.L585:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20789__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20789__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L587
    jmp .L4
.L587:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20810__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L588
    lea rax, [jlso_97d864e1ac8c91199543]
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
    jz .L589
    jmp .L4
.L589:
    jmp .L590
.L588:
    cmp qword [g_jexc], 0
    je .L591
    jmp .L4
.L591:
.L590:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20810__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20810__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L592
    jmp .L4
.L592:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20847__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L593
    lea rax, [jlso_fce6ede0e8b9923535cc]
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
    jz .L594
    jmp .L4
.L594:
    jmp .L595
.L593:
    cmp qword [g_jexc], 0
    je .L596
    jmp .L4
.L596:
.L595:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20847__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20847__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L597
    jmp .L4
.L597:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20901__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L598
    lea rax, [jlso_758aa941219ddae320fe]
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
    jz .L599
    jmp .L4
.L599:
    jmp .L600
.L598:
    cmp qword [g_jexc], 0
    je .L601
    jmp .L4
.L601:
.L600:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20901__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20901__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment23">
<xsl:text>    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L602
    jmp .L4
.L602:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20915__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L603
    lea rax, [jlso_14d8a1c8f3ea41b1ea55]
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
    jz .L604
    jmp .L4
.L604:
    jmp .L605
.L603:
    cmp qword [g_jexc], 0
    je .L606
    jmp .L4
.L606:
.L605:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20915__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20915__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L607
    jmp .L4
.L607:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20929__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L608
    lea rax, [jlso_71ac7ddfab0ccf9f3aed]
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
    jz .L609
    jmp .L4
.L609:
    jmp .L610
.L608:
    cmp qword [g_jexc], 0
    je .L611
    jmp .L4
.L611:
.L610:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20929__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20929__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L612
    jmp .L4
.L612:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20947__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L613
    lea rax, [jlso_3ba3825f5b9e0d12d58c]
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
    jz .L614
    jmp .L4
.L614:
    jmp .L615
.L613:
    cmp qword [g_jexc], 0
    je .L616
    jmp .L4
.L616:
.L615:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20947__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20947__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L617
    jmp .L4
.L617:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20965__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L618
    lea rax, [jlso_451fae13ad01d39b9382]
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
    jz .L619
    jmp .L4
.L619:
    jmp .L620
.L618:
    cmp qword [g_jexc], 0
    je .L621
    jmp .L4
.L621:
.L620:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_20965__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_20965__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L622
    jmp .L4
.L622:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21037__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L623
    lea rax, [jlso_a3a3b90e686e6fa512e6]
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
    jz .L624
    jmp .L4
.L624:
    jmp .L625
.L623:
    cmp qword [g_jexc], 0
    je .L626
    jmp .L4
.L626:
.L625:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21037__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_21037__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L627
    jmp .L4
.L627:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L628
    lea rax, [jlso_428fbaf2f703da120ebf]
    shr rax, 3
    push rax
    call f_RuntimeException__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jthrow ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment24">
<xsl:text>    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L629
    jmp .L4
.L629:
    jmp .L630
.L628:
    cmp qword [g_jexc], 0
    je .L631
    jmp .L4
.L631:
.L630:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L632
    jmp .L4
.L632:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21100__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L633
    lea rax, [jlso_de358235cb60d783b5a8]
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
    jz .L634
    jmp .L4
.L634:
    jmp .L635
.L633:
    cmp qword [g_jexc], 0
    je .L636
    jmp .L4
.L636:
.L635:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21100__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_21100__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L637
    jmp .L4
.L637:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21224__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L638
    lea rax, [jlso_edff5f7c57794a94e972]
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
    jz .L639
    jmp .L4
.L639:
    jmp .L640
.L638:
    cmp qword [g_jexc], 0
    je .L641
    jmp .L4
.L641:
.L640:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21224__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_21224__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L642
    jmp .L4
.L642:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21272__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L643
    lea rax, [jlso_f7f4394ebf9ba59a4759]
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
    jz .L644
    jmp .L4
.L644:
    jmp .L645
.L643:
    cmp qword [g_jexc], 0
    je .L646
    jmp .L4
.L646:
.L645:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21272__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_21272__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L647
    jmp .L4
.L647:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21290__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L648
    lea rax, [jlso_00874dc10cd9dbbe5725]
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
    jz .L649
    jmp .L4
.L649:
    jmp .L650
.L648:
    cmp qword [g_jexc], 0
    je .L651
    jmp .L4
.L651:
.L650:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_21290__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_21290__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD0Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L652
    jmp .L4
.L652:
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_commonStrings ; jsig I&gt;I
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
    jz .L653
    jmp .L4
.L653:
    push qword [rbp-24]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L4
    jmp .L3
.L4:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L654
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L654
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationActionGDNodes__uget_commonStrings ; jsig I&gt;I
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment25">
<xsl:text>    add rsp, 8
    test rax, rax
    jz .L655
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L655:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L654:
    cmp qword [g_jexc], 0
    je .L656
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L656:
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
f_GD0SpecialAnimationActionGDNodes__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0SpecialAnimationActionGDNodes__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0SpecialAnimationActionGDNodes
    push jsize_GD0SpecialAnimationActionGDNodes
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0SpecialAnimationActionGDNodes__init_0 ; jsig I&gt;I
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

<xsl:template name="fragment26">
<xsl:text>;objectsGroupsAsString=,
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD1SpecialAnimationActionGDNodes extends SpecialAnimation
; jfield GD1SpecialAnimationActionGDNodes gdUtil gameGlobals gdExtensionGDNodes abeClientInformation
; jreflect GD1SpecialAnimationActionGDNodes gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals gdExtensionGDNodes:18:GDExtensionGDNodes abeClientInformation:18:AbeClientInformationInterface
; jfref GD1SpecialAnimationActionGDNodes gdUtil:GDUtil gameGlobals:GDGameGlobals gdExtensionGDNodes:GDExtensionGDNodes abeClientInformation:AbeClientInformationInterface
section .data
g_GD1SpecialAnimationActionGDNodes__sinit: dq 0
g_GD1SpecialAnimationActionGDNodes__sv_instance: dq 0
section .text
f_GD1SpecialAnimationActionGDNodes__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD1SpecialAnimationActionGDNodes__clinit ; jsig &gt;I
    push qword [g_GD1SpecialAnimationActionGDNodes__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationActionGDNodes__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD1SpecialAnimationActionGDNodes__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD1SpecialAnimationActionGDNodes__sv_instance]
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
f_GD1SpecialAnimationActionGDNodes__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD1SpecialAnimationActionGDNodes__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD1SpecialAnimationActionGDNodes__sinit], 1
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
    lea rax, [g_GD1SpecialAnimationActionGDNodes__sv_instance]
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
f_GD1SpecialAnimationActionGDNodes__initFields: ; jsig I&gt;I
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
    call f_GD1SpecialAnimationActionGDNodes__uset_gdUtil ; jsig II&gt;I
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
    call f_GD1SpecialAnimationActionGDNodes__uset_gameGlobals ; jsig II&gt;I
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
    call f_GDExtensionGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationActionGDNodes__uset_gdExtensionGDNodes ; jsig II&gt;I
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
    call f_GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION ; jsig &gt;I
    push rax
    call f_jcast_AbeClientInformationInterface ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationActionGDNodes__uset_abeClientInformation ; jsig II&gt;I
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
f_GD1SpecialAnimationActionGDNodes__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD1SpecialAnimationActionGDNodes__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD1SpecialAnimationActionGDNodes__sget_instance ; jsig &gt;I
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
    call f_GD1SpecialAnimationActionGDNodes__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationActionGDNodes__sset_instance ; jsig I&gt;I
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
    call f_GD1SpecialAnimationActionGDNodes__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD1SpecialAnimationActionGDNodes ; jsig I&gt;I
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
; jstr b1e650469244866d00c9 5 50 50 50 54 54
; jstr 881ed6c07e3937bfb517 5 50 50 50 56 52
; jstr 078824f61bdddc24314e 5 50 50 51 48 50
; jstr cafdafe6c5bd3f64d1fc 5 50 50 51 50 48
; jstr 6266857b296a31d5f573 5 50 50 51 51 56
; jstr ca9b70ac2084ff5d6300 5 50 50 52 48 54
; jstr a1f7cca99f35b3d335e3 5 50 50 52 52 48
f_GD1SpecialAnimationActionGDNodes__init_0: ; jsig I&gt;I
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
    call f_GD1SpecialAnimationActionGDNodes__initFields ; jsig I&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_commonStrings ; jsig I&gt;I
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
    mov [rbp-32], rax
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L4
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
    jmp .L4
.L7:
    call f_GDGlobalSpecialAnimationImageResources__s_getInstanceOrCreate_0 ; jsig &gt;I
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L4
.L8:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22266__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L9
    lea rax, [jlso_b1e650469244866d00c9]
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
    jz .L10
    jmp .L4
.L10:
    jmp .L11
.L9:
    cmp qword [g_jexc], 0
    je .L12
    jmp .L4
.L12:
.L11:
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment27">
<xsl:text>    add rsp, 8
    push rax
    call f_jgetf_NODE_22266__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_22266__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD1Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L4
.L13:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22284__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L14
    lea rax, [jlso_881ed6c07e3937bfb517]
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
    jz .L15
    jmp .L4
.L15:
    jmp .L16
.L14:
    cmp qword [g_jexc], 0
    je .L17
    jmp .L4
.L17:
.L16:
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22284__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_22284__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD1Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    jmp .L4
.L18:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22302__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L19
    lea rax, [jlso_078824f61bdddc24314e]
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
    jz .L20
    jmp .L4
.L20:
    jmp .L21
.L19:
    cmp qword [g_jexc], 0
    je .L22
    jmp .L4
.L22:
.L21:
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22302__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_22302__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD1Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    jmp .L4
.L23:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22320__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L24
    lea rax, [jlso_cafdafe6c5bd3f64d1fc]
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
    jz .L25
    jmp .L4
.L25:
    jmp .L26
.L24:
    cmp qword [g_jexc], 0
    je .L27
    jmp .L4
.L27:
.L26:
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22320__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_22320__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD1Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L28
    jmp .L4
.L28:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22338__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L29
    lea rax, [jlso_6266857b296a31d5f573]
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
    jz .L30
    jmp .L4
.L30:
    jmp .L31
.L29:
    cmp qword [g_jexc], 0
    je .L32
    jmp .L4
.L32:
.L31:
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22338__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_22338__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD1Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L33
    jmp .L4
.L33:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22406__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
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
    jz .L34
    lea rax, [jlso_ca9b70ac2084ff5d6300]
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
    jz .L35
    jmp .L4
.L35:
    jmp .L36
.L34:
    cmp qword [g_jexc], 0
    je .L37
    jmp .L4
.L37:
.L36:
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22406__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1Action1GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_22406__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD1Action1GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L38
    jmp .L4
.L38:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22440__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aget ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    setne al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment28">
<xsl:text>    add rsp, 16
    test rax, rax
    jz .L39
    lea rax, [jlso_a1f7cca99f35b3d335e3]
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
    jz .L40
    jmp .L4
.L40:
    jmp .L41
.L39:
    cmp qword [g_jexc], 0
    je .L42
    jmp .L4
.L42:
.L41:
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_nodeArray__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NODE_22440__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1Action0GDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NODE_22440__of_org_dallbinary_dgame_dcanvas_dnode_daction_dGD1Action0GDNodes ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L43
    jmp .L4
.L43:
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_commonStrings ; jsig I&gt;I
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
    jz .L44
    jmp .L4
.L44:
    push qword [rbp-24]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L4
    jmp .L3
.L4:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L45
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L45
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationActionGDNodes__uget_commonStrings ; jsig I&gt;I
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
    jz .L46
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L46:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L45:
    cmp qword [g_jexc], 0
    je .L47
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L47:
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
f_GD1SpecialAnimationActionGDNodes__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD1SpecialAnimationActionGDNodes__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1SpecialAnimationActionGDNodes
    push jsize_GD1SpecialAnimationActionGDNodes
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD1SpecialAnimationActionGDNodes__init_0 ; jsig I&gt;I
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
