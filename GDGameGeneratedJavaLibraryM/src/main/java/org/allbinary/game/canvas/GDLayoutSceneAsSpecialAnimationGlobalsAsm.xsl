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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/><xsl:call-template name="fragment12"/><xsl:call-template name="fragment13"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment14"/><xsl:call-template name="fragment15"/><xsl:call-template name="fragment16"/><xsl:call-template name="fragment17"/><xsl:call-template name="fragment18"/><xsl:call-template name="fragment19"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutSceneAsSpecialAnimationGlobals</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>;game
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD0SpecialAnimationGlobals extends GDSceneGlobals
; jfield GD0SpecialAnimationGlobals logUtil commonStrings stringUtil EMPTY_STRING nullUtil arrayUtil groupFactory gameTickDisplayInfoSingleton smallIntegerSingletonFactory pointFactory gdNodeUtil touchMotionGestureFactory PROCESS_RELEASE highscoreSubmissionComplete LandscapeBasesGDNode PortraitBasesGDNode graphics ENEMY_OBJECT_GROUPS_NAME EnemyGroupInterface EnemyGDGameLayerListOfList EnemyGDGameLayerRemoveListOfList EnemyCacheGDGameLayerListOfList EnemyGDConditionWithGroupActionsList Invader1GDGameLayerList Invader1RemoveList Invader1RectangleList INVADER Invader2GDGameLayerList Invader2RemoveList Invader2RectangleList Invader3GDGameLayerList Invader3RemoveList Invader3RectangleList ShipGDGameLayerList ShipRemoveList ShipRectangleList SHIP BackgroundGDGameLayerList BackgroundRemoveList BackgroundRectangleList BulletGDGameLayerList BulletRemoveList BulletRectangleList LeftGDGameLayerList LeftRemoveList LeftRectangleList RightGDGameLayerList RightRemoveList RightRectangleList FireGDGameLayerList FireRemoveList FireRectangleList ScoreTEXTGDGameLayerList ScoreTEXTRemoveList ScoreTEXTRectangleList ScoreNUMGDGameLayerList ScoreNUMRemoveList ScoreNUMRectangleList UFOGDGameLayerList UFORemoveList UFORectangleList BombGDGameLayerList BombRemoveList BombRectangleList CountGDGameLayerList CountRemoveList CountRectangleList BombTextNUMGDGameLayerList BombTextNUMRemoveList BombTextNUMRectangleList BaseGDGameLayerList BaseRemoveList BaseRectangleList ShipGDInstanceGDGameLayerList BackgroundGDInstanceGDGameLayerList LeftGDInstanceGDGameLayerList RightGDInstanceGDGameLayerList FireGDInstanceGDGameLayerList ScoreTEXTGDInstanceGDGameLayerList ScoreNUMGDInstanceGDGameLayerList CountGDInstanceGDGameLayerList BombTextNUMGDInstanceGDGameLayerList BaseGDInstanceGDGameLayerList destroyOutsideBehavior Invader1CacheGDGameLayerList Invader2CacheGDGameLayerList Invader3CacheGDGameLayerList ShipCacheGDGameLayerList BackgroundCacheGDGameLayerList BulletCacheGDGameLayerList LeftCacheGDGameLayerList RightCacheGDGameLayerList FireCacheGDGameLayerList ScoreTEXTCacheGDGameLayerList ScoreNUMCacheGDGameLayerList UFOCacheGDGameLayerList BombCacheGDGameLayerList CountCacheGDGameLayerList BombTextNUMCacheGDGameLayerList BaseCacheGDGameLayerList INVADER1_OBJECT_NAME INVADER2_OBJECT_NAME INVADER3_OBJECT_NAME SHIP_OBJECT_NAME BACKGROUND_OBJECT_NAME BULLET_OBJECT_NAME LEFT_OBJECT_NAME RIGHT_OBJECT_NAME FIRE_OBJECT_NAME SCORETEXT_OBJECT_NAME SCORENUM_OBJECT_NAME UFO_OBJECT_NAME BOMB_OBJECT_NAME COUNT_OBJECT_NAME BOMBTEXTNUM_OBJECT_NAME BASE_OBJECT_NAME gdUtil gameGlobals gdExtensionGDNodes SPRITE TEXTOBJECT__TEXT enemyDirection enemyCount delayNominator enemyRow invader1Count invader2Count invader3Count UFOTime bombCount randomValue BOMB_MAX bombFrequency InvaderTimerTimeDelayHelper mouseButtonGDNode_19564 UFOTimerTimeDelayHelper eventListenerInterfaceLastPoint lastPointGDNode inUseMotionEventListIndex processingMotionEventListIndex motionEventListOfList inUseScrollingMotionEventListIndex processingScrollingMotionEventListIndex scrollingMotionEventListOfList lastMotionGestureInput lastScrollingMotionGestureInput Invader1GroupInterface Invader2GroupInterface Invader3GroupInterface ShipGroupInterface BackgroundGroupInterface BulletGroupInterface LeftGroupInterface RightGroupInterface FireGroupInterface ScoreTEXTGroupInterface ScoreNUMGroupInterface UFOGroupInterface BombGroupInterface CountGroupInterface BombTextNUMGroupInterface BaseGroupInterface Invader1GDGameLayerDestroyedList Invader2GDGameLayerDestroyedList Invader3GDGameLayerDestroyedList ShipGDGameLayerDestroyedList BackgroundGDGameLayerDestroyedList BulletGDGameLayerDestroyedList LeftGDGameLayerDestroyedList RightGDGameLayerDestroyedList FireGDGameLayerDestroyedList ScoreTEXTGDGameLayerDestroyedList ScoreNUMGDGameLayerDestroyedList UFOGDGameLayerDestroyedList BombGDGameLayerDestroyedList CountGDGameLayerDestroyedList BombTextNUMGDGameLayerDestroyedList BaseGDGameLayerDestroyedList layerManagerEventListener
; jreflect GD0SpecialAnimationGlobals logUtil:20:LogUtil commonStrings:18:CommonStrings stringUtil:18:StringUtil EMPTY_STRING:18:String nullUtil:18:NullUtil arrayUtil:18:ArrayUtil groupFactory:18:GroupFactory gameTickDisplayInfoSingleton:18:GameTickDisplayInfoSingleton smallIntegerSingletonFactory:18:SmallIntegerSingletonFactory pointFactory:18:PointFactory gdNodeUtil:18:GDNodeUtil touchMotionGestureFactory:18:TouchMotionGestureFactory PROCESS_RELEASE:17:String highscoreSubmissionComplete:1:boolean LandscapeBasesGDNode:1:GDNode PortraitBasesGDNode:1:GDNode graphics:17:Graphics ENEMY_OBJECT_GROUPS_NAME:17:String EnemyGroupInterface:17:Group EnemyGDGameLayerListOfList:17:BasicArrayList EnemyGDGameLayerRemoveListOfList:17:BasicArrayList EnemyCacheGDGameLayerListOfList:17:BasicArrayList EnemyGDConditionWithGroupActionsList:17:BasicArrayList Invader1GDGameLayerList:17:BasicArrayList Invader1RemoveList:17:BasicArrayList Invader1RectangleList:17:BasicArrayList INVADER:17:String Invader2GDGameLayerList:17:BasicArrayList Invader2RemoveList:17:BasicArrayList Invader2RectangleList:17:BasicArrayList Invader3GDGameLayerList:17:BasicArrayList Invader3RemoveList:17:BasicArrayList Invader3RectangleList:17:BasicArrayList ShipGDGameLayerList:17:BasicArrayList ShipRemoveList:17:BasicArrayList ShipRectangleList:17:BasicArrayList SHIP:17:String BackgroundGDGameLayerList:17:BasicArrayList BackgroundRemoveList:17:BasicArrayList BackgroundRectangleList:17:BasicArrayList BulletGDGameLayerList:17:BasicArrayList BulletRemoveList:17:BasicArrayList BulletRectangleList:17:BasicArrayList LeftGDGameLayerList:17:BasicArrayList LeftRemoveList:17:BasicArrayList LeftRectangleList:17:BasicArrayList RightGDGameLayerList:17:BasicArrayList RightRemoveList:17:BasicArrayList RightRectangleList:17:BasicArrayList FireGDGameLayerList:17:BasicArrayList FireRemoveList:17:BasicArrayList FireRectangleList:17:BasicArrayList ScoreTEXTGDGameLayerList:17:BasicArrayList ScoreTEXTRemoveList:17:BasicArrayList ScoreTEXTRectangleList:17:BasicArrayList ScoreNUMGDGameLayerList:17:BasicArrayList ScoreNUMRemoveList:17:BasicArrayList ScoreNUMRectangleList:17:BasicArrayList UFOGDGameLayerList:17:BasicArrayList UFORemoveList:17:BasicArrayList UFORectangleList:17:BasicArrayList BombGDGameLayerList:17:BasicArrayList BombRemoveList:17:BasicArrayList BombRectangleList:17:BasicArrayList CountGDGameLayerList:17:BasicArrayList CountRemoveList:17:BasicArrayList CountRectangleList:17:BasicArrayList BombTextNUMGDGameLayerList:17:BasicArrayList BombTextNUMRemoveList:17:BasicArrayList BombTextNUMRectangleList:17:BasicArrayList BaseGDGameLayerList:17:BasicArrayList BaseRemoveList:17:BasicArrayList BaseRectangleList:17:BasicArrayList ShipGDInstanceGDGameLayerList:17:BasicArrayList BackgroundGDInstanceGDGameLayerList:17:BasicArrayList LeftGDInstanceGDGameLayerList:17:BasicArrayList RightGDInstanceGDGameLayerList:17:BasicArrayList FireGDInstanceGDGameLayerList:17:BasicArrayList ScoreTEXTGDInstanceGDGameLayerList:17:BasicArrayList ScoreNUMGDInstanceGDGameLayerList:17:BasicArrayList CountGDInstanceGDGameLayerList:17:BasicArrayList BombTextNUMGDInstanceGDGameLayerList:17:BasicArrayList BaseGDInstanceGDGameLayerList:17:BasicArrayList destroyOutsideBehavior:17:GDBehavior Invader1CacheGDGameLayerList:17:BasicArrayList Invader2CacheGDGameLayerList:17:BasicArrayList Invader3CacheGDGameLayerList:17:BasicArrayList ShipCacheGDGameLayerList:17:BasicArrayList BackgroundCacheGDGameLayerList:17:BasicArrayList BulletCacheGDGameLayerList:17:BasicArrayList LeftCacheGDGameLayerList:17:BasicArrayList RightCacheGDGameLayerList:17:BasicArrayList FireCacheGDGameLayerList:17:BasicArrayList ScoreTEXTCacheGDGameLayerList:17:BasicArrayList ScoreNUMCacheGDGameLayerList:17:BasicArrayList UFOCacheGDGameLayerList:17:BasicArrayList BombCacheGDGameLayerList:17:BasicArrayList CountCacheGDGameLayerList:17:BasicArrayList BombTextNUMCacheGDGameLayerList:17:BasicArrayList BaseCacheGDGameLayerList:17:BasicArrayList INVADER1_OBJECT_NAME:17:String INVADER2_OBJECT_NAME:17:String INVADER3_OBJECT_NAME:17:String SHIP_OBJECT_NAME:17:String BACKGROUND_OBJECT_NAME:17:String BULLET_OBJECT_NAME:17:String LEFT_OBJECT_NAME:17:String RIGHT_OBJECT_NAME:17:String FIRE_OBJECT_NAME:17:String SCORETEXT_OBJECT_NAME:17:String SCORENUM_OBJECT_NAME:17:String UFO_OBJECT_NAME:17:String BOMB_OBJECT_NAME:17:String COUNT_OBJECT_NAME:17:String BOMBTEXTNUM_OBJECT_NAME:17:String BASE_OBJECT_NAME:17:String gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals gdExtensionGDNodes:18:GDExtensionGDNodes SPRITE:17:String TEXTOBJECT__TEXT:17:String enemyDirection:1:int enemyCount:1:int delayNominator:1:int enemyRow:1:int invader1Count:1:int invader2Count:1:int invader3Count:1:int UFOTime:1:long bombCount:1:int randomValue:1:int BOMB_MAX:1:int bombFrequency:1:int InvaderTimerTimeDelayHelper:1:TimeDelayHelper mouseButtonGDNode_19564:1:GDNode UFOTimerTimeDelayHelper:1:TimeDelayHelper eventListenerInterfaceLastPoint:1:GDMotionGestureEventListener lastPointGDNode:1:GDNode inUseMotionEventListIndex:1:int processingMotionEventListIndex:1:int motionEventListOfList:1:BasicArrayList[] inUseScrollingMotionEventListIndex:1:int processingScrollingMotionEventListIndex:1:int scrollingMotionEventListOfList:1:BasicArrayList[] lastMotionGestureInput:0:MotionGestureInput lastScrollingMotionGestureInput:0:MotionGestureInput Invader1GroupInterface:16:Group Invader2GroupInterface:16:Group Invader3GroupInterface:16:Group ShipGroupInterface:16:Group BackgroundGroupInterface:16:Group BulletGroupInterface:16:Group LeftGroupInterface:16:Group RightGroupInterface:16:Group FireGroupInterface:16:Group ScoreTEXTGroupInterface:16:Group ScoreNUMGroupInterface:16:Group UFOGroupInterface:16:Group BombGroupInterface:16:Group CountGroupInterface:16:Group BombTextNUMGroupInterface:16:Group BaseGroupInterface:16:Group Invader1GDGameLayerDestroyedList:17:BasicArrayList Invader2GDGameLayerDestroyedList:17:BasicArrayList Invader3GDGameLayerDestroyedList:17:BasicArrayList ShipGDGameLayerDestroyedList:17:BasicArrayList BackgroundGDGameLayerDestroyedList:17:BasicArrayList BulletGDGameLayerDestroyedList:17:BasicArrayList LeftGDGameLayerDestroyedList:17:BasicArrayList RightGDGameLayerDestroyedList:17:BasicArrayList FireGDGameLayerDestroyedList:17:BasicArrayList ScoreTEXTGDGameLayerDestroyedList:17:BasicArrayList ScoreNUMGDGameLayerDestroyedList:17:BasicArrayList UFOGDGameLayerDestroyedList:17:BasicArrayList BombGDGameLayerDestroyedList:17:BasicArrayList CountGDGameLayerDestroyedList:17:BasicArrayList BombTextNUMGDGameLayerDestroyedList:17:BasicArrayList BaseGDGameLayerDestroyedList:17:BasicArrayList layerManagerEventListener:18:LayerManagerEventListener
; jprim GD0SpecialAnimationGlobals highscoreSubmissionComplete enemyDirection enemyCount delayNominator enemyRow invader1Count invader2Count invader3Count UFOTime bombCount randomValue BOMB_MAX bombFrequency inUseMotionEventListIndex processingMotionEventListIndex inUseScrollingMotionEventListIndex processingScrollingMotionEventListIndex
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>; jfref GD0SpecialAnimationGlobals logUtil:LogUtil commonStrings:CommonStrings stringUtil:StringUtil EMPTY_STRING:String nullUtil:NullUtil arrayUtil:ArrayUtil groupFactory:GroupFactory gameTickDisplayInfoSingleton:GameTickDisplayInfoSingleton smallIntegerSingletonFactory:SmallIntegerSingletonFactory pointFactory:PointFactory gdNodeUtil:GDNodeUtil touchMotionGestureFactory:TouchMotionGestureFactory PROCESS_RELEASE:String LandscapeBasesGDNode:GDNode PortraitBasesGDNode:GDNode graphics:Graphics ENEMY_OBJECT_GROUPS_NAME:String EnemyGroupInterface:Group EnemyGDGameLayerListOfList:BasicArrayList EnemyGDGameLayerRemoveListOfList:BasicArrayList EnemyCacheGDGameLayerListOfList:BasicArrayList EnemyGDConditionWithGroupActionsList:BasicArrayList Invader1GDGameLayerList:BasicArrayList Invader1RemoveList:BasicArrayList Invader1RectangleList:BasicArrayList INVADER:String Invader2GDGameLayerList:BasicArrayList Invader2RemoveList:BasicArrayList Invader2RectangleList:BasicArrayList Invader3GDGameLayerList:BasicArrayList Invader3RemoveList:BasicArrayList Invader3RectangleList:BasicArrayList ShipGDGameLayerList:BasicArrayList ShipRemoveList:BasicArrayList ShipRectangleList:BasicArrayList SHIP:String BackgroundGDGameLayerList:BasicArrayList BackgroundRemoveList:BasicArrayList BackgroundRectangleList:BasicArrayList BulletGDGameLayerList:BasicArrayList BulletRemoveList:BasicArrayList BulletRectangleList:BasicArrayList LeftGDGameLayerList:BasicArrayList LeftRemoveList:BasicArrayList LeftRectangleList:BasicArrayList RightGDGameLayerList:BasicArrayList RightRemoveList:BasicArrayList RightRectangleList:BasicArrayList FireGDGameLayerList:BasicArrayList FireRemoveList:BasicArrayList FireRectangleList:BasicArrayList ScoreTEXTGDGameLayerList:BasicArrayList ScoreTEXTRemoveList:BasicArrayList ScoreTEXTRectangleList:BasicArrayList ScoreNUMGDGameLayerList:BasicArrayList ScoreNUMRemoveList:BasicArrayList ScoreNUMRectangleList:BasicArrayList UFOGDGameLayerList:BasicArrayList UFORemoveList:BasicArrayList UFORectangleList:BasicArrayList BombGDGameLayerList:BasicArrayList BombRemoveList:BasicArrayList BombRectangleList:BasicArrayList CountGDGameLayerList:BasicArrayList CountRemoveList:BasicArrayList CountRectangleList:BasicArrayList BombTextNUMGDGameLayerList:BasicArrayList BombTextNUMRemoveList:BasicArrayList BombTextNUMRectangleList:BasicArrayList BaseGDGameLayerList:BasicArrayList BaseRemoveList:BasicArrayList BaseRectangleList:BasicArrayList ShipGDInstanceGDGameLayerList:BasicArrayList BackgroundGDInstanceGDGameLayerList:BasicArrayList LeftGDInstanceGDGameLayerList:BasicArrayList RightGDInstanceGDGameLayerList:BasicArrayList FireGDInstanceGDGameLayerList:BasicArrayList ScoreTEXTGDInstanceGDGameLayerList:BasicArrayList ScoreNUMGDInstanceGDGameLayerList:BasicArrayList CountGDInstanceGDGameLayerList:BasicArrayList BombTextNUMGDInstanceGDGameLayerList:BasicArrayList BaseGDInstanceGDGameLayerList:BasicArrayList destroyOutsideBehavior:GDBehavior Invader1CacheGDGameLayerList:BasicArrayList Invader2CacheGDGameLayerList:BasicArrayList Invader3CacheGDGameLayerList:BasicArrayList ShipCacheGDGameLayerList:BasicArrayList BackgroundCacheGDGameLayerList:BasicArrayList BulletCacheGDGameLayerList:BasicArrayList LeftCacheGDGameLayerList:BasicArrayList RightCacheGDGameLayerList:BasicArrayList FireCacheGDGameLayerList:BasicArrayList ScoreTEXTCacheGDGameLayerList:BasicArrayList ScoreNUMCacheGDGameLayerList:BasicArrayList UFOCacheGDGameLayerList:BasicArrayList BombCacheGDGameLayerList:BasicArrayList CountCacheGDGameLayerList:BasicArrayList BombTextNUMCacheGDGameLayerList:BasicArrayList BaseCacheGDGameLayerList:BasicArrayList INVADER1_OBJECT_NAME:String INVADER2_OBJECT_NAME:String INVADER3_OBJECT_NAME:String SHIP_OBJECT_NAME:String BACKGROUND_OBJECT_NAME:String BULLET_OBJECT_NAME:String LEFT_OBJECT_NAME:String RIGHT_OBJECT_NAME:String FIRE_OBJECT_NAME:String SCORETEXT_OBJECT_NAME:String SCORENUM_OBJECT_NAME:String UFO_OBJECT_NAME:String BOMB_OBJECT_NAME:String COUNT_OBJECT_NAME:String BOMBTEXTNUM_OBJECT_NAME:String BASE_OBJECT_NAME:String gdUtil:GDUtil gameGlobals:GDGameGlobals gdExtensionGDNodes:GDExtensionGDNodes SPRITE:String TEXTOBJECT__TEXT:String InvaderTimerTimeDelayHelper:TimeDelayHelper mouseButtonGDNode_19564:GDNode UFOTimerTimeDelayHelper:TimeDelayHelper eventListenerInterfaceLastPoint:GDMotionGestureEventListener lastPointGDNode:GDNode motionEventListOfList:BasicArrayList[] scrollingMotionEventListOfList:BasicArrayList[] lastMotionGestureInput:MotionGestureInput lastScrollingMotionGestureInput:MotionGestureInput Invader1GroupInterface:Group Invader2GroupInterface:Group Invader3GroupInterface:Group ShipGroupInterface:Group BackgroundGroupInterface:Group BulletGroupInterface:Group LeftGroupInterface:Group RightGroupInterface:Group FireGroupInterface:Group ScoreTEXTGroupInterface:Group ScoreNUMGroupInterface:Group UFOGroupInterface:Group BombGroupInterface:Group CountGroupInterface:Group BombTextNUMGroupInterface:Group BaseGroupInterface:Group Invader1GDGameLayerDestroyedList:BasicArrayList Invader2GDGameLayerDestroyedList:BasicArrayList Invader3GDGameLayerDestroyedList:BasicArrayList ShipGDGameLayerDestroyedList:BasicArrayList BackgroundGDGameLayerDestroyedList:BasicArrayList BulletGDGameLayerDestroyedList:BasicArrayList LeftGDGameLayerDestroyedList:BasicArrayList RightGDGameLayerDestroyedList:BasicArrayList FireGDGameLayerDestroyedList:BasicArrayList ScoreTEXTGDGameLayerDestroyedList:BasicArrayList ScoreNUMGDGameLayerDestroyedList:BasicArrayList UFOGDGameLayerDestroyedList:BasicArrayList BombGDGameLayerDestroyedList:BasicArrayList CountGDGameLayerDestroyedList:BasicArrayList BombTextNUMGDGameLayerDestroyedList:BasicArrayList BaseGDGameLayerDestroyedList:BasicArrayList layerManagerEventListener:LayerManagerEventListener
section .data
g_GD0SpecialAnimationGlobals__sinit: dq 0
g_GD0SpecialAnimationGlobals__sv_instance: dq 0
section .text
f_GD0SpecialAnimationGlobals__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD0SpecialAnimationGlobals__clinit ; jsig &gt;I
    push qword [g_GD0SpecialAnimationGlobals__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD0SpecialAnimationGlobals__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD0SpecialAnimationGlobals__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD0SpecialAnimationGlobals__sv_instance]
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
f_GD0SpecialAnimationGlobals__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0SpecialAnimationGlobals__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0SpecialAnimationGlobals__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_GDSceneGlobals__clinit ; jsig &gt;I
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
    lea rax, [g_GD0SpecialAnimationGlobals__sv_instance]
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
; jstr f2ced99c135221a92525 15 112 114 111 99 101 115 115 82 101 108 101 97 115 101 100
; jstr ec38f1549c621cd54e03 5 69 110 101 109 121
; jstr c6391e09c826f11612d7 7 73 110 118 97 100 101 114
; jstr fc5bf4e5bf9d9e0dd925 4 83 104 105 112
; jstr 238f25c3014ac6a7805e 8 73 110 118 97 100 101 114 49
; jstr 68d867eb5ea3a2152295 8 73 110 118 97 100 101 114 50
; jstr 602bcc5275671bbf25f4 8 73 110 118 97 100 101 114 51
; jstr 9d4b7d0a9176026045c6 10 66 97 99 107 103 114 111 117 110 100
; jstr bbdab39e50374c09957c 6 66 117 108 108 101 116
; jstr 6861eefc7e645ef24ca7 4 76 101 102 116
; jstr f8241dd6e8e5f7836553 5 82 105 103 104 116
; jstr 894495d637698196348d 4 70 105 114 101
; jstr b6d7465a0ff02484752b 9 83 99 111 114 101 84 69 88 84
; jstr 967473b104992df6790e 8 83 99 111 114 101 78 85 77
; jstr 37a81814a171cce73a0b 3 85 70 79
; jstr 0bbc51255586c674e4aa 4 66 111 109 98
; jstr 2cc60d64ae2ab0f3abb4 5 67 111 117 110 116
; jstr de5b44a7535be672e0d3 11 66 111 109 98 84 101 120 116 78 85 77
; jstr f9713289ba8706eeaf61 4 66 97 115 101
f_GD0SpecialAnimationGlobals__initFields: ; jsig I&gt;I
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
    call f_LogUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_logUtil ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGlobals__uset_commonStrings ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGlobals__uset_stringUtil ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_stringUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_EMPTY_STRING ; jsig II&gt;I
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
    call f_NullUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_nullUtil ; jsig II&gt;I
    add rsp, 16
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>    push qword [rbp-8]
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
    call f_ArrayUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_arrayUtil ; jsig II&gt;I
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
    call f_GroupFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_groupFactory ; jsig II&gt;I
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
    call f_GameTickDisplayInfoSingleton__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_gameTickDisplayInfoSingleton ; jsig II&gt;I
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
    call f_SmallIntegerSingletonFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_smallIntegerSingletonFactory ; jsig II&gt;I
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
    call f_PointFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_pointFactory ; jsig II&gt;I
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
    call f_GDNodeUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_gdNodeUtil ; jsig II&gt;I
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
    call f_TouchMotionGestureFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_touchMotionGestureFactory ; jsig II&gt;I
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
    lea rax, [jlso_f2ced99c135221a92525]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_PROCESS_RELEASE ; jsig II&gt;I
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
    push 0
    call f_GD0SpecialAnimationGlobals__uset_highscoreSubmissionComplete ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_gdNodeUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_GDNODE__of_org_dallbinary_dgame_dlayout_dGDNodeUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_LandscapeBasesGDNode ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGlobals__uget_gdNodeUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_GDNODE__of_org_dallbinary_dgame_dlayout_dGDNodeUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_PortraitBasesGDNode ; jsig II&gt;I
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
    call f_Graphics__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_graphics ; jsig II&gt;I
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
    lea rax, [jlso_ec38f1549c621cd54e03]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ENEMY_OBJECT_GROUPS_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_ENEMY_OBJECT_GROUPS_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGlobals__uset_EnemyGroupInterface ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_EnemyGDGameLayerListOfList ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_EnemyGDGameLayerRemoveListOfList ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_EnemyCacheGDGameLayerListOfList ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_EnemyGDConditionWithGroupActionsList ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_Invader1GDGameLayerList ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_Invader1RemoveList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_Invader1RectangleList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_c6391e09c826f11612d7]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_INVADER ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_Invader2GDGameLayerList ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_Invader2RemoveList ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_Invader2RectangleList ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_Invader3GDGameLayerList ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_Invader3RemoveList ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_Invader3RectangleList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ShipGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ShipRemoveList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ShipRectangleList ; jsig II&gt;I
    add rsp, 16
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
    lea rax, [jlso_fc5bf4e5bf9d9e0dd925]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_SHIP ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BackgroundGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BackgroundRemoveList ; jsig II&gt;I
    add rsp, 16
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BackgroundRectangleList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BulletGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BulletRemoveList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BulletRectangleList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_LeftGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_LeftRemoveList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_LeftRectangleList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_RightGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_RightRemoveList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_RightRectangleList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_FireGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_FireRemoveList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_FireRectangleList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ScoreTEXTGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ScoreTEXTRemoveList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ScoreTEXTRectangleList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ScoreNUMGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ScoreNUMRemoveList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ScoreNUMRectangleList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_UFOGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_UFORemoveList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_UFORectangleList ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BombGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BombRemoveList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BombRectangleList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_CountGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_CountRemoveList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_CountRectangleList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BombTextNUMGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BombTextNUMRemoveList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BombTextNUMRectangleList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BaseGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BaseRemoveList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BaseRectangleList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ShipGDInstanceGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BackgroundGDInstanceGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_LeftGDInstanceGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_RightGDInstanceGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_FireGDInstanceGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ScoreTEXTGDInstanceGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ScoreNUMGDInstanceGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_CountGDInstanceGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BombTextNUMGDInstanceGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BaseGDInstanceGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_DestroyOutsideBehavior__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_destroyOutsideBehavior ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_Invader1CacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_Invader2CacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_Invader3CacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ShipCacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BackgroundCacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BulletCacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_LeftCacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_RightCacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L92
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L92:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_FireCacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ScoreTEXTCacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ScoreNUMCacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_UFOCacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BombCacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_CountCacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BombTextNUMCacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BaseCacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_238f25c3014ac6a7805e]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_INVADER1_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_68d867eb5ea3a2152295]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_INVADER2_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_602bcc5275671bbf25f4]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_INVADER3_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>.L103:
    push qword [rbp+16]
    lea rax, [jlso_fc5bf4e5bf9d9e0dd925]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_SHIP_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_9d4b7d0a9176026045c6]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BACKGROUND_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_bbdab39e50374c09957c]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BULLET_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_6861eefc7e645ef24ca7]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_LEFT_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_f8241dd6e8e5f7836553]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_RIGHT_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_894495d637698196348d]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_FIRE_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_b6d7465a0ff02484752b]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_SCORETEXT_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L110
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L110:
    push qword [rbp+16]
    lea rax, [jlso_967473b104992df6790e]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_SCORENUM_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_37a81814a171cce73a0b]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_UFO_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_0bbc51255586c674e4aa]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BOMB_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_2cc60d64ae2ab0f3abb4]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_COUNT_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_de5b44a7535be672e0d3]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BOMBTEXTNUM_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_f9713289ba8706eeaf61]
    shr rax, 3
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BASE_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GDUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_gdUtil ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GDGameGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_gameGlobals ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GDExtensionGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_gdExtensionGDNodes ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SPRITE__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_SPRITE ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TEXTOBJECT__TEXT__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_TEXTOBJECT__TEXT ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_enemyDirection ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_enemyCount ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_delayNominator ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_enemyRow ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_invader1Count ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_invader2Count ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_invader3Count ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L128
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L128:
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_UFOTime ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_bombCount ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_randomValue ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_BOMB_MAX ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_bombFrequency ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>    add rsp, 16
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
    push qword [rbp+16]
    mov rax, 1000
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_delayNominator ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_Variable_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    mov rcx, rax
    pop rax
    imul rax, rcx
    movsxd rax, eax
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_gdUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_defaultDenominator__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_GlobalVariable_1__hI__xint ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jidiv ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_TimeDelayHelper__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_InvaderTimerTimeDelayHelper ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_gdNodeUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_GDNODE__of_org_dallbinary_dgame_dlayout_dGDNodeUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_mouseButtonGDNode_19564 ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    mov rax, 1000
    imul rax, rax, 15
    movsxd rax, eax
    push rax
    call f_TimeDelayHelper__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_UFOTimerTimeDelayHelper ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GDMotionGestureEventListener__sget_NULL_GD_MOTION_GESTURE_EVENT_LISTENER ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__uset_eventListenerInterfaceLastPoint ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_gdNodeUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_GDNODE__of_org_dallbinary_dgame_dlayout_dGDNodeUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_lastPointGDNode ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_inUseMotionEventListIndex ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_processingMotionEventListIndex ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 2
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-16], rax
    push qword [rbp-16]
    push 0
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-16]
    push 1
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-16]
    push rax
    call f_GD0SpecialAnimationGlobals__uset_motionEventListOfList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_inUseScrollingMotionEventListIndex ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_processingScrollingMotionEventListIndex ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 2
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-16], rax
    push qword [rbp-16]
    push 0
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-16]
    push 1
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-16]
    push rax
    call f_GD0SpecialAnimationGlobals__uset_scrollingMotionEventListOfList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_touchMotionGestureFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NO_MOTION ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_lastMotionGestureInput ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_touchMotionGestureFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NO_MOTION ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_lastScrollingMotionGestureInput ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L146
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L146:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_Invader1GDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_Invader2GDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_Invader3GDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ShipGDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BackgroundGDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BulletGDGameLayerDestroyedList ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_LeftGDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_RightGDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_FireGDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ScoreTEXTGDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ScoreNUMGDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_UFOGDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BombGDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_CountGDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BombTextNUMGDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BaseGDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
f_GD0SpecialAnimationGlobals__s_getInstanceOrCreate_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0SpecialAnimationGlobals__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0SpecialAnimationGlobals__sget_instance ; jsig &gt;I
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
    call f_GD0SpecialAnimationGlobals__new_0 ; jsig &gt;I
    push rax
    call f_GD0SpecialAnimationGlobals__sset_instance ; jsig I&gt;I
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
    call f_GD0SpecialAnimationGlobals__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0SpecialAnimationGlobals ; jsig I&gt;I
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
f_GD0SpecialAnimationGlobals__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD0SpecialAnimationGlobals__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD0SpecialAnimationGlobals__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD0SpecialAnimationGlobals ; jsig I&gt;I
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
f_GD0SpecialAnimationGlobals__m_reset_0: ; jsig I&gt;I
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
    push 0
    call f_GD0SpecialAnimationGlobals__uset_enemyDirection ; jsig II&gt;I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_enemyCount ; jsig II&gt;I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_delayNominator ; jsig II&gt;I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_enemyRow ; jsig II&gt;I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_invader1Count ; jsig II&gt;I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_invader2Count ; jsig II&gt;I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_invader3Count ; jsig II&gt;I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_UFOTime ; jsig II&gt;I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_bombCount ; jsig II&gt;I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_randomValue ; jsig II&gt;I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_BOMB_MAX ; jsig II&gt;I
    add rsp, 16
    push qword [rbp+16]
    push 0
    call f_GD0SpecialAnimationGlobals__uset_bombFrequency ; jsig II&gt;I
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
f_GD0SpecialAnimationGlobals__init_0: ; jsig I&gt;I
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
    call f_GDSceneGlobals__init_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimationGlobals__initFields ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_INVADER1_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGlobals__uset_Invader1GroupInterface ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_INVADER2_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGlobals__uset_Invader2GroupInterface ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_INVADER3_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGlobals__uset_Invader3GroupInterface ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_SHIP_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ShipGroupInterface ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_BACKGROUND_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BackgroundGroupInterface ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_BULLET_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BulletGroupInterface ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_LEFT_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGlobals__uset_LeftGroupInterface ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_RIGHT_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGlobals__uset_RightGroupInterface ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_FIRE_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGlobals__uset_FireGroupInterface ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_SCORETEXT_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ScoreTEXTGroupInterface ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_SCORENUM_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGlobals__uset_ScoreNUMGroupInterface ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_UFO_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGlobals__uset_UFOGroupInterface ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_BOMB_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BombGroupInterface ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_COUNT_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGlobals__uset_CountGroupInterface ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_BOMBTEXTNUM_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BombTextNUMGroupInterface ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_BASE_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGlobals__uset_BaseGroupInterface ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>    add rsp, 16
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
    call f_GD0SpecialAnimationGlobals__uget_EnemyGDGameLayerListOfList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_Invader1GDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_1__hO ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGlobals__uget_EnemyGDGameLayerRemoveListOfList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_Invader1RemoveList ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_1__hO ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGlobals__uget_EnemyCacheGDGameLayerListOfList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_Invader1CacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_1__hO ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGlobals__uget_EnemyGDGameLayerListOfList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_Invader2GDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_1__hO ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGlobals__uget_EnemyGDGameLayerRemoveListOfList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_Invader2RemoveList ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_1__hO ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_EnemyCacheGDGameLayerListOfList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_Invader2CacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_1__hO ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_EnemyGDGameLayerListOfList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_Invader3GDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_1__hO ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_EnemyGDGameLayerRemoveListOfList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_Invader3RemoveList ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_1__hO ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_EnemyCacheGDGameLayerListOfList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_Invader3CacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_add_1__hO ; jsig II&gt;I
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
    call f_LayerManagerEventHandler__s_getInstance_0 ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
    call f_jr_lin ; jsig I&gt;I
    add rsp, 8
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
    push qword [rbp+16]
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD0SpecialAnimationGlobals__uset_layerManagerEventListener ; jsig II&gt;I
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
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals__uget_layerManagerEventListener ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addListener_1__hO ; jsig II&gt;I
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
f_GD0SpecialAnimationGlobals__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0SpecialAnimationGlobals__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0SpecialAnimationGlobals
    push jsize_GD0SpecialAnimationGlobals
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD0SpecialAnimationGlobals__init_0 ; jsig I&gt;I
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
f_GD0SpecialAnimationGlobals__m_layerManagerEventListenerRemove_1__pO__xAllBinaryLayer: ; jsig II&gt;I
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
    call f_GD0SpecialAnimationGlobals__uget_Invader1GDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_Invader1GDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_remove_1__hO__xAllBinaryLayer ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_Invader1CacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_Invader1CacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hO__xAllBinaryLayer ; jsig II&gt;I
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
.L7:
.L5:
    jmp .L8
.L1:
    cmp qword [g_jexc], 0
    je .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L9:
.L8:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_Invader2GDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L10
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_Invader2GDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_remove_1__hO__xAllBinaryLayer ; jsig II&gt;I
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_Invader2CacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L12
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_Invader2CacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hO__xAllBinaryLayer ; jsig II&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>    add rsp, 16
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
.L12:
    cmp qword [g_jexc], 0
    je .L15
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L16
.L15:
.L16:
.L14:
    jmp .L17
.L10:
    cmp qword [g_jexc], 0
    je .L18
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L18:
.L17:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_Invader3GDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L19
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_Invader3GDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_remove_1__hO__xAllBinaryLayer ; jsig II&gt;I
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_Invader3CacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L21
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_Invader3CacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hO__xAllBinaryLayer ; jsig II&gt;I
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
    jmp .L23
.L21:
    cmp qword [g_jexc], 0
    je .L24
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L25
.L24:
.L25:
.L23:
    jmp .L26
.L19:
    cmp qword [g_jexc], 0
    je .L27
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L27:
.L26:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_ShipGDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L28
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_ShipGDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_remove_1__hO__xAllBinaryLayer ; jsig II&gt;I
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_ShipCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L30
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_ShipCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hO__xAllBinaryLayer ; jsig II&gt;I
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
    jmp .L32
.L30:
    cmp qword [g_jexc], 0
    je .L33
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L34
.L33:
.L34:
.L32:
    jmp .L35
.L28:
    cmp qword [g_jexc], 0
    je .L36
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L36:
.L35:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_BackgroundGDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L37
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_BackgroundGDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_remove_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_BackgroundCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L39
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_BackgroundCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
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
    jmp .L41
.L39:
    cmp qword [g_jexc], 0
    je .L42
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L43
.L42:
.L43:
.L41:
    jmp .L44
.L37:
    cmp qword [g_jexc], 0
    je .L45
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L45:
.L44:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_BulletGDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L46
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_BulletGDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_remove_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_BulletCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L48
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_BulletCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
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
    jmp .L50
.L48:
    cmp qword [g_jexc], 0
    je .L51
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L52
.L51:
.L52:
.L50:
    jmp .L53
.L46:
    cmp qword [g_jexc], 0
    je .L54
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L54:
.L53:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_LeftGDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L55
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_LeftGDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_remove_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_LeftCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L57
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_LeftCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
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
    jmp .L59
.L57:
    cmp qword [g_jexc], 0
    je .L60
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L61
.L60:
.L61:
.L59:
    jmp .L62
.L55:
    cmp qword [g_jexc], 0
    je .L63
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L63:
.L62:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_RightGDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L64
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_RightGDGameLayerDestroyedList ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_remove_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_RightCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L66
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_RightCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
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
    jmp .L68
.L66:
    cmp qword [g_jexc], 0
    je .L69
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L70
.L69:
.L70:
.L68:
    jmp .L71
.L64:
    cmp qword [g_jexc], 0
    je .L72
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L72:
.L71:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_FireGDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L73
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_FireGDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_remove_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_FireCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L75
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_FireCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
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
    jmp .L77
.L75:
    cmp qword [g_jexc], 0
    je .L78
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L79
.L78:
.L79:
.L77:
    jmp .L80
.L73:
    cmp qword [g_jexc], 0
    je .L81
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L81:
.L80:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_UFOGDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L82
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_UFOGDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_remove_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_UFOCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L84
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_UFOCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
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
    jmp .L86
.L84:
    cmp qword [g_jexc], 0
    je .L87
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L88
.L87:
.L88:
.L86:
    jmp .L89
.L82:
    cmp qword [g_jexc], 0
    je .L90
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L90:
.L89:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_BombGDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L91
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_BombGDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_remove_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
    add rsp, 8
    test rax, rax
    jz .L92
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L92:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_BombCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L93
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_BombCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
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
    jmp .L95
.L93:
    cmp qword [g_jexc], 0
    je .L96
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L97
.L96:
.L97:
.L95:
    jmp .L98
.L91:
    cmp qword [g_jexc], 0
    je .L99
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L99:
.L98:
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_BaseGDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L100
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_BaseGDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_remove_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp-8]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_BaseCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L102
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals__uget_BaseCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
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
    jmp .L104
.L102:
    cmp qword [g_jexc], 0
    je .L105
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
    jmp .L106
.L105:
.L106:
.L104:
    jmp .L107
.L100:
    cmp qword [g_jexc], 0
    je .L108
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L108:
.L107:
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

; jclass GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener extends LayerManagerEventListener
; jfield GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener jouter gdGameGlobals
; jreflect GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener gdGameGlobals:18:GD0SpecialAnimationGlobals
; jfref GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener jouter:GD0SpecialAnimationGlobals gdGameGlobals:GD0SpecialAnimationGlobals
; jouter GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener GD0SpecialAnimationGlobals
section .data
g_GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__sinit: dq 0
section .text
f_GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_LayerManagerEventListener__clinit ; jsig &gt;I
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>    add rsp, 8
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
f_GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__initFields: ; jsig I&gt;I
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
f_GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__init_2: ; jsig III&gt;I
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
    push qword [rbp+32]
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__uset_jouter ; jsig II&gt;I
    add rsp, 16
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+32]
    call f_LayerManagerEventListener__init_0 ; jsig I&gt;I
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
    call f_GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__initFields ; jsig I&gt;I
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
    call f_GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__uset_gdGameGlobals ; jsig II&gt;I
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
f_GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__new_2: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener
    push jsize_GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__init_2 ; jsig III&gt;I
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
f_GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__m_onDeleteLayerManagerEvent_1__pO__xLayerManagerEvent: ; jsig II&gt;I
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
    push qword [rbp-16]
    call f_jm_getLayerInterface_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    push qword [rbp+24]
    call f_GD0SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__uget_gdGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_layerManagerEventListenerRemove_1__hO__xAllBinaryLayer ; jsig II&gt;I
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

</xsl:text>
</xsl:template>

<xsl:template name="fragment14">
<xsl:text>;game
; Generated Code Do Not Modify
; jpackage org.allbinary.game.canvas

; jclass GD1SpecialAnimationGlobals extends GDSceneGlobals
; jfield GD1SpecialAnimationGlobals logUtil commonStrings stringUtil EMPTY_STRING nullUtil arrayUtil groupFactory gameTickDisplayInfoSingleton smallIntegerSingletonFactory pointFactory gdNodeUtil touchMotionGestureFactory PROCESS_RELEASE highscoreSubmissionComplete graphics BackgroundGDGameLayerList BackgroundRemoveList BackgroundRectangleList TitleGDGameLayerList TitleRemoveList TitleRectangleList Instruction1GDGameLayerList Instruction1RemoveList Instruction1RectangleList Instruction2GDGameLayerList Instruction2RemoveList Instruction2RectangleList Instruction1bGDGameLayerList Instruction1bRemoveList Instruction1bRectangleList BackgroundGDInstanceGDGameLayerList TitleGDInstanceGDGameLayerList Instruction1GDInstanceGDGameLayerList Instruction2GDInstanceGDGameLayerList Instruction1bGDInstanceGDGameLayerList BackgroundCacheGDGameLayerList TitleCacheGDGameLayerList Instruction1CacheGDGameLayerList Instruction2CacheGDGameLayerList Instruction1bCacheGDGameLayerList BACKGROUND_OBJECT_NAME TITLE_OBJECT_NAME INSTRUCTION1_OBJECT_NAME INSTRUCTION2_OBJECT_NAME INSTRUCTION1B_OBJECT_NAME gdUtil gameGlobals gdExtensionGDNodes SPRITE TEXTOBJECT__TEXT mouseButtonGDNode_22392 eventListenerInterfaceLastPoint lastPointGDNode inUseMotionEventListIndex processingMotionEventListIndex motionEventListOfList inUseScrollingMotionEventListIndex processingScrollingMotionEventListIndex scrollingMotionEventListOfList lastMotionGestureInput lastScrollingMotionGestureInput BackgroundGroupInterface TitleGroupInterface Instruction1GroupInterface Instruction2GroupInterface Instruction1bGroupInterface BackgroundGDGameLayerDestroyedList TitleGDGameLayerDestroyedList Instruction1GDGameLayerDestroyedList Instruction2GDGameLayerDestroyedList Instruction1bGDGameLayerDestroyedList layerManagerEventListener
; jreflect GD1SpecialAnimationGlobals logUtil:20:LogUtil commonStrings:18:CommonStrings stringUtil:18:StringUtil EMPTY_STRING:18:String nullUtil:18:NullUtil arrayUtil:18:ArrayUtil groupFactory:18:GroupFactory gameTickDisplayInfoSingleton:18:GameTickDisplayInfoSingleton smallIntegerSingletonFactory:18:SmallIntegerSingletonFactory pointFactory:18:PointFactory gdNodeUtil:18:GDNodeUtil touchMotionGestureFactory:18:TouchMotionGestureFactory PROCESS_RELEASE:17:String highscoreSubmissionComplete:1:boolean graphics:17:Graphics BackgroundGDGameLayerList:17:BasicArrayList BackgroundRemoveList:17:BasicArrayList BackgroundRectangleList:17:BasicArrayList TitleGDGameLayerList:17:BasicArrayList TitleRemoveList:17:BasicArrayList TitleRectangleList:17:BasicArrayList Instruction1GDGameLayerList:17:BasicArrayList Instruction1RemoveList:17:BasicArrayList Instruction1RectangleList:17:BasicArrayList Instruction2GDGameLayerList:17:BasicArrayList Instruction2RemoveList:17:BasicArrayList Instruction2RectangleList:17:BasicArrayList Instruction1bGDGameLayerList:17:BasicArrayList Instruction1bRemoveList:17:BasicArrayList Instruction1bRectangleList:17:BasicArrayList BackgroundGDInstanceGDGameLayerList:17:BasicArrayList TitleGDInstanceGDGameLayerList:17:BasicArrayList Instruction1GDInstanceGDGameLayerList:17:BasicArrayList Instruction2GDInstanceGDGameLayerList:17:BasicArrayList Instruction1bGDInstanceGDGameLayerList:17:BasicArrayList BackgroundCacheGDGameLayerList:17:BasicArrayList TitleCacheGDGameLayerList:17:BasicArrayList Instruction1CacheGDGameLayerList:17:BasicArrayList Instruction2CacheGDGameLayerList:17:BasicArrayList Instruction1bCacheGDGameLayerList:17:BasicArrayList BACKGROUND_OBJECT_NAME:17:String TITLE_OBJECT_NAME:17:String INSTRUCTION1_OBJECT_NAME:17:String INSTRUCTION2_OBJECT_NAME:17:String INSTRUCTION1B_OBJECT_NAME:17:String gdUtil:18:GDUtil gameGlobals:18:GDGameGlobals gdExtensionGDNodes:18:GDExtensionGDNodes SPRITE:17:String TEXTOBJECT__TEXT:17:String mouseButtonGDNode_22392:1:GDNode eventListenerInterfaceLastPoint:1:GDMotionGestureEventListener lastPointGDNode:1:GDNode inUseMotionEventListIndex:1:int processingMotionEventListIndex:1:int motionEventListOfList:1:BasicArrayList[] inUseScrollingMotionEventListIndex:1:int processingScrollingMotionEventListIndex:1:int scrollingMotionEventListOfList:1:BasicArrayList[] lastMotionGestureInput:0:MotionGestureInput lastScrollingMotionGestureInput:0:MotionGestureInput BackgroundGroupInterface:16:Group TitleGroupInterface:16:Group Instruction1GroupInterface:16:Group Instruction2GroupInterface:16:Group Instruction1bGroupInterface:16:Group BackgroundGDGameLayerDestroyedList:17:BasicArrayList TitleGDGameLayerDestroyedList:17:BasicArrayList Instruction1GDGameLayerDestroyedList:17:BasicArrayList Instruction2GDGameLayerDestroyedList:17:BasicArrayList Instruction1bGDGameLayerDestroyedList:17:BasicArrayList layerManagerEventListener:18:LayerManagerEventListener
; jprim GD1SpecialAnimationGlobals highscoreSubmissionComplete inUseMotionEventListIndex processingMotionEventListIndex inUseScrollingMotionEventListIndex processingScrollingMotionEventListIndex
; jfref GD1SpecialAnimationGlobals logUtil:LogUtil commonStrings:CommonStrings stringUtil:StringUtil EMPTY_STRING:String nullUtil:NullUtil arrayUtil:ArrayUtil groupFactory:GroupFactory gameTickDisplayInfoSingleton:GameTickDisplayInfoSingleton smallIntegerSingletonFactory:SmallIntegerSingletonFactory pointFactory:PointFactory gdNodeUtil:GDNodeUtil touchMotionGestureFactory:TouchMotionGestureFactory PROCESS_RELEASE:String graphics:Graphics BackgroundGDGameLayerList:BasicArrayList BackgroundRemoveList:BasicArrayList BackgroundRectangleList:BasicArrayList TitleGDGameLayerList:BasicArrayList TitleRemoveList:BasicArrayList TitleRectangleList:BasicArrayList Instruction1GDGameLayerList:BasicArrayList Instruction1RemoveList:BasicArrayList Instruction1RectangleList:BasicArrayList Instruction2GDGameLayerList:BasicArrayList Instruction2RemoveList:BasicArrayList Instruction2RectangleList:BasicArrayList Instruction1bGDGameLayerList:BasicArrayList Instruction1bRemoveList:BasicArrayList Instruction1bRectangleList:BasicArrayList BackgroundGDInstanceGDGameLayerList:BasicArrayList TitleGDInstanceGDGameLayerList:BasicArrayList Instruction1GDInstanceGDGameLayerList:BasicArrayList Instruction2GDInstanceGDGameLayerList:BasicArrayList Instruction1bGDInstanceGDGameLayerList:BasicArrayList BackgroundCacheGDGameLayerList:BasicArrayList TitleCacheGDGameLayerList:BasicArrayList Instruction1CacheGDGameLayerList:BasicArrayList Instruction2CacheGDGameLayerList:BasicArrayList Instruction1bCacheGDGameLayerList:BasicArrayList BACKGROUND_OBJECT_NAME:String TITLE_OBJECT_NAME:String INSTRUCTION1_OBJECT_NAME:String INSTRUCTION2_OBJECT_NAME:String INSTRUCTION1B_OBJECT_NAME:String gdUtil:GDUtil gameGlobals:GDGameGlobals gdExtensionGDNodes:GDExtensionGDNodes SPRITE:String TEXTOBJECT__TEXT:String mouseButtonGDNode_22392:GDNode eventListenerInterfaceLastPoint:GDMotionGestureEventListener lastPointGDNode:GDNode motionEventListOfList:BasicArrayList[] scrollingMotionEventListOfList:BasicArrayList[] lastMotionGestureInput:MotionGestureInput lastScrollingMotionGestureInput:MotionGestureInput BackgroundGroupInterface:Group TitleGroupInterface:Group Instruction1GroupInterface:Group Instruction2GroupInterface:Group Instruction1bGroupInterface:Group BackgroundGDGameLayerDestroyedList:BasicArrayList TitleGDGameLayerDestroyedList:BasicArrayList Instruction1GDGameLayerDestroyedList:BasicArrayList Instruction2GDGameLayerDestroyedList:BasicArrayList Instruction1bGDGameLayerDestroyedList:BasicArrayList layerManagerEventListener:LayerManagerEventListener
section .data
g_GD1SpecialAnimationGlobals__sinit: dq 0
g_GD1SpecialAnimationGlobals__sv_instance: dq 0
section .text
f_GD1SpecialAnimationGlobals__sget_instance: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    call f_GD1SpecialAnimationGlobals__clinit ; jsig &gt;I
    push qword [g_GD1SpecialAnimationGlobals__sv_instance]
    call f_jr_rd ; jsig I&gt;I
    add rsp, 8
    jmp .ret
    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationGlobals__sset_instance: ; jsig I&gt;I
    push rbp
    mov rbp, rsp
    call f_GD1SpecialAnimationGlobals__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    jne .L0
    lea rax, [g_GD1SpecialAnimationGlobals__sv_instance]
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
f_GD1SpecialAnimationGlobals__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD1SpecialAnimationGlobals__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD1SpecialAnimationGlobals__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_GDSceneGlobals__clinit ; jsig &gt;I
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
    lea rax, [g_GD1SpecialAnimationGlobals__sv_instance]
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
; jstr f2ced99c135221a92525 15 112 114 111 99 101 115 115 82 101 108 101 97 115 101 100
; jstr 9d4b7d0a9176026045c6 10 66 97 99 107 103 114 111 117 110 100
; jstr 4279965857964a692f13 5 84 105 116 108 101
; jstr a5742ae001dc0bbd8779 12 73 110 115 116 114 117 99 116 105 111 110 49
; jstr 2bae062fb7423e79dc7a 12 73 110 115 116 114 117 99 116 105 111 110 50
; jstr 095cdba32be790c25a5b 13 73 110 115 116 114 117 99 116 105 111 110 49 98
f_GD1SpecialAnimationGlobals__initFields: ; jsig I&gt;I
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
    call f_LogUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_logUtil ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGlobals__uset_commonStrings ; jsig II&gt;I
    add rsp, 16
    push qword [rbp-8]
    call f_jr_st ; jsig I&gt;I
</xsl:text>
</xsl:template>

<xsl:template name="fragment15">
<xsl:text>    add rsp, 8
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
    call f_GD1SpecialAnimationGlobals__uset_stringUtil ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_stringUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_EMPTY_STRING ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_EMPTY_STRING ; jsig II&gt;I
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
    call f_NullUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_nullUtil ; jsig II&gt;I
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
    call f_ArrayUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_arrayUtil ; jsig II&gt;I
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
    call f_GroupFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_groupFactory ; jsig II&gt;I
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
    call f_GameTickDisplayInfoSingleton__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_gameTickDisplayInfoSingleton ; jsig II&gt;I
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
    call f_SmallIntegerSingletonFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_smallIntegerSingletonFactory ; jsig II&gt;I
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
    call f_PointFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_pointFactory ; jsig II&gt;I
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
    call f_GDNodeUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_gdNodeUtil ; jsig II&gt;I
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
    call f_TouchMotionGestureFactory__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_touchMotionGestureFactory ; jsig II&gt;I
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
    lea rax, [jlso_f2ced99c135221a92525]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationGlobals__uset_PROCESS_RELEASE ; jsig II&gt;I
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
    push 0
    call f_GD1SpecialAnimationGlobals__uset_highscoreSubmissionComplete ; jsig II&gt;I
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
    call f_Graphics__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_graphics ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_BackgroundGDGameLayerList ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_BackgroundRemoveList ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_BackgroundRectangleList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_TitleGDGameLayerList ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_TitleRemoveList ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_TitleRectangleList ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction1GDGameLayerList ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction1RemoveList ; jsig II&gt;I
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
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction1RectangleList ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction2GDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction2RemoveList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction2RectangleList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction1bGDGameLayerList ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction1bRemoveList ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction1bRectangleList ; jsig II&gt;I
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment16">
<xsl:text>    jmp .ret
.L30:
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_BackgroundGDInstanceGDGameLayerList ; jsig II&gt;I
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_TitleGDInstanceGDGameLayerList ; jsig II&gt;I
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction1GDInstanceGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction2GDInstanceGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction1bGDInstanceGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_BackgroundCacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_TitleCacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction1CacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction2CacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction1bCacheGDGameLayerList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_9d4b7d0a9176026045c6]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationGlobals__uset_BACKGROUND_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_4279965857964a692f13]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationGlobals__uset_TITLE_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_a5742ae001dc0bbd8779]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationGlobals__uset_INSTRUCTION1_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_2bae062fb7423e79dc7a]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationGlobals__uset_INSTRUCTION2_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    lea rax, [jlso_095cdba32be790c25a5b]
    shr rax, 3
    push rax
    call f_GD1SpecialAnimationGlobals__uset_INSTRUCTION1B_OBJECT_NAME ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GDUtil__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_gdUtil ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GDGameGlobals__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_gameGlobals ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GDExtensionGDNodes__s_getInstance_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__uset_gdExtensionGDNodes ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_SPRITE__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_SPRITE ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_gameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_TEXTOBJECT__TEXT__of_org_dallbinary_dgame_dcanvas_dGDGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_TEXTOBJECT__TEXT ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_gdNodeUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_GDNODE__of_org_dallbinary_dgame_dlayout_dGDNodeUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_mouseButtonGDNode_22392 ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    call f_GDMotionGestureEventListener__sget_NULL_GD_MOTION_GESTURE_EVENT_LISTENER ; jsig &gt;I
    push rax
</xsl:text>
</xsl:template>

<xsl:template name="fragment17">
<xsl:text>    call f_GD1SpecialAnimationGlobals__uset_eventListenerInterfaceLastPoint ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_gdNodeUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_GDNODE__of_org_dallbinary_dgame_dlayout_dGDNodeUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_lastPointGDNode ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD1SpecialAnimationGlobals__uset_inUseMotionEventListIndex ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD1SpecialAnimationGlobals__uset_processingMotionEventListIndex ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 2
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-16], rax
    push qword [rbp-16]
    push 0
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-16]
    push 1
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-16]
    push rax
    call f_GD1SpecialAnimationGlobals__uset_motionEventListOfList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD1SpecialAnimationGlobals__uset_inUseScrollingMotionEventListIndex ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 0
    call f_GD1SpecialAnimationGlobals__uset_processingScrollingMotionEventListIndex ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push 2
    call f_jr_newArrayR ; jsig I&gt;I
    add rsp, 8
    mov [rbp-16], rax
    push qword [rbp-16]
    push 0
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    push qword [rbp-16]
    push 1
    call f_BasicArrayListD__new_0 ; jsig &gt;I
    push rax
    call f_jr_elementSet ; jsig III&gt;I
    add rsp, 24
    mov rax, [rbp-16]
    push rax
    call f_GD1SpecialAnimationGlobals__uset_scrollingMotionEventListOfList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_touchMotionGestureFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NO_MOTION ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_lastMotionGestureInput ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_touchMotionGestureFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NO_MOTION ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_lastScrollingMotionGestureInput ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_BackgroundGDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_TitleGDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction1GDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction2GDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_nullUtil ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jgetf_NULL_OBJECT_ARRAY ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_BasicArrayList__new_1 ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction1bGDGameLayerDestroyedList ; jsig II&gt;I
    add rsp, 16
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
f_GD1SpecialAnimationGlobals__s_getInstanceOrCreate_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD1SpecialAnimationGlobals__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD1SpecialAnimationGlobals__sget_instance ; jsig &gt;I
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
    call f_GD1SpecialAnimationGlobals__new_0 ; jsig &gt;I
    push rax
    call f_GD1SpecialAnimationGlobals__sset_instance ; jsig I&gt;I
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
    call f_GD1SpecialAnimationGlobals__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD1SpecialAnimationGlobals ; jsig I&gt;I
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
f_GD1SpecialAnimationGlobals__s_getInstance_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    call f_GD1SpecialAnimationGlobals__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push qword [rbp-8]
    call f_GD1SpecialAnimationGlobals__sget_instance ; jsig &gt;I
    push rax
    call f_jcast_GD1SpecialAnimationGlobals ; jsig I&gt;I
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
f_GD1SpecialAnimationGlobals__m_reset_0: ; jsig I&gt;I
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
f_GD1SpecialAnimationGlobals__init_0: ; jsig I&gt;I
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
    call f_GDSceneGlobals__init_0 ; jsig I&gt;I
    add rsp, 8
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

<xsl:template name="fragment18">
<xsl:text>    add rsp, 16
    jmp .ret
.L1:
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__initFields ; jsig I&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_BACKGROUND_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD1SpecialAnimationGlobals__uset_BackgroundGroupInterface ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_TITLE_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD1SpecialAnimationGlobals__uset_TitleGroupInterface ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_INSTRUCTION1_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction1GroupInterface ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_INSTRUCTION2_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction2GroupInterface ; jsig II&gt;I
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
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_groupFactory ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_INSTRUCTION1B_OBJECT_NAME ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_getNextGroupByName_1__hS ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD1SpecialAnimationGlobals__uset_Instruction1bGroupInterface ; jsig II&gt;I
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
    call f_LayerManagerEventHandler__s_getInstance_0 ; jsig &gt;I
    mov [rbp-40], rax
    push qword [rbp-40]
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
    push qword [rbp+16]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__new_2 ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_GD1SpecialAnimationGlobals__uset_layerManagerEventListener ; jsig II&gt;I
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
    push qword [rbp-40]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals__uget_layerManagerEventListener ; jsig I&gt;I
    add rsp, 8
    push rax
    call f_jm_addListener_1__hO ; jsig II&gt;I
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
f_GD1SpecialAnimationGlobals__new_0: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD1SpecialAnimationGlobals__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1SpecialAnimationGlobals
    push jsize_GD1SpecialAnimationGlobals
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    call f_GD1SpecialAnimationGlobals__init_0 ; jsig I&gt;I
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
f_GD1SpecialAnimationGlobals__m_layerManagerEventListenerRemove_1__pO__xAllBinaryLayer: ; jsig II&gt;I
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
    call f_GD1SpecialAnimationGlobals__uget_BackgroundGDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L1
    push qword [rbp+24]
    call f_GD1SpecialAnimationGlobals__uget_BackgroundGDGameLayerDestroyedList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_remove_1__hO__xAllBinaryLayer ; jsig II&gt;I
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
    push qword [rbp+24]
    call f_GD1SpecialAnimationGlobals__uget_BackgroundCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_contains_1__hO__xAllBinaryLayer ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    sete al
    movzx eax, al
    push rax
    call f_jr_cond ; jsig II&gt;I
    add rsp, 16
    test rax, rax
    jz .L3
    push qword [rbp+24]
    call f_GD1SpecialAnimationGlobals__uget_BackgroundCacheGDGameLayerList ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-16]
    call f_jm_add_1__hO__xAllBinaryLayer ; jsig II&gt;I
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
.L7:
.L5:
    jmp .L8
.L1:
    cmp qword [g_jexc], 0
    je .L9
    push qword [rbp-8]
    push 0
    call f_jr_fretp ; jsig II&gt;I
    add rsp, 16
    jmp .ret
.L9:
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

; jclass GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener extends LayerManagerEventListener
; jfield GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener jouter gdGameGlobals
; jreflect GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener gdGameGlobals:18:GD1SpecialAnimationGlobals
; jfref GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener jouter:GD1SpecialAnimationGlobals gdGameGlobals:GD1SpecialAnimationGlobals
; jouter GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener GD1SpecialAnimationGlobals
section .data
g_GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__sinit: dq 0
section .text
f_GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__clinit: ; jsig &gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 8
    cmp qword [g_GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__sinit], 0
    jne .L1
    cmp qword [g_jexc], 0
    je .L0
.L1:
    xor eax, eax
    jmp .ret
.L0:
    mov qword [g_GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__sinit], 1
    cmp qword [g_jexc], 0
    je .L2
    xor eax, eax
    jmp .ret
.L2:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    call f_LayerManagerEventListener__clinit ; jsig &gt;I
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment19">
<xsl:text>    xor eax, eax
.ret:
    mov rsp, rbp
    pop rbp
    ret
f_GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__initFields: ; jsig I&gt;I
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
f_GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__init_2: ; jsig III&gt;I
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
    push qword [rbp+32]
    push qword [rbp+24]
    call f_GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__uset_jouter ; jsig II&gt;I
    add rsp, 16
    mov rax, [rbp+16]
    mov [rbp-16], rax
    push qword [rbp+32]
    call f_LayerManagerEventListener__init_0 ; jsig I&gt;I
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
    call f_GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__initFields ; jsig I&gt;I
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
    call f_GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__uset_gdGameGlobals ; jsig II&gt;I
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
f_GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__new_2: ; jsig II&gt;I
    push rbp
    mov rbp, rsp
    sub rsp, 16
    call f_GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__clinit ; jsig &gt;I
    cmp qword [g_jexc], 0
    je .L0
    xor eax, eax
    jmp .ret
.L0:
    call f_jr_enter ; jsig &gt;I
    mov [rbp-8], rax
    push jcid_GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener
    push jsize_GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener
    call f_jnew ; jsig II&gt;I
    add rsp, 16
    mov [rbp-16], rax
    push qword [rbp-16]
    push qword [rbp+24]
    push qword [rbp+16]
    call f_GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__init_2 ; jsig III&gt;I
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
f_GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__m_onDeleteLayerManagerEvent_1__pO__xLayerManagerEvent: ; jsig II&gt;I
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
    push qword [rbp-16]
    call f_jm_getLayerInterface_0 ; jsig I&gt;I
    add rsp, 8
    mov [rbp-24], rax
    push qword [rbp-24]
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
    push qword [rbp+24]
    call f_GD1SpecialAnimationGlobals_local0_LayoutSceneLayerManagerEventListener__uget_gdGameGlobals ; jsig I&gt;I
    add rsp, 8
    push rax
    push qword [rbp-24]
    call f_jm_layerManagerEventListenerRemove_1__hO__xAllBinaryLayer ; jsig II&gt;I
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

</xsl:text>
</xsl:template>
</xsl:stylesheet>
