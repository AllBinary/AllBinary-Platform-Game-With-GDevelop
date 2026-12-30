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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutRunnable</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
; jpackage org.allbinary.game.midlet

; jclass GDGamePhase1CanvasRunnable extends Object implements Runnable
; jfield GDGamePhase1CanvasRunnable logUtil commonStrings demoGameMidlet hashtable startGameMidletEvent
; jreflect GDGamePhase1CanvasRunnable logUtil:20:LogUtil commonStrings:18:CommonStrings demoGameMidlet:18:GDGameMIDlet hashtable:18:ABHashtable startGameMidletEvent:18:DemoGameMidletEvent
; jfref GDGamePhase1CanvasRunnable logUtil:LogUtil commonStrings:CommonStrings demoGameMidlet:GDGameMIDlet hashtable:ABHashtable startGameMidletEvent:DemoGameMidletEvent
section .data
g_GDGamePhase1CanvasRunnable__sinit: dq 0
section .text
f_GDGamePhase1CanvasRunnable__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDGamePhase1CanvasRunnable__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDGamePhase1CanvasRunnable__sinit], 1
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
f_GDGamePhase1CanvasRunnable__initFields: ; jsig I&gt;I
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
    call f_GDGamePhase1CanvasRunnable__uset_logUtil ; jsig II&gt;I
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
    call f_GDGamePhase1CanvasRunnable__uset_commonStrings ; jsig II&gt;I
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
f_GDGamePhase1CanvasRunnable__init_2: ; jsig III&gt;I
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
    push qword [rbp+32]
    call f_GDGamePhase1CanvasRunnable__initFields ; jsig I&gt;I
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
    call f_jcast_GDGameMIDlet ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGamePhase1CanvasRunnable__uset_demoGameMidlet ; jsig II&gt;I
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
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDGamePhase1CanvasRunnable__uset_hashtable ; jsig II&gt;I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp+32]
    call f_DemoGameMidletStateFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_START_GAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_DemoGameMidletEvent__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GDGamePhase1CanvasRunnable__uset_startGameMidletEvent ; jsig II&gt;I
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
f_GDGamePhase1CanvasRunnable__new_2: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDGamePhase1CanvasRunnable__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GDGamePhase1CanvasRunnable
    push jsize_GDGamePhase1CanvasRunnable
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDGamePhase1CanvasRunnable__init_2 ; jsig III&gt;I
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
f_GDGamePhase1CanvasRunnable__m_run_0: ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GDGamePhase1CanvasRunnable__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamePhase1CanvasRunnable__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START_RUNNABLE ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGamePhase1CanvasRunnable__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RUN ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GDGamePhase1CanvasRunnable__uget_demoGameMidlet ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_MyCommandsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_SET_DISPLAYABLE__of_org_dallbinary_dgraphics_ddisplayable_dcommand_dMyCommandsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_ProgressCanvasFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_commandAction_2__hOU ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    push qword [rbp+16]
    call f_GDGamePhase1CanvasRunnable__uget_demoGameMidlet ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_stopGameCanvasRunnableInterface_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    push qword [rbp+16]
    call f_GDGamePhase1CanvasRunnable__uget_demoGameMidlet ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamePhase1CanvasRunnable__uget_demoGameMidlet ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_createGDGamePhase1CanvasRunnableInterface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setGameCanvasRunnableInterface_1__hO ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    push qword [rbp+16]
    call f_GDGamePhase1CanvasRunnable__uget_demoGameMidlet ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getGameCanvasRunnableInterface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamePhase1CanvasRunnable__uget_hashtable ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setLoadStateHashtable_1__hO ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L2
.L7:
    push qword [rbp+16]
    call f_GDGamePhase1CanvasRunnable__uget_demoGameMidlet ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_startGameCanvasRunnableInterface_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    call f_DemoGameMidletEventHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GDGamePhase1CanvasRunnable__uget_startGameMidletEvent ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_fireEvent_1__hO ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    jmp .L2
.L9:
    push qword [rbp+16]
    call f_GDGamePhase1CanvasRunnable__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamePhase1CanvasRunnable__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END_RUNNABLE ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGamePhase1CanvasRunnable__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RUN ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOS ; jsig IIII&gt;I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    jmp .L2
.L10:
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L11
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GDGamePhase1CanvasRunnable__uget_logUtil ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamePhase1CanvasRunnable__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGamePhase1CanvasRunnable__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RUN ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L11:
    cmp qword [g_jexc], 0
    je .L13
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

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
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
; jpackage org.allbinary.game.midlet

; jclass GDGameTitleCanvasRunnable extends Object implements Runnable
; jfield GDGameTitleCanvasRunnable logUtil commonStrings demoGameMidlet hashtable startGameMidletEvent
; jreflect GDGameTitleCanvasRunnable logUtil:20:LogUtil commonStrings:18:CommonStrings demoGameMidlet:18:GDGameMIDlet hashtable:18:ABHashtable startGameMidletEvent:18:DemoGameMidletEvent
; jfref GDGameTitleCanvasRunnable logUtil:LogUtil commonStrings:CommonStrings demoGameMidlet:GDGameMIDlet hashtable:ABHashtable startGameMidletEvent:DemoGameMidletEvent
section .data
g_GDGameTitleCanvasRunnable__sinit: dq 0
section .text
f_GDGameTitleCanvasRunnable__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDGameTitleCanvasRunnable__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDGameTitleCanvasRunnable__sinit], 1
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
f_GDGameTitleCanvasRunnable__initFields: ; jsig I&gt;I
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
    call f_GDGameTitleCanvasRunnable__uset_logUtil ; jsig II&gt;I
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
    call f_GDGameTitleCanvasRunnable__uset_commonStrings ; jsig II&gt;I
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
f_GDGameTitleCanvasRunnable__init_2: ; jsig III&gt;I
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
    push qword [rbp+32]
    call f_GDGameTitleCanvasRunnable__initFields ; jsig I&gt;I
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
    call f_jcast_GDGameMIDlet ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGameTitleCanvasRunnable__uset_demoGameMidlet ; jsig II&gt;I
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
    push qword [rbp+32]
    push qword [rbp-24]
    call f_GDGameTitleCanvasRunnable__uset_hashtable ; jsig II&gt;I
    add rsp, 16
    push qword [rbp+32]
    push qword [rbp+32]
    call f_DemoGameMidletStateFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_START_GAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_DemoGameMidletEvent__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GDGameTitleCanvasRunnable__uset_startGameMidletEvent ; jsig II&gt;I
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
f_GDGameTitleCanvasRunnable__new_2: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDGameTitleCanvasRunnable__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GDGameTitleCanvasRunnable
    push jsize_GDGameTitleCanvasRunnable
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDGameTitleCanvasRunnable__init_2 ; jsig III&gt;I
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
f_GDGameTitleCanvasRunnable__m_run_0: ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GDGameTitleCanvasRunnable__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameTitleCanvasRunnable__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START_RUNNABLE ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameTitleCanvasRunnable__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RUN ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GDGameTitleCanvasRunnable__uget_demoGameMidlet ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_MyCommandsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_SET_DISPLAYABLE__of_org_dallbinary_dgraphics_ddisplayable_dcommand_dMyCommandsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_ProgressCanvasFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_commandAction_2__hOU ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    push qword [rbp+16]
    call f_GDGameTitleCanvasRunnable__uget_demoGameMidlet ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_stopGameCanvasRunnableInterface_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    push qword [rbp+16]
    call f_GDGameTitleCanvasRunnable__uget_demoGameMidlet ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameTitleCanvasRunnable__uget_demoGameMidlet ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_createGDGameTitleCanvasRunnableInterface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setGameCanvasRunnableInterface_1__hO ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    push qword [rbp+16]
    call f_GDGameTitleCanvasRunnable__uget_demoGameMidlet ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getGameCanvasRunnableInterface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameTitleCanvasRunnable__uget_hashtable ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setLoadStateHashtable_1__hO ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L2
.L7:
    push qword [rbp+16]
    call f_GDGameTitleCanvasRunnable__uget_demoGameMidlet ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_startGameCanvasRunnableInterface_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    call f_DemoGameMidletEventHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    call f_GDGameTitleCanvasRunnable__uget_startGameMidletEvent ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_fireEvent_1__hO ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    jmp .L2
.L9:
    push qword [rbp+16]
    call f_GDGameTitleCanvasRunnable__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameTitleCanvasRunnable__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END_RUNNABLE ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameTitleCanvasRunnable__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RUN ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hSOS ; jsig IIII&gt;I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    jmp .L2
.L10:
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L11
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GDGameTitleCanvasRunnable__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    push qword [rbp+16]
    call f_GDGameTitleCanvasRunnable__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameTitleCanvasRunnable__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_RUN ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hSOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L11:
    cmp qword [g_jexc], 0
    je .L13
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

</xsl:text>
</xsl:template>
</xsl:stylesheet>
