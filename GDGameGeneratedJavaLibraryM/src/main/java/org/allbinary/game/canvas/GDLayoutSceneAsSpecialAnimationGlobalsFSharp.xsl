<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *game
 *)

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals =
    inherit GDSceneGlobals
    [&lt;DefaultValue(false)&gt;] val mutable logUtil : LogUtil
    [&lt;DefaultValue(false)&gt;] val mutable commonStrings : CommonStrings
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable EMPTY_STRING : string
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable groupFactory : GroupFactory
    [&lt;DefaultValue(false)&gt;] val mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton
    [&lt;DefaultValue(false)&gt;] val mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable gdNodeUtil : GDNodeUtil
    [&lt;DefaultValue(false)&gt;] val mutable touchMotionGestureFactory : TouchMotionGestureFactory
    [&lt;DefaultValue(false)&gt;] val mutable PROCESS_RELEASE : string
    [&lt;DefaultValue(false)&gt;] val mutable highscoreSubmissionComplete : bool
    [&lt;DefaultValue(false)&gt;] val mutable LandscapeBasesGDNode : GDNode
    [&lt;DefaultValue(false)&gt;] val mutable PortraitBasesGDNode : GDNode
    [&lt;DefaultValue(false)&gt;] val mutable graphics : Graphics
    [&lt;DefaultValue(false)&gt;] val mutable ENEMY_OBJECT_GROUPS_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerListOfList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerRemoveListOfList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerListOfList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDConditionWithGroupActionsList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable INVADER : string
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable SHIP : string
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable destroyOutsideBehavior : GDBehavior
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable INVADER1_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INVADER2_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INVADER3_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable SHIP_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BACKGROUND_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BULLET_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable LEFT_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable RIGHT_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable FIRE_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable SCORETEXT_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable SCORENUM_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name12"/><xsl:text>_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BOMB_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable COUNT_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BOMBTEXTNUM_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable BASE_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable SPRITE : string
    [&lt;DefaultValue(false)&gt;] val mutable TEXTOBJECT__TEXT : string
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name17"/><xsl:text> : int
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name18"/><xsl:text> : int
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name19"/><xsl:text> : int
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name20"/><xsl:text> : int
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name21"/><xsl:text> : int
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name22"/><xsl:text> : int
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name23"/><xsl:text> : int
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name24"/><xsl:text> : int64
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name25"/><xsl:text> : int
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name26"/><xsl:text> : int
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name27"/><xsl:text> : int
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name28"/><xsl:text> : int
    [&lt;DefaultValue(false)&gt;] val mutable InvaderTimerTimeDelayHelper : TimeDelayHelper
    [&lt;DefaultValue(false)&gt;] val mutable mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> : GDNode
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name12"/><xsl:text>TimerTimeDelayHelper : TimeDelayHelper
    [&lt;DefaultValue(false)&gt;] val mutable eventListenerInterfaceLastPoint : GDMotionGestureEventListener
    [&lt;DefaultValue(false)&gt;] val mutable lastPointGDNode : GDNode
    [&lt;DefaultValue(false)&gt;] val mutable inUseMotionEventListIndex : int
    [&lt;DefaultValue(false)&gt;] val mutable processingMotionEventListIndex : int
    [&lt;DefaultValue(false)&gt;] val mutable motionEventListOfList : BasicArrayList[]
    [&lt;DefaultValue(false)&gt;] val mutable inUseScrollingMotionEventListIndex : int
    [&lt;DefaultValue(false)&gt;] val mutable processingScrollingMotionEventListIndex : int
    [&lt;DefaultValue(false)&gt;] val mutable scrollingMotionEventListOfList : BasicArrayList[]
    [&lt;DefaultValue(false)&gt;] val mutable lastMotionGestureInput : MotionGestureInput
    [&lt;DefaultValue(false)&gt;] val mutable lastScrollingMotionGestureInput : MotionGestureInput
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable layerManagerEventListener : LayerManagerEventListener
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.jcell_instance) and set (jvalue: obj) = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.jclinitDone then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals() : unit =
        this.logUtil &lt;- LogUtil.getInstance()
        this.commonStrings &lt;- CommonStrings.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.EMPTY_STRING &lt;- this.stringUtil.EMPTY_STRING
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.groupFactory &lt;- GroupFactory.getInstance()
        this.gameTickDisplayInfoSingleton &lt;- GameTickDisplayInfoSingleton.getInstance()
        this.smallIntegerSingletonFactory &lt;- SmallIntegerSingletonFactory.getInstance()
        this.pointFactory &lt;- PointFactory.getInstance()
        this.gdNodeUtil &lt;- GDNodeUtil.getInstance()
        this.touchMotionGestureFactory &lt;- TouchMotionGestureFactory.getInstance()
        this.PROCESS_RELEASE &lt;- "processReleased"
        this.highscoreSubmissionComplete &lt;- false
        this.LandscapeBasesGDNode &lt;- this.gdNodeUtil.NULL_GDNODE
        this.PortraitBasesGDNode &lt;- this.gdNodeUtil.NULL_GDNODE
        this.graphics &lt;- (new Graphics())
        this.ENEMY_OBJECT_GROUPS_NAME &lt;- "</xsl:text><xsl:value-of select="$name0"/><xsl:text>"
        this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.ENEMY_OBJECT_GROUPS_NAME)
        this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerListOfList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerRemoveListOfList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerListOfList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDConditionWithGroupActionsList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.INVADER &lt;- "Invader"
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.SHIP &lt;- "</xsl:text><xsl:value-of select="$name4"/><xsl:text>"
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.destroyOutsideBehavior &lt;- (new DestroyOutsideBehavior())
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.INVADER1_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name1"/><xsl:text>"
        this.INVADER2_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name2"/><xsl:text>"
        this.INVADER3_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name3"/><xsl:text>"
        this.SHIP_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name4"/><xsl:text>"
        this.BACKGROUND_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name5"/><xsl:text>"
        this.BULLET_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name6"/><xsl:text>"
        this.LEFT_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name7"/><xsl:text>"
        this.RIGHT_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name8"/><xsl:text>"
        this.FIRE_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name9"/><xsl:text>"
        this.SCORETEXT_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name10"/><xsl:text>"
        this.SCORENUM_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name11"/><xsl:text>"
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name12"/><xsl:text>"
        this.BOMB_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name13"/><xsl:text>"
        this.COUNT_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name14"/><xsl:text>"
        this.BOMBTEXTNUM_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name15"/><xsl:text>"
        this.BASE_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name16"/><xsl:text>"
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.SPRITE &lt;- this.gameGlobals.SPRITE
        this.TEXTOBJECT__TEXT &lt;- this.gameGlobals.TEXTOBJECT__TEXT
        this.</xsl:text><xsl:value-of select="$name17"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name18"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name19"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name20"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name21"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name22"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name23"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name24"/><xsl:text> &lt;- 0L
        this.</xsl:text><xsl:value-of select="$name25"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name26"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name27"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name28"/><xsl:text> &lt;- 0
        this.InvaderTimerTimeDelayHelper &lt;- (new TimeDelayHelper(int (((1000 * this.gdUtil.Variable(this.</xsl:text><xsl:value-of select="$name19"/><xsl:text>)) / this.gdUtil.GlobalVariable(this.gameGlobals.defaultDenominator)))))
        this.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> &lt;- this.gdNodeUtil.NULL_GDNODE
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>TimerTimeDelayHelper &lt;- (new TimeDelayHelper((1000 * 15)))
        this.eventListenerInterfaceLastPoint &lt;- GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER
        this.lastPointGDNode &lt;- this.gdNodeUtil.NULL_GDNODE
        this.inUseMotionEventListIndex &lt;- 0
        this.processingMotionEventListIndex &lt;- 0
        this.motionEventListOfList &lt;- ([| (new BasicArrayListD()); (new BasicArrayListD()) |] : BasicArrayList[])
        this.inUseScrollingMotionEventListIndex &lt;- 0
        this.processingScrollingMotionEventListIndex &lt;- 0
        this.scrollingMotionEventListOfList &lt;- ([| (new BasicArrayListD()); (new BasicArrayListD()) |] : BasicArrayList[])
        this.lastMotionGestureInput &lt;- this.touchMotionGestureFactory.NO_MOTION
        this.lastScrollingMotionGestureInput &lt;- this.touchMotionGestureFactory.NO_MOTION
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        ()
    
    static member getInstanceOrCreate() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals =
        if (JR.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals())
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    
    static member getInstance() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals =
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    
    abstract reset : unit -&gt; unit
    default this.reset() : unit =
        this.</xsl:text><xsl:value-of select="$name17"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name18"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name19"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name20"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name21"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name22"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name23"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name24"/><xsl:text> &lt;- 0L
        this.</xsl:text><xsl:value-of select="$name25"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name26"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name27"/><xsl:text> &lt;- 0
        this.</xsl:text><xsl:value-of select="$name28"/><xsl:text> &lt;- 0
    
    new () as this =
        { inherit GDSceneGlobals() }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals()
            this.jctor1()
    member this.jctor1() : unit =
        let mutable scale : float32 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        let mutable scaleLayout : int = 1
        let mutable scaleTouchButtons : float32 = 1.0f
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.INVADER1_OBJECT_NAME)
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.INVADER2_OBJECT_NAME)
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.INVADER3_OBJECT_NAME)
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.SHIP_OBJECT_NAME)
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.BACKGROUND_OBJECT_NAME)
        this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.BULLET_OBJECT_NAME)
        this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.LEFT_OBJECT_NAME)
        this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.RIGHT_OBJECT_NAME)
        this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.FIRE_OBJECT_NAME)
        this.</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.SCORETEXT_OBJECT_NAME)
        this.</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.SCORENUM_OBJECT_NAME)
        this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>_OBJECT_NAME)
        this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.BOMB_OBJECT_NAME)
        this.</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.COUNT_OBJECT_NAME)
        this.</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.BOMBTEXTNUM_OBJECT_NAME)
        this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.BASE_OBJECT_NAME)
        ignore (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerListOfList.add(this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList))
        ignore (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerRemoveListOfList.add(this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList))
        ignore (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerListOfList.add(this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList))
        ignore (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerListOfList.add(this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList))
        ignore (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerRemoveListOfList.add(this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList))
        ignore (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerListOfList.add(this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList))
        ignore (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerListOfList.add(this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList))
        ignore (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerRemoveListOfList.add(this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList))
        ignore (this.</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerListOfList.add(this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList))
        let mutable layerManagerEventHandler : LayerManagerEventHandler = LayerManagerEventHandler.getInstance()
        () (* Java local class LayoutSceneLayerManagerEventListener is not converted *)
        this.layerManagerEventListener &lt;- (new LayoutSceneLayerManagerEventListener(this))
        layerManagerEventHandler.addListener(this.layerManagerEventListener)
        ()
    
    abstract layerManagerEventListenerRemove : layerInterface: AllBinaryLayer -&gt; unit
    default this.layerManagerEventListenerRemove(layerInterface: AllBinaryLayer) : unit =
        if this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface) then
            ignore (this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface))
            if not (this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) then
                ignore (this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList.add(layerInterface))
            else
                ()
        if this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface) then
            ignore (this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface))
            if not (this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) then
                ignore (this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList.add(layerInterface))
            else
                ()
        if this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface) then
            ignore (this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface))
            if not (this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) then
                ignore (this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList.add(layerInterface))
            else
                ()
        if this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface) then
            ignore (this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface))
            if not (this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) then
                ignore (this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList.add(layerInterface))
            else
                ()
        if this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface) then
            ignore (this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface))
            if not (this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) then
                ignore (this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList.add(layerInterface))
            else
                ()
        if this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface) then
            ignore (this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface))
            if not (this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) then
                ignore (this.</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList.add(layerInterface))
            else
                ()
        if this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface) then
            ignore (this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface))
            if not (this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) then
                ignore (this.</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList.add(layerInterface))
            else
                ()
        if this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface) then
            ignore (this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface))
            if not (this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) then
                ignore (this.</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList.add(layerInterface))
            else
                ()
        if this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface) then
            ignore (this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface))
            if not (this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) then
                ignore (this.</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList.add(layerInterface))
            else
                ()
        if this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface) then
            ignore (this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface))
            if not (this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) then
                ignore (this.</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList.add(layerInterface))
            else
                ()
        if this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface) then
            ignore (this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface))
            if not (this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) then
                ignore (this.</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList.add(layerInterface))
            else
                ()
        if this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface) then
            ignore (this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface))
            if not (this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) then
                ignore (this.</xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList.add(layerInterface))
            else
                ()


[&lt;AllowNullLiteral&gt;]
type LayoutSceneLayerManagerEventListener =
    inherit LayerManagerEventListener
    [&lt;DefaultValue(false)&gt;] val mutable gdGameGlobals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not LayoutSceneLayerManagerEventListener.jclinitDone then
            LayoutSceneLayerManagerEventListener.jclinitDone &lt;- true
            LayoutSceneLayerManagerEventListener.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (gdGameGlobals: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals) as this =
        { inherit LayerManagerEventListener() }
        then
            this.jctor1(gdGameGlobals)
    member this.jctor1(gdGameGlobals: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals) : unit =
        this.gdGameGlobals &lt;- gdGameGlobals
        ()
    
    override this.onDeleteLayerManagerEvent(layerManagerEvent: LayerManagerEvent) : unit =
        let mutable layerInterface : AllBinaryLayer = layerManagerEvent.getLayerInterface()
        this.gdGameGlobals.layerManagerEventListenerRemove(layerInterface)
        ()


</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>namespace rec AllBinary

// Generated Code Do Not Modify
(*
 *game
 *)

[&lt;AllowNullLiteral&gt;]
type GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals =
    inherit GDSceneGlobals
    [&lt;DefaultValue(false)&gt;] val mutable logUtil : LogUtil
    [&lt;DefaultValue(false)&gt;] val mutable commonStrings : CommonStrings
    [&lt;DefaultValue(false)&gt;] val mutable stringUtil : StringUtil
    [&lt;DefaultValue(false)&gt;] val mutable EMPTY_STRING : string
    [&lt;DefaultValue(false)&gt;] val mutable nullUtil : NullUtil
    [&lt;DefaultValue(false)&gt;] val mutable arrayUtil : ArrayUtil
    [&lt;DefaultValue(false)&gt;] val mutable groupFactory : GroupFactory
    [&lt;DefaultValue(false)&gt;] val mutable gameTickDisplayInfoSingleton : GameTickDisplayInfoSingleton
    [&lt;DefaultValue(false)&gt;] val mutable smallIntegerSingletonFactory : SmallIntegerSingletonFactory
    [&lt;DefaultValue(false)&gt;] val mutable pointFactory : PointFactory
    [&lt;DefaultValue(false)&gt;] val mutable gdNodeUtil : GDNodeUtil
    [&lt;DefaultValue(false)&gt;] val mutable touchMotionGestureFactory : TouchMotionGestureFactory
    [&lt;DefaultValue(false)&gt;] val mutable PROCESS_RELEASE : string
    [&lt;DefaultValue(false)&gt;] val mutable highscoreSubmissionComplete : bool
    [&lt;DefaultValue(false)&gt;] val mutable graphics : Graphics
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable BACKGROUND_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable TITLE_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INSTRUCTION1_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INSTRUCTION2_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable INSTRUCTION1B_OBJECT_NAME : string
    [&lt;DefaultValue(false)&gt;] val mutable gdUtil : GDUtil
    [&lt;DefaultValue(false)&gt;] val mutable gameGlobals : GDGameGlobals
    [&lt;DefaultValue(false)&gt;] val mutable gdExtensionGDNodes : GDExtensionGDNodes
    [&lt;DefaultValue(false)&gt;] val mutable SPRITE : string
    [&lt;DefaultValue(false)&gt;] val mutable TEXTOBJECT__TEXT : string
    [&lt;DefaultValue(false)&gt;] val mutable mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> : GDNode
    [&lt;DefaultValue(false)&gt;] val mutable eventListenerInterfaceLastPoint : GDMotionGestureEventListener
    [&lt;DefaultValue(false)&gt;] val mutable lastPointGDNode : GDNode
    [&lt;DefaultValue(false)&gt;] val mutable inUseMotionEventListIndex : int
    [&lt;DefaultValue(false)&gt;] val mutable processingMotionEventListIndex : int
    [&lt;DefaultValue(false)&gt;] val mutable motionEventListOfList : BasicArrayList[]
    [&lt;DefaultValue(false)&gt;] val mutable inUseScrollingMotionEventListIndex : int
    [&lt;DefaultValue(false)&gt;] val mutable processingScrollingMotionEventListIndex : int
    [&lt;DefaultValue(false)&gt;] val mutable scrollingMotionEventListOfList : BasicArrayList[]
    [&lt;DefaultValue(false)&gt;] val mutable lastMotionGestureInput : MotionGestureInput
    [&lt;DefaultValue(false)&gt;] val mutable lastScrollingMotionGestureInput : MotionGestureInput
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface : Group
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList : BasicArrayList
    [&lt;DefaultValue(false)&gt;] val mutable layerManagerEventListener : LayerManagerEventListener
    [&lt;DefaultValue(false)&gt;] static val mutable private jcell_instance : obj
    static member instance with get() : obj = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.jcell_instance) and set (jvalue: obj) = (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.jclinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.jcell_instance &lt;- jvalue)
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.jclinitDone then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.jclinitDone &lt;- true
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.jclinitBody()
    static member private jclinitBody() : unit =
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.jcell_instance &lt;- NullUtil.getInstance().NULL_OBJECT
        ()
    member this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals() : unit =
        this.logUtil &lt;- LogUtil.getInstance()
        this.commonStrings &lt;- CommonStrings.getInstance()
        this.stringUtil &lt;- StringUtil.getInstance()
        this.EMPTY_STRING &lt;- this.stringUtil.EMPTY_STRING
        this.nullUtil &lt;- NullUtil.getInstance()
        this.arrayUtil &lt;- ArrayUtil.getInstance()
        this.groupFactory &lt;- GroupFactory.getInstance()
        this.gameTickDisplayInfoSingleton &lt;- GameTickDisplayInfoSingleton.getInstance()
        this.smallIntegerSingletonFactory &lt;- SmallIntegerSingletonFactory.getInstance()
        this.pointFactory &lt;- PointFactory.getInstance()
        this.gdNodeUtil &lt;- GDNodeUtil.getInstance()
        this.touchMotionGestureFactory &lt;- TouchMotionGestureFactory.getInstance()
        this.PROCESS_RELEASE &lt;- "processReleased"
        this.highscoreSubmissionComplete &lt;- false
        this.graphics &lt;- (new Graphics())
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList &lt;- (new BasicArrayListD())
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.BACKGROUND_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name1"/><xsl:text>"
        this.TITLE_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name2"/><xsl:text>"
        this.INSTRUCTION1_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name3"/><xsl:text>"
        this.INSTRUCTION2_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name4"/><xsl:text>"
        this.INSTRUCTION1B_OBJECT_NAME &lt;- "</xsl:text><xsl:value-of select="$name5"/><xsl:text>"
        this.gdUtil &lt;- GDUtil.getInstance()
        this.gameGlobals &lt;- GDGameGlobals.getInstance()
        this.gdExtensionGDNodes &lt;- GDExtensionGDNodes.getInstance()
        this.SPRITE &lt;- this.gameGlobals.SPRITE
        this.TEXTOBJECT__TEXT &lt;- this.gameGlobals.TEXTOBJECT__TEXT
        this.mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> &lt;- this.gdNodeUtil.NULL_GDNODE
        this.eventListenerInterfaceLastPoint &lt;- GDMotionGestureEventListener.NULL_GD_MOTION_GESTURE_EVENT_LISTENER
        this.lastPointGDNode &lt;- this.gdNodeUtil.NULL_GDNODE
        this.inUseMotionEventListIndex &lt;- 0
        this.processingMotionEventListIndex &lt;- 0
        this.motionEventListOfList &lt;- ([| (new BasicArrayListD()); (new BasicArrayListD()) |] : BasicArrayList[])
        this.inUseScrollingMotionEventListIndex &lt;- 0
        this.processingScrollingMotionEventListIndex &lt;- 0
        this.scrollingMotionEventListOfList &lt;- ([| (new BasicArrayListD()); (new BasicArrayListD()) |] : BasicArrayList[])
        this.lastMotionGestureInput &lt;- this.touchMotionGestureFactory.NO_MOTION
        this.lastScrollingMotionGestureInput &lt;- this.touchMotionGestureFactory.NO_MOTION
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList &lt;- (new BasicArrayList(this.nullUtil.NULL_OBJECT_ARRAY))
        ()
    
    static member getInstanceOrCreate() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals =
        if (JR.same(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance, NullUtil.getInstance().NULL_OBJECT)) then
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance &lt;- (new GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals())
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    
    static member getInstance() : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals =
        (box (GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals.instance) :?&gt; GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals)
    
    abstract reset : unit -&gt; unit
    default this.reset() : unit =
        ()
    
    new () as this =
        { inherit GDSceneGlobals() }
        then
            this.jfields_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals()
            this.jctor1()
    member this.jctor1() : unit =
        let mutable scale : float32 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil.getInstance().scale
        let mutable scaleLayout : int = 1
        let mutable scaleTouchButtons : float32 = GDConfig.getInstance().getGameScale(1.0f, 1.0f, 1.0f)
        this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.BACKGROUND_OBJECT_NAME)
        this.</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.TITLE_OBJECT_NAME)
        this.</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.INSTRUCTION1_OBJECT_NAME)
        this.</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.INSTRUCTION2_OBJECT_NAME)
        this.</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface &lt;- this.groupFactory.getNextGroupByName(this.INSTRUCTION1B_OBJECT_NAME)
        let mutable layerManagerEventHandler : LayerManagerEventHandler = LayerManagerEventHandler.getInstance()
        () (* Java local class LayoutSceneLayerManagerEventListener is not converted *)
        this.layerManagerEventListener &lt;- (new LayoutSceneLayerManagerEventListener(this))
        layerManagerEventHandler.addListener(this.layerManagerEventListener)
        ()
    
    abstract layerManagerEventListenerRemove : layerInterface: AllBinaryLayer -&gt; unit
    default this.layerManagerEventListenerRemove(layerInterface: AllBinaryLayer) : unit =
        if this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList.contains(layerInterface) then
            ignore (this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerDestroyedList.remove(layerInterface))
            if not (this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList.contains(layerInterface)) then
                ignore (this.</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList.add(layerInterface))
            else
                ()


[&lt;AllowNullLiteral&gt;]
type LayoutSceneLayerManagerEventListener =
    inherit LayerManagerEventListener
    [&lt;DefaultValue(false)&gt;] val mutable gdGameGlobals : GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
    [&lt;DefaultValue(false)&gt;] static val mutable private jclinitDone : bool
    static member jclinit() : unit =
        if not LayoutSceneLayerManagerEventListener.jclinitDone then
            LayoutSceneLayerManagerEventListener.jclinitDone &lt;- true
            LayoutSceneLayerManagerEventListener.jclinitBody()
    static member private jclinitBody() : unit =
        ()
    
    new (gdGameGlobals: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals) as this =
        { inherit LayerManagerEventListener() }
        then
            this.jctor1(gdGameGlobals)
    member this.jctor1(gdGameGlobals: GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals) : unit =
        this.gdGameGlobals &lt;- gdGameGlobals
        ()
    
    override this.onDeleteLayerManagerEvent(layerManagerEvent: LayerManagerEvent) : unit =
        let mutable layerInterface : AllBinaryLayer = layerManagerEvent.getLayerInterface()
        this.gdGameGlobals.layerManagerEventListenerRemove(layerInterface)
        ()


</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name1" select="$scene/objects[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[2]/name"/>
<xsl:variable name="name3" select="$scene/objects[3]/name"/>
<xsl:variable name="name4" select="$scene/objects[4]/name"/>
<xsl:variable name="name5" select="$scene/objects[5]/name"/>
<xsl:variable name="name6" select="$scene/objects[6]/name"/>
<xsl:variable name="name7" select="$scene/objects[7]/name"/>
<xsl:variable name="name8" select="$scene/objects[8]/name"/>
<xsl:variable name="name9" select="$scene/objects[9]/name"/>
<xsl:variable name="name10" select="$scene/objects[10]/name"/>
<xsl:variable name="name11" select="$scene/objects[11]/name"/>
<xsl:variable name="name12" select="$scene/objects[12]/name"/>
<xsl:variable name="name13" select="$scene/objects[13]/name"/>
<xsl:variable name="name14" select="$scene/objects[14]/name"/>
<xsl:variable name="name15" select="$scene/objects[15]/name"/>
<xsl:variable name="name16" select="$scene/objects[16]/name"/>
<xsl:variable name="name17" select="$scene/variables[1]/name"/>
<xsl:variable name="name18" select="$scene/variables[2]/name"/>
<xsl:variable name="name19" select="$scene/variables[3]/name"/>
<xsl:variable name="name20" select="$scene/variables[4]/name"/>
<xsl:variable name="name21" select="$scene/variables[5]/name"/>
<xsl:variable name="name22" select="$scene/variables[6]/name"/>
<xsl:variable name="name23" select="$scene/variables[7]/name"/>
<xsl:variable name="name24" select="$scene/variables[8]/name"/>
<xsl:variable name="name25" select="$scene/variables[9]/name"/>
<xsl:variable name="name26" select="$scene/variables[10]/name"/>
<xsl:variable name="name27" select="$scene/variables[11]/name"/>
<xsl:variable name="name28" select="$scene/variables[12]/name"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
