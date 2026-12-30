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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGDLayoutCanvas</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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
; jpackage org.allbinary.game.canvas

; jclass GDGamePhase1Canvas extends CombatGameCanvas
; jfield GDGamePhase1Canvas basicColorUtil smallBasicColorCacheFactory imageCache GD_LAYOUT_COLOR WAIT portion gdResources gdNodeStatsFactory stringBuilder specialAnimation tileLayerPaintable gdGameInputProcessor downKeyEventHandler upKeyEventHandler smallIntegerSingletonFactory musicManager abeClientInformation initGameProcessor gamePerformanceInitUpdatePaintable gyroOrientationSensor accelerometerOrientationSensor playerTimeDelayHelper primaryPlayerQueue secondaryPlayerQueue features soundGameFeature
; jreflect GDGamePhase1Canvas basicColorUtil:18:BasicColorUtil smallBasicColorCacheFactory:18:SmallBasicColorCacheFactory imageCache:18:ImageCache GD_LAYOUT_COLOR:18:String WAIT:18:int portion:18:int gdResources:18:GDResources gdNodeStatsFactory:18:BaseGDNodeStats stringBuilder:18:StringMaker specialAnimation:2:SpecialAnimation tileLayerPaintable:2:PaintableInterface gdGameInputProcessor:18:GDGameInputProcessor downKeyEventHandler:18:DownKeyEventHandler upKeyEventHandler:18:UpKeyEventHandler smallIntegerSingletonFactory:18:SmallIntegerSingletonFactory musicManager:18:MusicManager abeClientInformation:18:AbeClientInformationInterface initGameProcessor:18:InitGameProcessor gamePerformanceInitUpdatePaintable:18:InitUpdatePaintable gyroOrientationSensor:18:AllBinaryOrientationSensor accelerometerOrientationSensor:18:AllBinaryOrientationSensor playerTimeDelayHelper:2:TimeDelayHelper primaryPlayerQueue:18:PlayerQueue secondaryPlayerQueue:18:PlayerQueue features:18:Features soundGameFeature:18:GameFeature
; jprim GDGamePhase1Canvas WAIT portion
; jfref GDGamePhase1Canvas basicColorUtil:BasicColorUtil smallBasicColorCacheFactory:SmallBasicColorCacheFactory imageCache:ImageCache GD_LAYOUT_COLOR:String gdResources:GDResources gdNodeStatsFactory:BaseGDNodeStats stringBuilder:StringMaker specialAnimation:SpecialAnimation tileLayerPaintable:PaintableInterface gdGameInputProcessor:GDGameInputProcessor downKeyEventHandler:DownKeyEventHandler upKeyEventHandler:UpKeyEventHandler smallIntegerSingletonFactory:SmallIntegerSingletonFactory musicManager:MusicManager abeClientInformation:AbeClientInformationInterface initGameProcessor:InitGameProcessor gamePerformanceInitUpdatePaintable:InitUpdatePaintable gyroOrientationSensor:AllBinaryOrientationSensor accelerometerOrientationSensor:AllBinaryOrientationSensor playerTimeDelayHelper:TimeDelayHelper primaryPlayerQueue:PlayerQueue secondaryPlayerQueue:PlayerQueue features:Features soundGameFeature:GameFeature
section .data
g_GDGamePhase1Canvas__sinit: dq 0
section .text
f_GDGamePhase1Canvas__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDGamePhase1Canvas__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDGamePhase1Canvas__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_CombatGameCanvas__clinit ; jsig &gt;I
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
; jstr 1745527332747fe36fdf 14 71 68 76 97 121 111 117 116 49 67 111 108 111 114
f_GDGamePhase1Canvas__initFields: ; jsig I&gt;I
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
    call f_BasicColorUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGamePhase1Canvas__uset_basicColorUtil ; jsig II&gt;I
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
    call f_SmallBasicColorCacheFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGamePhase1Canvas__uset_smallBasicColorCacheFactory ; jsig II&gt;I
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
    call f_ImageCacheFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGamePhase1Canvas__uset_imageCache ; jsig II&gt;I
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
    lea rax, [jlso_1745527332747fe36fdf]
    shr rax, 3
    push rax
    call f_GDGamePhase1Canvas__uset_GD_LAYOUT_COLOR ; jsig II&gt;I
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
    call f_GameSpeed__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_getDelay_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGamePhase1Canvas__uset_WAIT ; jsig II&gt;I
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
    push 4
    call f_GDGamePhase1Canvas__uset_portion ; jsig II&gt;I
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
    call f_GDResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGamePhase1Canvas__uset_gdResources ; jsig II&gt;I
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
    call f_GDNodeStatsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGamePhase1Canvas__uset_gdNodeStatsFactory ; jsig II&gt;I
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
    call f_StringMaker__new_0 ; jsig &gt;I
    push rax
    call f_GDGamePhase1Canvas__uset_stringBuilder ; jsig II&gt;I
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
    call f_SpecialAnimation__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGamePhase1Canvas__uset_specialAnimation ; jsig II&gt;I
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
    call f_NullPaintable__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGamePhase1Canvas__uset_tileLayerPaintable ; jsig II&gt;I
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
    call f_GDGameInputProcessor__new_0 ; jsig &gt;I
    push rax
    call f_GDGamePhase1Canvas__uset_gdGameInputProcessor ; jsig II&gt;I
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
    call f_DownKeyEventHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGamePhase1Canvas__uset_downKeyEventHandler ; jsig II&gt;I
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
    call f_UpKeyEventHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGamePhase1Canvas__uset_upKeyEventHandler ; jsig II&gt;I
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
    call f_SmallIntegerSingletonFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGamePhase1Canvas__uset_smallIntegerSingletonFactory ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_InitGameProcessor__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGamePhase1Canvas__uset_initGameProcessor ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GamePerformanceInitUpdatePaintable__new_0 ; jsig &gt;I
    push rax
    call f_GDGamePhase1Canvas__uset_gamePerformanceInitUpdatePaintable ; jsig II&gt;I
    add rsp, 16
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
    call f_GyroSensorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGamePhase1Canvas__uset_gyroOrientationSensor ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    push qword [rbp-8]
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L18:
    push qword [rbp+16]
    call f_AccelerometerSensorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGamePhase1Canvas__uset_accelerometerOrientationSensor ; jsig II&gt;I
    add rsp, 16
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
    push 2000
    call f_TimeDelayHelper__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGamePhase1Canvas__uset_playerTimeDelayHelper ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_PrimaryPlayerQueueFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGamePhase1Canvas__uset_primaryPlayerQueue ; jsig II&gt;I
    add rsp, 16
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
    call f_SecondaryPlayerQueueFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGamePhase1Canvas__uset_secondaryPlayerQueue ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_Features__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGamePhase1Canvas__uset_features ; jsig II&gt;I
    add rsp, 16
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
    call f_GameFeatureFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_SOUND ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGamePhase1Canvas__uset_soundGameFeature ; jsig II&gt;I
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
f_GDGamePhase1Canvas__init_3: ; jsig IIII&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 48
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
    push qword [rbp+40]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_NoHighScoresFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameStaticInitializerFactory__new_0 ; jsig &gt;I
    push rax
    push 0
    call f_CombatGameCanvas__init_5 ; jsig IIIIII&gt;I
    add rsp, 48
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
    push qword [rbp+40]
    call f_GDGamePhase1Canvas__initFields ; jsig I&gt;I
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
    push qword [rbp+40]
    call f_GDGamePhase1Canvas__uget_gdResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jsetf_currentLayoutRequiredTotal__of_org_dallbinary_dgame_dgd_dresource_dGDResources ; jsig II&gt;I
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
    push qword [rbp+40]
    push qword [rbp-16]
    call f_GDGamePhase1Canvas__uset_abeClientInformation ; jsig II&gt;I
    add rsp, 16
    push qword [rbp+40]
    call f_GD0GameMusicFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_soundList__of_org_dallbinary_dmedia_daudio_dGD0GameMusicFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_MusicManagerFactory__s_createMusicManager_1__hO ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGamePhase1Canvas__uset_musicManager ; jsig II&gt;I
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
    push qword [rbp+40]
    call f_jm_cleanupGame_0 ; jsig I&gt;I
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
    call f_LayerManagerEventHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GroupLayerManagerListener__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_addListener_1__hU ; jsig II&gt;I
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
    push qword [rbp+40]
    call f_GDGamePhase1Canvas__uget_smallBasicColorCacheFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDGamePhase1Canvas__uget_basicColorUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push 255
    push 99
    push 99
    push 99
    call f_jm_getARGB_4__hIIII ; jsig IIIII&gt;I
    add rsp, 40
    push rax
    call f_jm_getAndOrCreate_1__hU ; jsig II&gt;I
    add rsp, 16
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp+40]
    call f_GDGamePhase1Canvas__uget_smallBasicColorCacheFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDGamePhase1Canvas__uget_basicColorUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push 255
    mov rax, 255
    push rax
    push qword [rbp-40]
    call f_jgetf_red ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    mov rax, 255
    push rax
    push qword [rbp-40]
    call f_jgetf_green ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    mov rax, 255
    push rax
    push qword [rbp-40]
    call f_jgetf_blue ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_getARGB_4__hIUUU ; jsig IIIII&gt;I
    add rsp, 40
    push rax
    call f_jm_getAndOrCreate_1__hU ; jsig II&gt;I
    add rsp, 16
    mov [rbp-48], rax
    push qword [rbp-48]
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
    push qword [rbp+40]
    call f_GDGamePhase1Canvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jm_setBackgroundBasicColor_1__hO__xBasicColor ; jsig II&gt;I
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
    push qword [rbp+40]
    call f_GDGamePhase1Canvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_setForegroundBasicColor_1__hO__xBasicColor ; jsig II&gt;I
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
f_GDGamePhase1Canvas__new_3: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDGamePhase1Canvas__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GDGamePhase1Canvas
    push jsize_GDGamePhase1Canvas
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__init_3 ; jsig IIII&gt;I
    add rsp, 32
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
f_GDGamePhase1Canvas__m_getInGameMenuBehavior_0: ; jsig I&gt;I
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
    call f_BaseMenuBehavior__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGamePhase1Canvas__m_setProcessGameProcessorInit_0: ; jsig I&gt;I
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
    call f_ProgressCanvasFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_isInGame_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GameProcessor__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setProcessGameProcessor_1__hO__xGameProcessor ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_jm_getMainStateProcessor_0 ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_initGameProcessor ; jsig I&gt;I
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
    jz .L3
    push qword [rbp-8]
    push qword [rbp+16]
    call f_jm_getGameState_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_gameStateFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PLAYING_GAME_STATE ; jsig I&gt;I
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
    jz .L4
    push qword [rbp+16]
    push qword [rbp+16]
    call f_jm_getProcessGameProcessor_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setMainStateProcessor_1__hU ; jsig II&gt;I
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
    jmp .L6
.L4:
    cmp qword [g_jexc], 0
    je .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L7:
.L6:
    jmp .L8
.L3:
    cmp qword [g_jexc], 0
    je .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L9:
.L8:
    jmp .L10
.L1:
    cmp qword [g_jexc], 0
    je .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L12
.L11:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_initGameProcessor ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setProcessGameProcessor_1__hO ; jsig II&gt;I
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
.L12:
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
f_GDGamePhase1Canvas__m_setPlayingGameState_0: ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_WAIT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setWait_1__hI ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GDGamePhase1Canvas_1__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setGameSpecificPaintableP_1__hO__xPaintable ; jsig II&gt;I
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
f_GDGamePhase1Canvas__m_open_0: ; jsig I&gt;I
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
    call f_CombatGameCanvas__m_open_0 ; jsig I&gt;I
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
    call f_GDGamePhase1Canvas__uget_specialAnimation ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_open_0 ; jsig I&gt;I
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
f_GDGamePhase1Canvas__m_close_0: ; jsig I&gt;I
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
    call f_CombatGameCanvas__m_close_0 ; jsig I&gt;I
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
    call f_GDGamePhase1Canvas__uget_specialAnimation ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_close_0 ; jsig I&gt;I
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
f_GDGamePhase1Canvas__m_initSpecialPaint_0: ; jsig I&gt;I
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
    call f_CombatGameCanvas__m_initSpecialPaint_0 ; jsig I&gt;I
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
    call f_GameNotificationEventHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    push 0
    call f_jsetf_enabled ; jsig II&gt;I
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
    call f_NullInitUpdatePaintable__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_setStartIntermissionPaintable_1__hO__xInitUpdatePaintable ; jsig II&gt;I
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
; jstr 7b03313833aa9ddadc66 9 109 101 100 105 97 73 110 105 116
f_GDGamePhase1Canvas__m_mediaInit_0: ; jsig I&gt;I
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
    call f_GDGamePhase1Canvas__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    lea rax, [jlso_7b03313833aa9ddadc66]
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
    call f_GDGameSoundsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_AllBinaryMediaManager__s_init_1__hO__xSoundsFactoryInterface ; jsig I&gt;I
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
f_GDGamePhase1Canvas__m_updateTouch_0: ; jsig I&gt;I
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
    call f_GDGamePhase1Canvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getGameInfo_0 ; jsig I&gt;I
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
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr ff8af10b49f5e38c4bb6 21 83 107 105 112 112 105 110 103 32 67 111 110 102 105 103 117 114 97 98 108 101
; jstr 4a582f902df49c8b1af6 16 105 110 105 116 67 111 110 102 105 103 117 114 97 98 108 101
f_GDGamePhase1Canvas__m_initConfigurable_1__pO__xAbeClientInformationInterface: ; jsig II&gt;I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-24], rax
.L1:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    call f_ProgressCanvasFactory__s_getInstance_0 ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    push qword [rbp-8]
    call f_ChangedGameFeatureListener__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_isChanged_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp+24]
    push qword [rbp-16]
    call f_CombatGameCanvas__m_initConfigurable_1__hO__xAbeClientInformationInterface ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    call f_AllBinaryVibration__s_init_0 ; jsig &gt;I
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_portion ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    add rsp, 8
    push rax
    call f_CombatGameCanvas__m_initConfigurablePortion_1__hI ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L2
.L7:
    call f_ChangedGameFeatureListener__s_getInstance_0 ; jsig &gt;I
    push rax
    push 0
    call f_jm_setChanged_1__hZ ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_jm_isRunning_0 ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L10
.L9:
    cmp qword [g_jexc], 0
    je .L11
    jmp .L2
.L11:
.L10:
    jmp .L12
.L4:
    cmp qword [g_jexc], 0
    je .L13
    jmp .L2
    jmp .L14
.L13:
    push qword [rbp-40]
    push 4
    lea rax, [jlso_ff8af10b49f5e38c4bb6]
    shr rax, 3
    push rax
    call f_jm_addNormalPortion_2__hIS ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
.L14:
.L12:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-24]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L16
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    lea rax, [jlso_4a582f902df49c8b1af6]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_put_4__hUOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    push qword [rbp-24]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L16:
    cmp qword [g_jexc], 0
    je .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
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
; jstr 6a885faae1fb2ed052b8 15 77 97 105 110 32 80 114 111 99 101 115 115 111 114 115
; jstr 022122f1088ec4eafd03 17 73 110 105 116 105 97 108 105 122 105 110 103 32 71 97 109 101
; jstr 3786abdda52699ff3acd 5 95 105 110 105 116
f_GDGamePhase1Canvas__m_threadInit_0: ; jsig I&gt;I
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
    mov rax, 60
    mov [rbp-24], rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_abeClientInformation ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_CombatGameCanvas__m_initApp_1__hO ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_jm_isRunning_0 ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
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
    jmp .L2
.L6:
.L5:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_jm_isInitialized_0 ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L7
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_jm_isRunning_0 ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L9
.L8:
    cmp qword [g_jexc], 0
    je .L10
    jmp .L2
.L10:
.L9:
    call f_ProgressCanvasFactory__s_getInstance_0 ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L2
.L11:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_portion ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_6a885faae1fb2ed052b8]
    shr rax, 3
    push rax
    call f_jm_addNormalPortion_2__hIS ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L2
.L12:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_WAIT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setWait_1__hI ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L2
.L13:
    push qword [rbp+16]
    call f_jm_loadState_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
    call f_Features__s_getInstance_0 ; jsig &gt;I
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L2
.L16:
    call f_GameFeatureFactory__s_getInstance_0 ; jsig &gt;I
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    push qword [rbp-8]
    push qword [rbp-56]
    push qword [rbp-64]
    call f_jgetf_ARTIFICIAL_INTELLEGENCE_PROCESSOR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hU ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L18
    push qword [rbp-48]
    call f_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer__new_0 ; jsig &gt;I
    push rax
    call f_jm_add_1__hO__xOptimizedArtificialIntelligenceLayerProcessorForCollidableLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L2
.L19:
    jmp .L20
.L18:
    cmp qword [g_jexc], 0
    je .L21
    jmp .L2
.L21:
.L20:
    push qword [rbp-8]
    push qword [rbp-56]
    push qword [rbp-64]
    call f_jgetf_GAME_INPUT_LAYER_PROCESSOR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hU ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L22
    push qword [rbp-48]
    call f_OptimizedGameInputLayerProcessorForCollidableLayer__new_0 ; jsig &gt;I
    push rax
    call f_jm_add_1__hO__xOptimizedGameInputLayerProcessorForCollidableLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    jmp .L2
.L23:
    jmp .L24
.L22:
    cmp qword [g_jexc], 0
    je .L25
    jmp .L2
.L25:
.L24:
    push qword [rbp-8]
    push qword [rbp-56]
    push qword [rbp-64]
    call f_jgetf_TICKABLE_LAYER_PROCESSOR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hU ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L26
    push qword [rbp-48]
    call f_OptimizedTickableLayerProcessor__new_0 ; jsig &gt;I
    push rax
    call f_jm_add_1__hO__xOptimizedTickableLayerProcessor ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L27
    jmp .L2
.L27:
    jmp .L28
.L26:
    cmp qword [g_jexc], 0
    je .L29
    jmp .L2
.L29:
.L28:
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_setLayerProcessorList_1__hO__xBasicArrayList ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L30
    jmp .L2
.L30:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_portion ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_022122f1088ec4eafd03]
    shr rax, 3
    push rax
    call f_jm_addNormalPortion_2__hIS ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L31
    jmp .L2
.L31:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L32
.L7:
    cmp qword [g_jexc], 0
    je .L33
    jmp .L2
.L33:
.L32:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_gdGameInputProcessor ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getPlayerGameInput_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addPlayerGameInput_1__hO ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L34
    jmp .L2
.L34:
    push qword [rbp+16]
    push 0
    call f_jm_buildGame_1__hZ__xboolean ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L35
    jmp .L2
.L35:
    call f_FullScreenUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_jm_getCustomCommandListener_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_initOnRun_2__hOU ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L36
    jmp .L2
.L36:
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L37
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L37
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    lea rax, [jlso_3786abdda52699ff3acd]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hUOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L37:
    cmp qword [g_jexc], 0
    je .L39
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L39:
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
; jstr ad57e4e0ff4bd6f3d78d 19 66 117 105 108 100 105 110 103 32 71 97 109 101 32 76 101 118 101 108
; jstr 3a48412d627173829d94 14 83 101 116 32 66 97 99 107 103 114 111 117 110 100
; jstr 38bcf98a9b7db11a1f45 19 69 110 100 105 110 103 32 67 117 115 116 111 109 32 66 117 105 108 100
f_GDGamePhase1Canvas__m_buildGame_1__pZ: ; jsig II&gt;I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimation__s_getInstance_2__hOU ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GDGamePhase1Canvas__uset_specialAnimation ; jsig II&gt;I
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
    call f_jm_setPlayingGameState_0 ; jsig I&gt;I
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getGameInfo_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getCurrentLevel_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_loadResources_1__hU ; jsig II&gt;I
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
    call f_ProgressCanvasFactory__s_getInstance_0 ; jsig &gt;I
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
    mov rax, 30
    mov [rbp-32], rax
    push qword [rbp-8]
    cmp qword [rbp-16], 0
    jz .L6
    push qword [rbp+24]
    call f_jm_isMainCanvas_0 ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    mov eax, 1
    jmp .L7
.L6:
    xor eax, eax
.L7:
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp-24]
    call f_jm_start_0 ; jsig I&gt;I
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
    push qword [rbp+24]
    call f_jm_getCustomCommandListener_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_MyCommandsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_SET_DISPLAYABLE__of_org_dallbinary_dgraphics_ddisplayable_dcommand_dMyCommandsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_commandAction_2__hOO ; jsig III&gt;I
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
    mov qword [rbp-32], 4
    jmp .L10
.L5:
    cmp qword [g_jexc], 0
    je .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
.L10:
    call f_PrimaryPlayerQueueFactory__s_getInstance_0 ; jsig &gt;I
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
    call f_SecondaryPlayerQueueFactory__s_getInstance_0 ; jsig &gt;I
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_jm_isRunning_0 ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L15
.L14:
    cmp qword [g_jexc], 0
    je .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L16:
.L15:
    push qword [rbp-24]
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_portion ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_ad57e4e0ff4bd6f3d78d]
    shr rax, 3
    push rax
    call f_jm_addNormalPortion_2__hIS ; jsig III&gt;I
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
    push qword [rbp+24]
    call f_jm_getLayerManager_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp-40]
    call f_GDGamePhase1LevelBuilder__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_build_0 ; jsig I&gt;I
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
    push qword [rbp-24]
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_portion ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_3a48412d627173829d94]
    shr rax, 3
    push rax
    call f_jm_addNormalPortion_2__hIS ; jsig III&gt;I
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
    push qword [rbp+24]
    call f_jm_isRunning_0 ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L22
.L21:
    cmp qword [g_jexc], 0
    je .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L23:
.L22:
    push qword [rbp-24]
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_portion ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_38bcf98a9b7db11a1f45]
    shr rax, 3
    push rax
    call f_jm_addNormalPortion_2__hIS ; jsig III&gt;I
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getGameInfo_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getGameType_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GameTypeFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_BOT ; jsig I&gt;I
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
    jz .L25
    jmp .L26
.L25:
    cmp qword [g_jexc], 0
    je .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L27:
.L26:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_portion ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_CombatGameCanvas__m_buildGame_1__hI ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+24]
    call f_jm_getStartIntermissionInterface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jm_setEnabled_1__hZ ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_jm_getEndLevelIntermissionInterface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jm_setEnabled_1__hZ ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+24]
    push qword [rbp+24]
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    call f_GDGamePhase1Canvas__uget_gameStateFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PLAYING_GAME_STATE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setGameState_1__hU ; jsig II&gt;I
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
f_GDGamePhase1Canvas__m_setGameState_1__pO__xGameState: ; jsig II&gt;I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    push qword [rbp-16]
    call f_CombatGameCanvas__m_setGameState_1__hO__xGameState ; jsig II&gt;I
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
    call f_IntermissionFactory__s_getInstance_0 ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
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
    push qword [rbp+24]
    call f_jm_getGameState_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_gameStateFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PLAYING_GAME_STATE ; jsig I&gt;I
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
    jz .L3
    push qword [rbp+24]
    push qword [rbp+24]
    call f_jm_getProcessGameProcessor_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setMainStateProcessor_1__hU ; jsig II&gt;I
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
    jmp .L5
.L3:
    cmp qword [g_jexc], 0
    je .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L7
.L6:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_jm_getGameState_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jgetf_WAIT_LEVEL_INTERMISSION_GAME_STATE ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L11
    push qword [rbp+24]
    call f_jm_getGameState_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jgetf_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L11
    push qword [rbp+24]
    call f_jm_getGameState_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jgetf_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L9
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
    jmp .L12
.L8:
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L14
.L13:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_jm_getProcessGameProcessor_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setMainStateProcessor_1__hU ; jsig II&gt;I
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
.L14:
.L12:
.L7:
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
f_GDGamePhase1Canvas__m_draw_1__pO__xGraphics: ; jsig II&gt;I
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
    push qword [rbp-16]
    call f_jm_clear_1__hO__xGraphics ; jsig II&gt;I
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
    call f_GDGamePhase1Canvas__uget_basicSetColorUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getForegroundBasicColor_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setBasicColorP_2__hOU ; jsig III&gt;I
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
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_tileLayerPaintable ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_paint_1__hO__xGraphics ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 0
    push 0
    call f_jm_paint_3__hOII__xGraphics_int_int ; jsig IIII&gt;I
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
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_nonBotPaintable ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_paint_1__hO__xGraphics ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_gameSpecificPaintable ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_paint_1__hO__xGraphics ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_touchPaintable ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_paint_1__hO__xGraphics ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_screenCapture ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_saveFrame_0 ; jsig I&gt;I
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
    push qword [rbp+24]
    call f_jm_getTouchPaintableP_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_paint_1__hO__xGraphics ; jsig II&gt;I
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
f_GDGamePhase1Canvas__m_processGame_0: ; jsig I&gt;I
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
    call f_GDGamePhase1Canvas__uget_playerTimeDelayHelper ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isTimeTNT_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_features ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_soundGameFeature ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L2
    jmp .L3
.L2:
    cmp qword [g_jexc], 0
    je .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
.L3:
    jmp .L5
.L1:
    cmp qword [g_jexc], 0
    je .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L6:
.L5:
    push qword [rbp+16]
    call f_CombatGameCanvas__m_processGame_0 ; jsig I&gt;I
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
    call f_GDGamePhase1Canvas__uget_gamePerformanceInitUpdatePaintable ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_update_0 ; jsig I&gt;I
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
f_GDGamePhase1Canvas__m_processPlayingGame_0: ; jsig I&gt;I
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
    call f_GDGamePhase1Canvas__uget_gdNodeStatsFactory ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>    add rsp, 8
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
    call f_GDGamePhase1Canvas__uget_musicManager ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_0 ; jsig I&gt;I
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
    call f_GDGamePhase1Canvas__uget_gdGameInputProcessor ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_specialAnimation ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_2__hUO ; jsig III&gt;I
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
    push qword [rbp+16]
    call f_CombatGameCanvas__m_processPlayingGame_0 ; jsig I&gt;I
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
    call f_GDGamePhase1Canvas__uget_specialAnimation ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_0 ; jsig I&gt;I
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
    call f_GDGamePhase1Canvas__uget_gdNodeStatsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_stringBuilder ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_jm_log_2__hOO ; jsig III&gt;I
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
f_GDGamePhase1Canvas__m_nextSong_3__pOII__xSound_int_int: ; jsig IIII&gt;I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    call f_GDGamePhase1Canvas__uget_musicManager ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_nextSong_3__hOII__xSound_int_int ; jsig IIII&gt;I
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
f_GDGamePhase1Canvas__m_endGameThread_0: ; jsig I&gt;I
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
    call f_CombatGameCanvas__m_endGameThread_0 ; jsig I&gt;I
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
    call f_GDGamePhase1Canvas__uget_musicManager ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_stop_0 ; jsig I&gt;I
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
f_GDGamePhase1Canvas__m_addCommands_0: ; jsig I&gt;I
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
    call f_GDGameCommandFactory__s_getInstance_0 ; jsig &gt;I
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
    call f_GameCommandsFactory__s_getInstance_0 ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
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
    call f_MyCommandsFactory__s_getInstance_0 ; jsig &gt;I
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
    push qword [rbp-8]
    call f_DebugFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_NoDebug__s_getInstance_0 ; jsig &gt;I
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
    push qword [rbp+16]
    push qword [rbp-24]
    call f_jgetf_START_TRACE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addCommand_1__hU ; jsig II&gt;I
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
    jmp .L6
.L4:
    cmp qword [g_jexc], 0
    je .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L7:
.L6:
    push qword [rbp+16]
    push qword [rbp-24]
    call f_jgetf_RESTART_COMMAND ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addCommand_1__hU ; jsig II&gt;I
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
    push qword [rbp-32]
    call f_jgetf_PAUSE_COMMAND__of_org_dallbinary_dgraphics_ddisplayable_dcommand_dMyCommandsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addCommand_1__hO ; jsig II&gt;I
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
    push qword [rbp-24]
    call f_jgetf_QUIT_COMMAND ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addCommand_1__hU ; jsig II&gt;I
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
f_GDGamePhase1Canvas__m_handleRawKey_3__pIIZ: ; jsig IIII&gt;I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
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
f_GDGamePhase1Canvas__m_addKeyInputListener_1__pO__xPlayerGameInput: ; jsig II&gt;I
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
    push qword [rbp-16]
    call f_CombatGameCanvas__m_addKeyInputListener_1__hO__xPlayerGameInput ; jsig II&gt;I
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
    call f_GDGamePhase1Canvas__uget_downKeyEventHandler ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getPlayerInputId_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getInstanceForPlayer_1__hU ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jm_addListenerSingleThreaded_1__hO__xPlayerGameInput ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_upKeyEventHandler ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getPlayerInputId_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getInstanceForPlayer_1__hU ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jm_addListenerSingleThreaded_1__hO__xPlayerGameInput ; jsig II&gt;I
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
f_GDGamePhase1Canvas__m_removeAllGameKeyInputListenersOnBuild_0: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    mov [rbp-8], rax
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
f_GDGamePhase1Canvas__m_removeKeyInputListener_1__pO__xPlayerGameInput: ; jsig II&gt;I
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
    push qword [rbp-16]
    call f_CombatGameCanvas__m_removeKeyInputListener_1__hO__xPlayerGameInput ; jsig II&gt;I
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
    call f_GDGamePhase1Canvas__uget_downKeyEventHandler ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_removeListener_1__hO__xPlayerGameInput ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_upKeyEventHandler ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_removeListener_1__hO__xPlayerGameInput ; jsig II&gt;I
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
f_GDGamePhase1Canvas__m_setRunning_1__pZ: ; jsig II&gt;I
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
    push qword [rbp+24]
    push qword [rbp-16]
    call f_CombatGameCanvas__m_setRunning_1__hZ ; jsig II&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-24], rax
.L2:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    call f_Features__s_getInstance_0 ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L3
.L4:
    push qword [rbp-8]
    push qword [rbp-40]
    call f_OpenGLFeatureFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_OPENGL ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isDefault_1__hU ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jnz .L8
    call f_J2MEUtil__s_isHTML_0 ; jsig &gt;I
    test rax, rax
    jz .L6
.L8:
    cmp qword [rbp-16], 0
    jnz .L6
    mov eax, 1
    jmp .L7
.L6:
    xor eax, eax
.L7:
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L5
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-48], rax
    call f_CurrentDisplayableFactory__s_getInstance_0 ; jsig &gt;I
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    jmp .L3
.L9:
    push qword [rbp-56]
    call f_jm_clearRunnable_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    jmp .L3
.L10:
    push qword [rbp+24]
    call f_jm_end_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L3
.L11:
    push qword [rbp-48]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L12
.L5:
    cmp qword [g_jexc], 0
    je .L13
    jmp .L3
.L13:
.L12:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L3
    jmp .L2
.L3:
    push qword [rbp-24]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L14
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDGamePhase1Canvas__uget_SET_RUNNING ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_put_4__hUOUO ; jsig IIIII&gt;I
    add rsp, 40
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
    push qword [rbp-24]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L14:
    cmp qword [g_jexc], 0
    je .L16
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
f_GDGamePhase1Canvas__m_end2_0: ; jsig I&gt;I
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
f_GDGamePhase1Canvas__m_end_0: ; jsig I&gt;I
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
    call f_CombatGameCanvas__m_end_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_musicManager ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_stop_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    push qword [rbp+16]
    call f_jm_cleanupManager_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_specialAnimation ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    call f_GDGameGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L2
.L7:
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hUOU ; jsig IIII&gt;I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L9
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGamePhase1Canvas__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hUOUO ; jsig IIIII&gt;I
    add rsp, 40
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
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L9:
    cmp qword [g_jexc], 0
    je .L11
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

; jclass GDGamePhase1Canvas_1 extends Paintable
; jfield GDGamePhase1Canvas_1 jouter specialAnimation
; jreflect GDGamePhase1Canvas_1 specialAnimation:16:SpecialAnimation
; jfref GDGamePhase1Canvas_1 jouter:GDGamePhase1Canvas specialAnimation:SpecialAnimation
; jouter GDGamePhase1Canvas_1 GDGamePhase1Canvas
f_GDGamePhase1Canvas_1__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    xor eax, eax
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGamePhase1Canvas_1__initFields: ; jsig I&gt;I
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
    call f_GD0SpecialAnimation__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGamePhase1Canvas_1__uset_specialAnimation ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    add rsp, 16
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
f_GDGamePhase1Canvas_1__new_1: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_Paintable__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GDGamePhase1Canvas_1
    push jsize_GDGamePhase1Canvas_1
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GDGamePhase1Canvas_1__uset_jouter ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    call f_Paintable__init_0 ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-16]
    call f_GDGamePhase1Canvas_1__initFields ; jsig I&gt;I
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
f_GDGamePhase1Canvas_1__m_paint_1__pO__xGraphics: ; jsig II&gt;I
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
    call f_GDGamePhase1Canvas_1__uget_specialAnimation ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 0
    push 0
    call f_jm_paintXY_3__hOII__xGraphics_int_int ; jsig IIII&gt;I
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
f_GDGamePhase1Canvas_1__m_paintThreed_1__pO__xGraphics: ; jsig II&gt;I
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
    call f_GDGamePhase1Canvas_1__uget_specialAnimation ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 0
    push 0
    push 0
    call f_jm_paintThreedXYZ_4__hOIII__xGraphics_int_int_int ; jsig IIIII&gt;I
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

<xsl:template name="fragment9">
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
; jpackage org.allbinary.game.canvas

; jclass GDGameTitleCanvas extends CombatGameCanvas
; jfield GDGameTitleCanvas basicColorUtil smallBasicColorCacheFactory imageCache GD_LAYOUT_COLOR WAIT portion gdResources gdNodeStatsFactory stringBuilder specialAnimation tileLayerPaintable gdGameInputProcessor downKeyEventHandler upKeyEventHandler smallIntegerSingletonFactory musicManager abeClientInformation initGameProcessor gamePerformanceInitUpdatePaintable gyroOrientationSensor accelerometerOrientationSensor playerTimeDelayHelper primaryPlayerQueue secondaryPlayerQueue features soundGameFeature
; jreflect GDGameTitleCanvas basicColorUtil:18:BasicColorUtil smallBasicColorCacheFactory:18:SmallBasicColorCacheFactory imageCache:18:ImageCache GD_LAYOUT_COLOR:18:String WAIT:18:int portion:18:int gdResources:18:GDResources gdNodeStatsFactory:18:BaseGDNodeStats stringBuilder:18:StringMaker specialAnimation:2:SpecialAnimation tileLayerPaintable:2:PaintableInterface gdGameInputProcessor:18:GDGameInputProcessor downKeyEventHandler:18:DownKeyEventHandler upKeyEventHandler:18:UpKeyEventHandler smallIntegerSingletonFactory:18:SmallIntegerSingletonFactory musicManager:18:MusicManager abeClientInformation:18:AbeClientInformationInterface initGameProcessor:18:InitGameProcessor gamePerformanceInitUpdatePaintable:18:InitUpdatePaintable gyroOrientationSensor:18:AllBinaryOrientationSensor accelerometerOrientationSensor:18:AllBinaryOrientationSensor playerTimeDelayHelper:2:TimeDelayHelper primaryPlayerQueue:18:PlayerQueue secondaryPlayerQueue:18:PlayerQueue features:18:Features soundGameFeature:18:GameFeature
; jprim GDGameTitleCanvas WAIT portion
; jfref GDGameTitleCanvas basicColorUtil:BasicColorUtil smallBasicColorCacheFactory:SmallBasicColorCacheFactory imageCache:ImageCache GD_LAYOUT_COLOR:String gdResources:GDResources gdNodeStatsFactory:BaseGDNodeStats stringBuilder:StringMaker specialAnimation:SpecialAnimation tileLayerPaintable:PaintableInterface gdGameInputProcessor:GDGameInputProcessor downKeyEventHandler:DownKeyEventHandler upKeyEventHandler:UpKeyEventHandler smallIntegerSingletonFactory:SmallIntegerSingletonFactory musicManager:MusicManager abeClientInformation:AbeClientInformationInterface initGameProcessor:InitGameProcessor gamePerformanceInitUpdatePaintable:InitUpdatePaintable gyroOrientationSensor:AllBinaryOrientationSensor accelerometerOrientationSensor:AllBinaryOrientationSensor playerTimeDelayHelper:TimeDelayHelper primaryPlayerQueue:PlayerQueue secondaryPlayerQueue:PlayerQueue features:Features soundGameFeature:GameFeature
section .data
g_GDGameTitleCanvas__sinit: dq 0
section .text
f_GDGameTitleCanvas__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GDGameTitleCanvas__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GDGameTitleCanvas__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_CombatGameCanvas__clinit ; jsig &gt;I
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
; jstr 1432ea4ae068a03cd68e 14 71 68 76 97 121 111 117 116 50 67 111 108 111 114
f_GDGameTitleCanvas__initFields: ; jsig I&gt;I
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
    call f_BasicColorUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameTitleCanvas__uset_basicColorUtil ; jsig II&gt;I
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
    call f_SmallBasicColorCacheFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameTitleCanvas__uset_smallBasicColorCacheFactory ; jsig II&gt;I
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
    call f_ImageCacheFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameTitleCanvas__uset_imageCache ; jsig II&gt;I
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
    lea rax, [jlso_1432ea4ae068a03cd68e]
    shr rax, 3
    push rax
    call f_GDGameTitleCanvas__uset_GD_LAYOUT_COLOR ; jsig II&gt;I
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
    call f_GameSpeed__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_getDelay_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGameTitleCanvas__uset_WAIT ; jsig II&gt;I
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
    push 4
    call f_GDGameTitleCanvas__uset_portion ; jsig II&gt;I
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
    call f_GDResources__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameTitleCanvas__uset_gdResources ; jsig II&gt;I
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
    call f_GDNodeStatsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameTitleCanvas__uset_gdNodeStatsFactory ; jsig II&gt;I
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
    call f_StringMaker__new_0 ; jsig &gt;I
    push rax
    call f_GDGameTitleCanvas__uset_stringBuilder ; jsig II&gt;I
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
    call f_SpecialAnimation__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameTitleCanvas__uset_specialAnimation ; jsig II&gt;I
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
    call f_NullPaintable__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameTitleCanvas__uset_tileLayerPaintable ; jsig II&gt;I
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
    call f_GDGameInputProcessor__new_0 ; jsig &gt;I
    push rax
    call f_GDGameTitleCanvas__uset_gdGameInputProcessor ; jsig II&gt;I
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
    call f_DownKeyEventHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameTitleCanvas__uset_downKeyEventHandler ; jsig II&gt;I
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
    call f_UpKeyEventHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameTitleCanvas__uset_upKeyEventHandler ; jsig II&gt;I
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
    call f_SmallIntegerSingletonFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameTitleCanvas__uset_smallIntegerSingletonFactory ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_InitGameProcessor__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGameTitleCanvas__uset_initGameProcessor ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GamePerformanceInitUpdatePaintable__new_0 ; jsig &gt;I
    push rax
    call f_GDGameTitleCanvas__uset_gamePerformanceInitUpdatePaintable ; jsig II&gt;I
    add rsp, 16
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
    call f_GyroSensorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameTitleCanvas__uset_gyroOrientationSensor ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    add rsp, 16
    jmp .ret
.L18:
    push qword [rbp+16]
    call f_AccelerometerSensorFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameTitleCanvas__uset_accelerometerOrientationSensor ; jsig II&gt;I
    add rsp, 16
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
    push 2000
    call f_TimeDelayHelper__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGameTitleCanvas__uset_playerTimeDelayHelper ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_PrimaryPlayerQueueFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameTitleCanvas__uset_primaryPlayerQueue ; jsig II&gt;I
    add rsp, 16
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
    call f_SecondaryPlayerQueueFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameTitleCanvas__uset_secondaryPlayerQueue ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_Features__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameTitleCanvas__uset_features ; jsig II&gt;I
    add rsp, 16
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
    call f_GameFeatureFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_SOUND ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGameTitleCanvas__uset_soundGameFeature ; jsig II&gt;I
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
f_GDGameTitleCanvas__init_3: ; jsig IIII&gt;I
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
    push qword [rbp+40]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_NoHighScoresFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameStaticInitializerFactory__new_0 ; jsig &gt;I
    push rax
    push 0
    call f_CombatGameCanvas__init_5 ; jsig IIIIII&gt;I
    add rsp, 48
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
    push qword [rbp+40]
    call f_GDGameTitleCanvas__initFields ; jsig I&gt;I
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
    push qword [rbp+40]
    call f_GDGameTitleCanvas__uget_imageCache ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_initProgress_0 ; jsig I&gt;I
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
    push qword [rbp+40]
    call f_GDGameTitleCanvas__uget_gdResources ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_resourceStringArray__of_org_dallbinary_dgame_dgd_dresource_dGDResources ; jsig I&gt;I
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
    push qword [rbp+40]
    call f_GDGameTitleCanvas__uget_gdResources ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-40]
    call f_jr_alen ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jsetf_currentLayoutRequiredTotal__of_org_dallbinary_dgame_dgd_dresource_dGDResources ; jsig II&gt;I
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
    push qword [rbp+40]
    push qword [rbp-16]
    call f_GDGameTitleCanvas__uset_abeClientInformation ; jsig II&gt;I
    add rsp, 16
    push qword [rbp+40]
    call f_GD1GameMusicFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_soundList__of_org_dallbinary_dmedia_daudio_dGD1GameMusicFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_MusicManagerFactory__s_createMusicManager_1__hO ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GDGameTitleCanvas__uset_musicManager ; jsig II&gt;I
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
    push qword [rbp+40]
    call f_jm_cleanupGame_0 ; jsig I&gt;I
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
    call f_LayerManagerEventHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GroupLayerManagerListener__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_addListener_1__hU ; jsig II&gt;I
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
    push qword [rbp+40]
    call f_GDGameTitleCanvas__uget_smallBasicColorCacheFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDGameTitleCanvas__uget_basicColorUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push 255
    push 209
    push 209
    push 209
    call f_jm_getARGB_4__hIIII ; jsig IIIII&gt;I
    add rsp, 40
    push rax
    call f_jm_getAndOrCreate_1__hU ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+40]
    call f_GDGameTitleCanvas__uget_smallBasicColorCacheFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+40]
    call f_GDGameTitleCanvas__uget_basicColorUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push 255
    mov rax, 255
    push rax
    push qword [rbp-48]
    call f_jgetf_red ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    mov rax, 255
    push rax
    push qword [rbp-48]
    call f_jgetf_green ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    mov rax, 255
    push rax
    push qword [rbp-48]
    call f_jgetf_blue ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    sub rax, rcx
    movsxd rax, eax
    push rax
    call f_jm_getARGB_4__hIUUU ; jsig IIIII&gt;I
    add rsp, 40
    push rax
    call f_jm_getAndOrCreate_1__hU ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+40]
    call f_GDGameTitleCanvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_setBackgroundBasicColor_1__hO__xBasicColor ; jsig II&gt;I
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
    push qword [rbp+40]
    call f_GDGameTitleCanvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-56]
    call f_jm_setForegroundBasicColor_1__hO__xBasicColor ; jsig II&gt;I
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
f_GDGameTitleCanvas__new_3: ; jsig III&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GDGameTitleCanvas__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GDGameTitleCanvas
    push jsize_GDGameTitleCanvas
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+32]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GDGameTitleCanvas__init_3 ; jsig IIII&gt;I
    add rsp, 32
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
f_GDGameTitleCanvas__m_getInGameMenuBehavior_0: ; jsig I&gt;I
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
    call f_BaseMenuBehavior__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jr_fret ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameTitleCanvas__m_setProcessGameProcessorInit_0: ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>    push rbp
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
    call f_ProgressCanvasFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_isInGame_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GameProcessor__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setProcessGameProcessor_1__hO__xGameProcessor ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_jm_getMainStateProcessor_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_initGameProcessor ; jsig I&gt;I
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
    jz .L3
    push qword [rbp-8]
    push qword [rbp+16]
    call f_jm_getGameState_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_gameStateFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PLAYING_GAME_STATE ; jsig I&gt;I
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
    jz .L4
    push qword [rbp+16]
    push qword [rbp+16]
    call f_jm_getProcessGameProcessor_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setMainStateProcessor_1__hU ; jsig II&gt;I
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
    jmp .L6
.L4:
    cmp qword [g_jexc], 0
    je .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L7:
.L6:
    jmp .L8
.L3:
    cmp qword [g_jexc], 0
    je .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L9:
.L8:
    jmp .L10
.L1:
    cmp qword [g_jexc], 0
    je .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L12
.L11:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_initGameProcessor ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setProcessGameProcessor_1__hO ; jsig II&gt;I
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
.L12:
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
f_GDGameTitleCanvas__m_setPlayingGameState_0: ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_WAIT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setWait_1__hI ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GDGameTitleCanvas_1__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setGameSpecificPaintableP_1__hO__xPaintable ; jsig II&gt;I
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
f_GDGameTitleCanvas__m_open_0: ; jsig I&gt;I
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
    call f_CombatGameCanvas__m_open_0 ; jsig I&gt;I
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
    call f_GDGameTitleCanvas__uget_specialAnimation ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_open_0 ; jsig I&gt;I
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
f_GDGameTitleCanvas__m_close_0: ; jsig I&gt;I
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
    call f_CombatGameCanvas__m_close_0 ; jsig I&gt;I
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
    call f_GDGameTitleCanvas__uget_specialAnimation ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_close_0 ; jsig I&gt;I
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
f_GDGameTitleCanvas__m_initSpecialPaint_0: ; jsig I&gt;I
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
    call f_CombatGameCanvas__m_initSpecialPaint_0 ; jsig I&gt;I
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
    call f_GameNotificationEventHandler__s_getInstance_0 ; jsig &gt;I
    push rax
    push 0
    call f_jsetf_enabled ; jsig II&gt;I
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
    call f_NullInitUpdatePaintable__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_setStartIntermissionPaintable_1__hO__xInitUpdatePaintable ; jsig II&gt;I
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
; jstr 7b03313833aa9ddadc66 9 109 101 100 105 97 73 110 105 116
f_GDGameTitleCanvas__m_mediaInit_0: ; jsig I&gt;I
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
    call f_GDGameTitleCanvas__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_START ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    lea rax, [jlso_7b03313833aa9ddadc66]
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
    call f_GDGameSoundsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_AllBinaryMediaManager__s_init_1__hO__xSoundsFactoryInterface ; jsig I&gt;I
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
f_GDGameTitleCanvas__m_updateTouch_0: ; jsig I&gt;I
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
    call f_GDGameTitleCanvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getGameInfo_0 ; jsig I&gt;I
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
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
; jstr ff8af10b49f5e38c4bb6 21 83 107 105 112 112 105 110 103 32 67 111 110 102 105 103 117 114 97 98 108 101
; jstr 4a582f902df49c8b1af6 16 105 110 105 116 67 111 110 102 105 103 117 114 97 98 108 101
f_GDGameTitleCanvas__m_initConfigurable_1__pO__xAbeClientInformationInterface: ; jsig II&gt;I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-24], rax
.L1:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    call f_ProgressCanvasFactory__s_getInstance_0 ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    push qword [rbp-8]
    call f_ChangedGameFeatureListener__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_isChanged_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L4
    push qword [rbp+24]
    push qword [rbp-16]
    call f_CombatGameCanvas__m_initConfigurable_1__hO__xAbeClientInformationInterface ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    call f_AllBinaryVibration__s_init_0 ; jsig &gt;I
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_portion ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_CombatGameCanvas__m_initConfigurablePortion_1__hI ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L2
.L7:
    call f_ChangedGameFeatureListener__s_getInstance_0 ; jsig &gt;I
    push rax
    push 0
    call f_jm_setChanged_1__hZ ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_jm_isRunning_0 ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L10
.L9:
    cmp qword [g_jexc], 0
    je .L11
    jmp .L2
.L11:
.L10:
    jmp .L12
.L4:
    cmp qword [g_jexc], 0
    je .L13
    jmp .L2
    jmp .L14
.L13:
    push qword [rbp-40]
    push 4
    lea rax, [jlso_ff8af10b49f5e38c4bb6]
    shr rax, 3
    push rax
    call f_jm_addNormalPortion_2__hIS ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
.L14:
.L12:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-24]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L16
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    lea rax, [jlso_4a582f902df49c8b1af6]
    shr rax, 3
    push rax
    push qword [rbp-32]
    call f_jm_put_4__hUOSO ; jsig IIIII&gt;I
    add rsp, 40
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
    push qword [rbp-24]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L16:
    cmp qword [g_jexc], 0
    je .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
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
; jstr 6a885faae1fb2ed052b8 15 77 97 105 110 32 80 114 111 99 101 115 115 111 114 115
; jstr 022122f1088ec4eafd03 17 73 110 105 116 105 97 108 105 122 105 110 103 32 71 97 109 101
; jstr 3786abdda52699ff3acd 5 95 105 110 105 116
f_GDGameTitleCanvas__m_threadInit_0: ; jsig I&gt;I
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
    mov rax, 60
    mov [rbp-24], rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_abeClientInformation ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_CombatGameCanvas__m_initApp_1__hO ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_jm_isRunning_0 ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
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
    jmp .L2
.L6:
.L5:
    push qword [rbp-8]
    push qword [rbp+16]
    call f_jm_isInitialized_0 ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L7
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    push qword [rbp-8]
    push qword [rbp+16]
    call f_jm_isRunning_0 ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L9
.L8:
    cmp qword [g_jexc], 0
    je .L10
    jmp .L2
.L10:
.L9:
    call f_ProgressCanvasFactory__s_getInstance_0 ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L2
.L11:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_portion ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_6a885faae1fb2ed052b8]
    shr rax, 3
    push rax
    call f_jm_addNormalPortion_2__hIS ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L12
    jmp .L2
.L12:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_WAIT ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setWait_1__hI ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L13
    jmp .L2
.L13:
    push qword [rbp+16]
    call f_jm_loadState_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    jmp .L2
.L14:
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    mov [rbp-48], rax
    push qword [rbp-48]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L15
    jmp .L2
.L15:
    call f_Features__s_getInstance_0 ; jsig &gt;I
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L16
    jmp .L2
.L16:
    call f_GameFeatureFactory__s_getInstance_0 ; jsig &gt;I
    mov [rbp-64], rax
    push qword [rbp-64]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L17
    jmp .L2
.L17:
    push qword [rbp-8]
    push qword [rbp-56]
    push qword [rbp-64]
    call f_jgetf_ARTIFICIAL_INTELLEGENCE_PROCESSOR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hU ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L18
    push qword [rbp-48]
    call f_OptimizedArtificialIntelligenceLayerProcessorForCollidableLayer__new_0 ; jsig &gt;I
    push rax
    call f_jm_add_1__hO__xOptimizedArtificialIntelligenceLayerProcessorForCollidableLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L19
    jmp .L2
.L19:
    jmp .L20
.L18:
    cmp qword [g_jexc], 0
    je .L21
    jmp .L2
.L21:
.L20:
    push qword [rbp-8]
    push qword [rbp-56]
    push qword [rbp-64]
    call f_jgetf_GAME_INPUT_LAYER_PROCESSOR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hU ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L22
    push qword [rbp-48]
    call f_OptimizedGameInputLayerProcessorForCollidableLayer__new_0 ; jsig &gt;I
    push rax
    call f_jm_add_1__hO__xOptimizedGameInputLayerProcessorForCollidableLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L23
    jmp .L2
.L23:
    jmp .L24
.L22:
    cmp qword [g_jexc], 0
    je .L25
    jmp .L2
.L25:
.L24:
    push qword [rbp-8]
    push qword [rbp-56]
    push qword [rbp-64]
    call f_jgetf_TICKABLE_LAYER_PROCESSOR ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hU ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L26
    push qword [rbp-48]
    call f_OptimizedTickableLayerProcessor__new_0 ; jsig &gt;I
    push rax
    call f_jm_add_1__hO__xOptimizedTickableLayerProcessor ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L27
    jmp .L2
.L27:
    jmp .L28
.L26:
    cmp qword [g_jexc], 0
    je .L29
    jmp .L2
.L29:
.L28:
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-48]
    call f_jm_setLayerProcessorList_1__hO__xBasicArrayList ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L30
    jmp .L2
.L30:
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_portion ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_022122f1088ec4eafd03]
    shr rax, 3
    push rax
    call f_jm_addNormalPortion_2__hIS ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L31
    jmp .L2
.L31:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L32
.L7:
    cmp qword [g_jexc], 0
    je .L33
    jmp .L2
.L33:
.L32:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_gdGameInputProcessor ; jsig I&gt;I
    add rsp, 8
    push rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>    call f_jm_getPlayerGameInput_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addPlayerGameInput_1__hO ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L34
    jmp .L2
.L34:
    push qword [rbp+16]
    push 0
    call f_jm_buildGame_1__hZ__xboolean ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L35
    jmp .L2
.L35:
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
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
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    lea rax, [jlso_3786abdda52699ff3acd]
    shr rax, 3
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hUOSO ; jsig IIIII&gt;I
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
    push qword [rbp-16]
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
; jstr ad57e4e0ff4bd6f3d78d 19 66 117 105 108 100 105 110 103 32 71 97 109 101 32 76 101 118 101 108
; jstr 3a48412d627173829d94 14 83 101 116 32 66 97 99 107 103 114 111 117 110 100
; jstr 38bcf98a9b7db11a1f45 19 69 110 100 105 110 103 32 67 117 115 116 111 109 32 66 117 105 108 100
f_GDGameTitleCanvas__m_buildGame_1__pZ: ; jsig II&gt;I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimation__s_getInstance_2__hOU ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GDGameTitleCanvas__uset_specialAnimation ; jsig II&gt;I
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
    call f_jm_setPlayingGameState_0 ; jsig I&gt;I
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getGameInfo_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getCurrentLevel_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_loadResources_1__hU ; jsig II&gt;I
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
    call f_ProgressCanvasFactory__s_getInstance_0 ; jsig &gt;I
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
    mov rax, 30
    mov [rbp-32], rax
    push qword [rbp-8]
    cmp qword [rbp-16], 0
    jz .L6
    push qword [rbp+24]
    call f_jm_isMainCanvas_0 ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    mov eax, 1
    jmp .L7
.L6:
    xor eax, eax
.L7:
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L5
    push qword [rbp-24]
    call f_jm_start_0 ; jsig I&gt;I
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
    push qword [rbp+24]
    call f_jm_getCustomCommandListener_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_MyCommandsFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_SET_DISPLAYABLE__of_org_dallbinary_dgraphics_ddisplayable_dcommand_dMyCommandsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_commandAction_2__hOO ; jsig III&gt;I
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
    mov qword [rbp-32], 4
    jmp .L10
.L5:
    cmp qword [g_jexc], 0
    je .L11
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L11:
.L10:
    call f_PrimaryPlayerQueueFactory__s_getInstance_0 ; jsig &gt;I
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
    call f_SecondaryPlayerQueueFactory__s_getInstance_0 ; jsig &gt;I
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_jm_isRunning_0 ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L14
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L15
.L14:
    cmp qword [g_jexc], 0
    je .L16
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L16:
.L15:
    push qword [rbp-24]
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_portion ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_ad57e4e0ff4bd6f3d78d]
    shr rax, 3
    push rax
    call f_jm_addNormalPortion_2__hIS ; jsig III&gt;I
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
    push qword [rbp+24]
    call f_jm_getLayerManager_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp-40]
    call f_GDGameTitleLevelBuilder__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_build_0 ; jsig I&gt;I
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
    push qword [rbp-24]
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_portion ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_3a48412d627173829d94]
    shr rax, 3
    push rax
    call f_jm_addNormalPortion_2__hIS ; jsig III&gt;I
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
    push qword [rbp+24]
    call f_jm_isRunning_0 ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L21
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L22
.L21:
    cmp qword [g_jexc], 0
    je .L23
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L23:
.L22:
    push qword [rbp-24]
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_portion ; jsig I&gt;I
    add rsp, 8
    push rax
    lea rax, [jlso_38bcf98a9b7db11a1f45]
    shr rax, 3
    push rax
    call f_jm_addNormalPortion_2__hIS ; jsig III&gt;I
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getGameInfo_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getGameType_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GameTypeFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_BOT ; jsig I&gt;I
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
    jz .L25
    jmp .L26
.L25:
    cmp qword [g_jexc], 0
    je .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L27:
.L26:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_portion ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_CombatGameCanvas__m_buildGame_1__hI ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+24]
    call f_jm_getStartIntermissionInterface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push 1
    call f_jm_setEnabled_1__hZ ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L29
</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L29:
    push qword [rbp+24]
    call f_jm_getEndLevelIntermissionInterface_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push 0
    call f_jm_setEnabled_1__hZ ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_gameStateFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PLAYING_GAME_STATE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setGameState_1__hU ; jsig II&gt;I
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
f_GDGameTitleCanvas__m_setGameState_1__pO__xGameState: ; jsig II&gt;I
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
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+24]
    push qword [rbp-16]
    call f_CombatGameCanvas__m_setGameState_1__hO__xGameState ; jsig II&gt;I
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
    call f_IntermissionFactory__s_getInstance_0 ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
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
    push qword [rbp+24]
    call f_jm_getGameState_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_gameStateFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_PLAYING_GAME_STATE ; jsig I&gt;I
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
    jz .L3
    push qword [rbp+24]
    push qword [rbp+24]
    call f_jm_getProcessGameProcessor_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setMainStateProcessor_1__hU ; jsig II&gt;I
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
    jmp .L5
.L3:
    cmp qword [g_jexc], 0
    je .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L7
.L6:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_jm_getGameState_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jgetf_WAIT_LEVEL_INTERMISSION_GAME_STATE ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L11
    push qword [rbp+24]
    call f_jm_getGameState_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jgetf_SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    je .L11
    push qword [rbp+24]
    call f_jm_getGameState_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jgetf_SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE ; jsig I&gt;I
    add rsp, 8
    mov rcx, rax
    pop rax
    cmp rax, rcx
    jne .L9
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
    jmp .L12
.L8:
    cmp qword [g_jexc], 0
    je .L13
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L14
.L13:
    push qword [rbp+24]
    push qword [rbp+24]
    call f_jm_getProcessGameProcessor_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setMainStateProcessor_1__hU ; jsig II&gt;I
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
.L14:
.L12:
.L7:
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
f_GDGameTitleCanvas__m_draw_1__pO__xGraphics: ; jsig II&gt;I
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
    push qword [rbp-16]
    call f_jm_clear_1__hO__xGraphics ; jsig II&gt;I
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
    call f_GDGameTitleCanvas__uget_basicSetColorUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getForegroundBasicColor_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_setBasicColorP_2__hOU ; jsig III&gt;I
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
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_tileLayerPaintable ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_paint_1__hO__xGraphics ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 0
    push 0
    call f_jm_paint_3__hOII__xGraphics_int_int ; jsig IIII&gt;I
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
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_nonBotPaintable ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_paint_1__hO__xGraphics ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_gameSpecificPaintable ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_paint_1__hO__xGraphics ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_touchPaintable ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_paint_1__hO__xGraphics ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_screenCapture ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_saveFrame_0 ; jsig I&gt;I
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
    push qword [rbp+24]
    call f_jm_getTouchPaintableP_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_paint_1__hO__xGraphics ; jsig II&gt;I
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
f_GDGameTitleCanvas__m_processGame_0: ; jsig I&gt;I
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
    call f_GDGameTitleCanvas__uget_playerTimeDelayHelper ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isTimeTNT_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp-8]
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_features ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_soundGameFeature ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isFeature_1__hO ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L2
    jmp .L3
.L2:
    cmp qword [g_jexc], 0
    je .L4
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L4:
.L3:
    jmp .L5
.L1:
    cmp qword [g_jexc], 0
    je .L6
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L6:
.L5:
    push qword [rbp+16]
    call f_CombatGameCanvas__m_processGame_0 ; jsig I&gt;I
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
    call f_GDGameTitleCanvas__uget_gamePerformanceInitUpdatePaintable ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_update_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>    add rsp, 16
    jmp .ret
.L8:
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
f_GDGameTitleCanvas__m_processPlayingGame_0: ; jsig I&gt;I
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
    call f_GDGameTitleCanvas__uget_gdNodeStatsFactory ; jsig I&gt;I
    add rsp, 8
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
    call f_GDGameTitleCanvas__uget_musicManager ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_0 ; jsig I&gt;I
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
    call f_GDGameTitleCanvas__uget_gdGameInputProcessor ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_gameLayerManager ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_specialAnimation ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_2__hUO ; jsig III&gt;I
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
    push qword [rbp+16]
    call f_CombatGameCanvas__m_processPlayingGame_0 ; jsig I&gt;I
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
    call f_GDGameTitleCanvas__uget_specialAnimation ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_process_0 ; jsig I&gt;I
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
    call f_GDGameTitleCanvas__uget_gdNodeStatsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_stringBuilder ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_jm_log_2__hOO ; jsig III&gt;I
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
f_GDGameTitleCanvas__m_nextSong_3__pOII__xSound_int_int: ; jsig IIII&gt;I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
    push qword [rbp+40]
    call f_GDGameTitleCanvas__uget_musicManager ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push qword [rbp-24]
    push qword [rbp-32]
    call f_jm_nextSong_3__hOII__xSound_int_int ; jsig IIII&gt;I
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
f_GDGameTitleCanvas__m_endGameThread_0: ; jsig I&gt;I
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
    call f_CombatGameCanvas__m_endGameThread_0 ; jsig I&gt;I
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
    call f_GDGameTitleCanvas__uget_musicManager ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_stop_0 ; jsig I&gt;I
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
f_GDGameTitleCanvas__m_addCommands_0: ; jsig I&gt;I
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
    call f_GDGameCommandFactory__s_getInstance_0 ; jsig &gt;I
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
    call f_GameCommandsFactory__s_getInstance_0 ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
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
    call f_MyCommandsFactory__s_getInstance_0 ; jsig &gt;I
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
    push qword [rbp-8]
    call f_DebugFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_NoDebug__s_getInstance_0 ; jsig &gt;I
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
    push qword [rbp+16]
    push qword [rbp-24]
    call f_jgetf_START_TRACE ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addCommand_1__hU ; jsig II&gt;I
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
    jmp .L6
.L4:
    cmp qword [g_jexc], 0
    je .L7
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L7:
.L6:
    push qword [rbp+16]
    push qword [rbp-24]
    call f_jgetf_RESTART_COMMAND ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addCommand_1__hU ; jsig II&gt;I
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
    push qword [rbp-32]
    call f_jgetf_PAUSE_COMMAND__of_org_dallbinary_dgraphics_ddisplayable_dcommand_dMyCommandsFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addCommand_1__hO ; jsig II&gt;I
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
    push qword [rbp-24]
    call f_jgetf_QUIT_COMMAND ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addCommand_1__hU ; jsig II&gt;I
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
f_GDGameTitleCanvas__m_handleRawKey_3__pIIZ: ; jsig IIII&gt;I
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
    mov rax, [rbp+32]
    mov [rbp-16], rax
    mov rax, [rbp+24]
    mov [rbp-24], rax
    mov rax, [rbp+16]
    mov [rbp-32], rax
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
f_GDGameTitleCanvas__m_addKeyInputListener_1__pO__xPlayerGameInput: ; jsig II&gt;I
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
    push qword [rbp-16]
    call f_CombatGameCanvas__m_addKeyInputListener_1__hO__xPlayerGameInput ; jsig II&gt;I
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
    call f_GDGameTitleCanvas__uget_downKeyEventHandler ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getPlayerInputId_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getInstanceForPlayer_1__hU ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jm_addListenerSingleThreaded_1__hO__xPlayerGameInput ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_upKeyEventHandler ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_getPlayerInputId_0 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getInstanceForPlayer_1__hU ; jsig II&gt;I
    add rsp, 16
    push rax
    push qword [rbp-16]
    call f_jm_addListenerSingleThreaded_1__hO__xPlayerGameInput ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>    test rax, rax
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
f_GDGameTitleCanvas__m_removeKeyInputListener_1__pO__xPlayerGameInput: ; jsig II&gt;I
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
    push qword [rbp-16]
    call f_CombatGameCanvas__m_removeKeyInputListener_1__hO__xPlayerGameInput ; jsig II&gt;I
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
    call f_GDGameTitleCanvas__uget_downKeyEventHandler ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_removeListener_1__hO__xPlayerGameInput ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_upKeyEventHandler ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_removeListener_1__hO__xPlayerGameInput ; jsig II&gt;I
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
f_GDGameTitleCanvas__m_setRunning_1__pZ: ; jsig II&gt;I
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
    push qword [rbp+24]
    push qword [rbp-16]
    call f_CombatGameCanvas__m_setRunning_1__hZ ; jsig II&gt;I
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
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-24], rax
.L2:
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-32], rax
    call f_Features__s_getInstance_0 ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L3
.L4:
    push qword [rbp-8]
    push qword [rbp-40]
    call f_OpenGLFeatureFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jgetf_OPENGL ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_isDefault_1__hU ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jnz .L8
    call f_J2MEUtil__s_isHTML_0 ; jsig &gt;I
    test rax, rax
    jz .L6
.L8:
    cmp qword [rbp-16], 0
    jnz .L6
    mov eax, 1
    jmp .L7
.L6:
    xor eax, eax
.L7:
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L5
    call f_jr_lmark ; jsig &gt;I
    mov [rbp-48], rax
    call f_CurrentDisplayableFactory__s_getInstance_0 ; jsig &gt;I
    mov [rbp-56], rax
    push qword [rbp-56]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    jmp .L3
.L9:
    push qword [rbp-56]
    call f_jm_clearRunnable_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L10
    jmp .L3
.L10:
    push qword [rbp+24]
    call f_jm_end_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L11
    jmp .L3
.L11:
    push qword [rbp-48]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L12
.L5:
    cmp qword [g_jexc], 0
    je .L13
    jmp .L3
.L13:
.L12:
    push qword [rbp-32]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    jmp .L3
    jmp .L2
.L3:
    push qword [rbp-24]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L14
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L14
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-32], rax
    push qword [rbp-32]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+24]
    push qword [rbp+24]
    call f_GDGameTitleCanvas__uget_SET_RUNNING ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-32]
    call f_jm_put_4__hUOUO ; jsig IIIII&gt;I
    add rsp, 40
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
    push qword [rbp-24]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L14:
    cmp qword [g_jexc], 0
    je .L16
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
f_GDGameTitleCanvas__m_end2_0: ; jsig I&gt;I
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
f_GDGameTitleCanvas__m_end_0: ; jsig I&gt;I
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
    call f_CombatGameCanvas__m_end_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L3
    jmp .L2
.L3:
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_musicManager ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_stop_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L4
    jmp .L2
.L4:
    push qword [rbp+16]
    call f_jm_cleanupManager_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L5
    jmp .L2
.L5:
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_specialAnimation ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L6
    jmp .L2
.L6:
    call f_GDGameGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_jm_reset_0 ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L7
    jmp .L2
.L7:
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_putF_3__hUOU ; jsig IIII&gt;I
    add rsp, 32
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L8
    jmp .L2
.L8:
    jmp .L2
    jmp .L1
.L2:
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L9
    push jcid_Exception
    call f_jr_catch ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L9
    call f_jr_excTake ; jsig &gt;I
    mov [rbp-24], rax
    push qword [rbp-24]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
    push qword [rbp-8]
    call f_jr_tp ; jsig I&gt;I
    add rsp, 8
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_logUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EXCEPTION ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GDGameTitleCanvas__uget_commonStrings ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_END ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_put_4__hUOUO ; jsig IIIII&gt;I
    add rsp, 40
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
    push qword [rbp-16]
    call f_jr_lto ; jsig I&gt;I
    add rsp, 8
.L9:
    cmp qword [g_jexc], 0
    je .L11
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

; jclass GDGameTitleCanvas_1 extends Paintable
; jfield GDGameTitleCanvas_1 jouter specialAnimation
; jreflect GDGameTitleCanvas_1 specialAnimation:16:SpecialAnimation
; jfref GDGameTitleCanvas_1 jouter:GDGameTitleCanvas specialAnimation:SpecialAnimation
; jouter GDGameTitleCanvas_1 GDGameTitleCanvas
f_GDGameTitleCanvas_1__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    xor eax, eax
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GDGameTitleCanvas_1__initFields: ; jsig I&gt;I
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
    call f_GD1SpecialAnimation__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GDGameTitleCanvas_1__uset_specialAnimation ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>    test rax, rax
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
f_GDGameTitleCanvas_1__new_1: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_Paintable__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GDGameTitleCanvas_1
    push jsize_GDGameTitleCanvas_1
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+16]
    call f_GDGameTitleCanvas_1__uset_jouter ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-16]
    call f_Paintable__init_0 ; jsig I&gt;I
    add rsp, 8
    cmp qword [g_jexc], 0
    je .L1
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp-16]
    call f_GDGameTitleCanvas_1__initFields ; jsig I&gt;I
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
f_GDGameTitleCanvas_1__m_paint_1__pO__xGraphics: ; jsig II&gt;I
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
    call f_GDGameTitleCanvas_1__uget_specialAnimation ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 0
    push 0
    call f_jm_paintXY_3__hOII__xGraphics_int_int ; jsig IIII&gt;I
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
f_GDGameTitleCanvas_1__m_paintThreed_1__pO__xGraphics: ; jsig II&gt;I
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
    call f_GDGameTitleCanvas_1__uget_specialAnimation ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    push 0
    push 0
    push 0
    call f_jm_paintThreedXYZ_4__hOIII__xGraphics_int_int_int ; jsig IIIII&gt;I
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
