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
<xsl:when test="true()"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameMIDlet</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
;
; By agreeing to this license you and any business entity you represent are
; legally bound to the AllBinary Open License Version 1 legal agreement.
;
; You may obtain the AllBinary Open License Version 1 legal agreement from
; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;
; Created By: Travis Berthelot
;
; Generated Code Do Not Modify
; jpackage org.allbinary.game

; jclass GDGameMIDlet extends SpecialDemoGameMidlet
; jfield GDGameMIDlet gameTickTimeDelayHelper gameGlobalsFactory
; jreflect GDGameMIDlet gameTickTimeDelayHelper:18:GameTickTimeDelayHelper gameGlobalsFactory:18:GameGlobalsFactory
; jfref GDGameMIDlet gameTickTimeDelayHelper:GameTickTimeDelayHelper gameGlobalsFactory:GameGlobalsFactory
section .data
g_GDGameMIDlet__sinit: dq 0
section .text
f_GDGameMIDlet__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDGameMIDlet__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDGameMIDlet__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_SpecialDemoGameMidlet__clinit ; jsig &gt;I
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
f_GDGameMIDlet__initFields: ; jsig I&gt;I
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
    call f_GameTickTimeDelayHelperFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameMIDlet__uset_gameTickTimeDelayHelper ; jsig II&gt;I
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
    call f_GameGlobalsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameMIDlet__uset_gameGlobalsFactory ; jsig II&gt;I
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
; jstr bc7542ab4b8a17c4dd36 6 71 114 111 117 112 32
f_GDGameMIDlet__init_1: ; jsig II&gt;I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    push qword [rbp-16]
    call f_LicenseLoadingTypeFactory__s_getIntance_0 ; jsig &gt;I
    push rax
    call f_jgetf_OTHER ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_LicensedDemoSetupFactory__new_0 ; jsig &gt;I
    push rax
    call f_LicenseCheckRunnableFactory__new_0 ; jsig &gt;I
    push rax
    call f_SpecialDemoGameMidlet__init_4 ; jsig IIIII&gt;I
    add rsp, 40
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
    call f_GDGameMIDlet__initFields ; jsig I&gt;I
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
    mov rax, 26
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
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
    lea rax, [jlso_bc7542ab4b8a17c4dd36]
    shr rax, 3
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    call f_StringMaker__new_0 ; jsig &gt;I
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
    xor eax, eax
    mov [rbp-56], rax
    mov rax, 1
    mov [rbp-64], rax
.L5:
    cmp qword [rbp-64], 0
    jnz .L7
    mov rax, [rbp-56]
    add rax, 1
    movsxd rax, eax
    mov [rbp-56], rax
.L7:
    mov qword [rbp-64], 0
    mov rax, [rbp-56]
    cmp rax, [rbp-24]
    jl .L8
    jmp .L6
.L8:
    push qword [rbp-48]
    push 0
    push qword [rbp-48]
    call f_jm_length_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_delete_2__hII ; jsig III&gt;I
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
    push qword [rbp-32]
    push qword [rbp-56]
    push qword [rbp-48]
    push qword [rbp-40]
    call f_jm_append_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-56]
    call f_jm_appendint_1__hI ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_toString_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_aset ; jsig III&gt;I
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
    jmp .L5
.L6:
    call f_GroupFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    mov rax, [rbp-24]
    movsx rax, ax
    push rax
    push qword [rbp-32]
    call f_jm_init_2__hIA__xshort_StringA ; jsig III&gt;I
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
    call f_GroupLayerManagerListener__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp-24]
    call f_jm_init_1__hI ; jsig II&gt;I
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
    call f_OpenGLESImageExclusionUtil__s_getInstance_0 ; jsig &gt;I
    mov [rbp-56], rax
    push qword [rbp-56]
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
f_GDGameMIDlet__new_1: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDGameMIDlet__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GDGameMIDlet
    push jsize_GDGameMIDlet
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GDGameMIDlet__init_1 ; jsig II&gt;I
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
f_GDGameMIDlet__m_getHelpPaintable_0: ; jsig I&gt;I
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
    call f_GDGameInputMappingHelpPaintable__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameMIDlet__m_createDemoGameCanvasRunnableInterface_0: ; jsig I&gt;I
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
    call f_jm_createGDGamePhase1CanvasRunnableInterface_0 ; jsig I&gt;I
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
f_GDGameMIDlet__m_createGDGamePhase1CanvasRunnableInterface_0: ; jsig I&gt;I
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
    call f_GDGameMIDlet__uget_abeClientInformation ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_jm_createGameLayerManager_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGamePhase1Canvas__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameMIDlet__m_createGDGamePhase1CanvasRunnableInterface_1__pO__xAllBinaryGameLayerManager: ; jsig II&gt;I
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
    call f_GDGameMIDlet__uget_abeClientInformation ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-16]
    call f_GDGamePhase1Canvas__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 7ffcc9b87ca8e85e1251 21 115 101 116 71 68 71 97 109 101 80 104 97 115 101 49 67 97 110 118 97 115
f_GDGameMIDlet__m_setGDGamePhase1CanvasRunnableInterface_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp+16]
    call f_GDGameMIDlet__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameMIDlet__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    lea rax, [jlso_7ffcc9b87ca8e85e1251]
    shr rax, 3
    push rax
    call f_jm_putF_3__hUOS ; jsig IIII&gt;I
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
    jmp .ret
.L1:
    call f_ProgressCanvasFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_start_0 ; jsig I&gt;I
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
    call f_jm_getStartStateHashtable_0 ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+16]
    call f_StdUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NULL_TABLE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setStartStateHashtable_1__hU ; jsig II&gt;I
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
    call f_PrimaryThreadPool__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    push qword [rbp-16]
    call f_GDGamePhase1CanvasRunnable__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_runTask_1__hO__xGDGamePhase1CanvasRunnable ; jsig II&gt;I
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
f_GDGameMIDlet__m_createGameCanvasRunnable_1__pO__xAllBinaryGameLayerManager: ; jsig II&gt;I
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
    push qword [rbp-16]
    call f_jm_createGDGameTitleCanvasRunnableInterface_1__hO__xAllBinaryGameLayerManager ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameMIDlet__m_createGDGameTitleCanvasRunnableInterface_0: ; jsig I&gt;I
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
    call f_GDGameMIDlet__uget_abeClientInformation ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_jm_createGameLayerManager_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGameTitleCanvas__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameMIDlet__m_createGDGameTitleCanvasRunnableInterface_1__pO__xAllBinaryGameLayerManager: ; jsig II&gt;I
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
    call f_GDGameMIDlet__uget_abeClientInformation ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp-16]
    call f_GDGameTitleCanvas__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 8652950df896b7e6969f 20 115 101 116 71 68 71 97 109 101 84 105 116 108 101 67 97 110 118 97 115
f_GDGameMIDlet__m_setGDGameTitleCanvasRunnableInterface_0: ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GDGameMIDlet__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameMIDlet__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    lea rax, [jlso_8652950df896b7e6969f]
    shr rax, 3
    push rax
    call f_jm_putF_3__hUOS ; jsig IIII&gt;I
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
    jmp .ret
.L1:
    call f_ProgressCanvasFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_start_0 ; jsig I&gt;I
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
    call f_jm_getStartStateHashtable_0 ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+16]
    call f_StdUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_NULL_TABLE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setStartStateHashtable_1__hU ; jsig II&gt;I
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
    call f_PrimaryThreadPool__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    push qword [rbp-16]
    call f_GDGameTitleCanvasRunnable__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jm_runTask_1__hO__xGDGameTitleCanvasRunnable ; jsig II&gt;I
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
f_GDGameMIDlet__m_createHighScoresCanvas_0: ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_jm_createGameLayerManager_0 ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp-8]
    push qword [rbp+16]
    push qword [rbp-16]
    push qword [rbp-16]
    call f_jm_getGameInfo_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_HighScoresPaintable__new_0 ; jsig &gt;I
    push rax
    call f_NoHighScoresFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_HighScoresCanvasNoInputProcessorFactory__new_0 ; jsig &gt;I
    push rax
    call f_HighScoresCanvas__new_6 ; jsig IIIIII&gt;I
    add rsp, 48
    push rax
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr a71339357d4ed5b91882 42 42 42 42 42 42 42 42 42 42 42 42 42 42 42 42 42 42 42 68 101 109 111 32 76 101 118 101 108 32 76 105 109 105 116 101 100 32 84 111 58 32 54
; jstr eb0196acf02bf556dda8 11 103 101 116 77 97 120 76 101 118 101 108
f_GDGameMIDlet__m_getHighestLevel_0: ; jsig I&gt;I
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
    lea rax, [jlso_a71339357d4ed5b91882]
    shr rax, 3
    push rax
    push qword [rbp+16]
    lea rax, [jlso_eb0196acf02bf556dda8]
    shr rax, 3
    push rax
    call f_PreLogUtil__s_put_3__hSOS ; jsig III&gt;I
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
    push qword [rbp-8]
    call f_LicenseLevelUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameLayerManager__sget_MAX_LEVEL ; jsig &gt;I
    push rax
    push 6
    call f_jm_getMaxLevel_2__hII ; jsig III&gt;I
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
f_GDGameMIDlet__m_createGameLayerManager_0: ; jsig I&gt;I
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
    call f_GameTypeFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_SINGLE_PLAYER ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GameMode__sget_SERVER ; jsig &gt;I
    push rax
    call f_PlayerTypesFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_PLAYER_TYPE_ONE ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_jm_getHighestLevel_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_GameInfo__new_5 ; jsig IIIII&gt;I
    add rsp, 40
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
    call f_BasicColorFactory__s_getInstance_0 ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    add rsp, 8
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
    call f_jgetf_BLACK ; jsig I&gt;I
    add rsp, 8
    mov [rbp-32], rax
    push qword [rbp-32]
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
    push qword [rbp-24]
    call f_jgetf_WHITE ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp-32]
    push qword [rbp-40]
    push qword [rbp-16]
    call f_GDGameLayerManager__new_3 ; jsig III&gt;I
    add rsp, 24
    push rax
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr 701a8d62a0bcc7571d11 51 109 101 100 105 97 83 104 117 116 100 111 119 110 32 45 32 112 111 115 116 83 116 111 112 71 97 109 101 67 97 110 118 97 115 82 117 110 110 97 98 108 101 73 110 116 101 114 102 97 99 101
f_GDGameMIDlet__m_mediaShutdown_0: ; jsig I&gt;I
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
    call f_GDGameMIDlet__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameMIDlet__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    lea rax, [jlso_701a8d62a0bcc7571d11]
    shr rax, 3
    push rax
    call f_jm_putF_3__hUOS ; jsig IIII&gt;I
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
    jmp .ret
.L1:
    call f_EarlySoundsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_AllBinaryMediaManagerShutdown__s_shutdown_1__hU ; jsig I&gt;I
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
    call f_GDGameSoundsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_AllBinaryMediaManagerShutdown__s_shutdown_1__hO__xSoundsFactoryInterface ; jsig I&gt;I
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
    call f_GDGameMIDlet__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameMIDlet__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    lea rax, [jlso_701a8d62a0bcc7571d11]
    shr rax, 3
    push rax
    call f_jm_putF_3__hUOS ; jsig IIII&gt;I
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
f_GDGameMIDlet__m_setDisplay_1__pO__xDisplayable: ; jsig II&gt;I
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
    call f_GDGameMIDlet__uget_gameGlobalsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_System__s_currentTimeMillis_0 ; jsig &gt;I
    push rax
    call f_jsetf_newDisplaybleTime ; jsig II&gt;I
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
    push qword [rbp+24]
    push qword [rbp-16]
    call f_SpecialDemoGameMidlet__m_setDisplay_1__hO__xDisplayable ; jsig II&gt;I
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
f_GDGameMIDlet__m_startGameCanvasRunnableInterface_0: ; jsig I&gt;I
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
    call f_GDGameMIDlet__uget_gameGlobalsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jsetf_newCanvas ; jsig II&gt;I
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
    call f_SpecialDemoGameMidlet__m_startGameCanvasRunnableInterface_0 ; jsig I&gt;I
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
; jstr 073ecbb3736fdc76ac54 23 83 116 97 114 116 105 110 103 32 71 97 109 101 32 84 111 111 32 79 102 116 101 110
f_GDGameMIDlet__m_commandAction_2__pOO__xCommand_Displayable: ; jsig III&gt;I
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
    call f_GDGameCommandFactory__s_getInstance_0 ; jsig &gt;I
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
    push qword [rbp+32]
    call f_jm_getCurrentDisplayable_0 ; jsig I&gt;I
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
    jmp .L2
.L4:
    push qword [rbp-56]
    call f_jclass ; jsig I&gt;I
    add rsp, 8
    push rax
    push jcid_RunnableCanvas
    call f_jisa ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L5
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-64], rax
    push qword [rbp-56]
    call f_jcast_RunnableCanvas ; jsig I&gt;I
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
    push qword [rbp-72]
    call f_jm_end2_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L2
.L7:
    push qword [rbp-64]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L5:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp-48]
    call f_jgetf_PHASE1_GD_LAYOUT__of_org_dallbinary_dgame_dGDGameCommandFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_equals_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDGameMIDlet__uget_gameStartTimeHelper ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isTimeTNT_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L9
    push qword [rbp+32]
    call f_jm_setGDGamePhase1CanvasRunnableInterface_0 ; jsig I&gt;I
    add rsp, 8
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
    jmp .L13
.L12:
    push qword [rbp+32]
    call f_GDGameMIDlet__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_073ecbb3736fdc76ac54]
    shr rax, 3
    push rax
    push qword [rbp+32]
    call f_MidletStrings__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_COMMAND_ACTION__of_org_dallbinary_dmidlet_dMidletStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOS ; jsig IIII&gt;I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
.L13:
.L11:
    jmp .L15
.L8:
    cmp qword [g_jexc], 0
    je .L16
    jmp .L2
    jmp .L17
.L16:
    push qword [rbp-8]
    push qword [rbp-16]
    push qword [rbp-48]
    call f_jgetf_TITLE_GD_LAYOUT__of_org_dallbinary_dgame_dGDGameCommandFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_equals_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L18
    push qword [rbp-8]
    push qword [rbp+32]
    call f_GDGameMIDlet__uget_gameStartTimeHelper ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isTimeTNT_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L19
    push qword [rbp+32]
    call f_jm_setGDGameTitleCanvasRunnableInterface_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L20
    jmp .L2
.L20:
    jmp .L21
.L19:
    cmp qword [g_jexc], 0
    je .L22
    jmp .L2
    jmp .L23
.L22:
    push qword [rbp+32]
    call f_GDGameMIDlet__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_073ecbb3736fdc76ac54]
    shr rax, 3
    push rax
    push qword [rbp+32]
    call f_MidletStrings__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_COMMAND_ACTION__of_org_dallbinary_dmidlet_dMidletStrings ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    add rsp, 8
    push rax
    call f_jm_putF_3__hSOS ; jsig IIII&gt;I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L24
    jmp .L2
.L24:
.L23:
.L21:
    jmp .L25
.L18:
    cmp qword [g_jexc], 0
    je .L26
    jmp .L2
    jmp .L27
.L26:
    push qword [rbp+32]
    push qword [rbp-16]
    push qword [rbp-24]
    call f_SpecialDemoGameMidlet__m_commandAction_2__hOO__xCommand_Displayable ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L28
    jmp .L2
.L28:
.L27:
.L25:
.L17:
.L15:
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
    je .L29
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L29
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+32]
    call f_GDGameMIDlet__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_GDGameMIDlet__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+32]
    call f_MidletStrings__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_COMMAND_ACTION__of_org_dallbinary_dmidlet_dMidletStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_put_4__hUOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    push qword [rbp-8]
    mov rax, [rbp-16]
    push rax
    call f_GameCommandsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_EXIT_COMMAND ; jsig I&gt;I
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
    jz .L31
    push qword [rbp+32]
    push 0
    call f_jm_exitProgress_1__hZ ; jsig II&gt;I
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
    jmp .L33
.L31:
    cmp qword [g_jexc], 0
    je .L34
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L34:
.L33:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L29:
    cmp qword [g_jexc], 0
    je .L35
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L35:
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
