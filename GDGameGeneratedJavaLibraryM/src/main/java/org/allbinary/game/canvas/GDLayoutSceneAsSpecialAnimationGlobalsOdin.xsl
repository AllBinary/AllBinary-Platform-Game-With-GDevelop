<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Font
// jimport javax.microedition.lcdui.Graphics
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.json.me.JSONTokener
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.animation.text.CustomTextAnimation
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.configuration.persistance.GDStructure
// jimport org.allbinary.game.identification.Group
// jimport org.allbinary.game.identification.GroupFactory
// jimport org.allbinary.game.input.GameInputProcessor
// jimport org.allbinary.game.input.InputFactory
// jimport org.allbinary.game.layer.behavior.DestroyOutsideBehavior
// jimport org.allbinary.game.layer.behavior.GDBehavior
// jimport org.allbinary.game.layer.SWTUtil
// jimport org.allbinary.game.layer.GDGameLayerStrings
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.special.GDConditionWithGroupActions
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layout.GDNodes
// jimport org.allbinary.game.layout.GDNodeUtil
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.observer.</xsl:text><xsl:value-of select="$name0"/><xsl:text>MotionGestureEventListener
// jimport org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
// jimport org.allbinary.layer.AllBinaryLayer
// jimport org.allbinary.layer.event.LayerManagerEvent
// jimport org.allbinary.layer.event.LayerManagerEventHandler
// jimport org.allbinary.layer.event.LayerManagerEventListener
// jimport org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.util.event.EventListenerInterface
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.media.audio.Sound
// jimport org.allbinary.time.GameTickTimeDelayHelper
// jimport org.allbinary.time.TimeDelayHelper
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDUtil

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals extends GDSceneGlobals
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals logUtil commonStrings stringUtil EMPTY_STRING nullUtil arrayUtil groupFactory gameTickDisplayInfoSingleton smallIntegerSingletonFactory pointFactory gdNodeUtil touchMotionGestureFactory PROCESS_RELEASE highscoreSubmissionComplete LandscapeBasesGDNode PortraitBasesGDNode graphics ENEMY_OBJECT_GROUPS_NAME </xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList </xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList </xsl:text><xsl:value-of select="$name1"/><xsl:text>GDConditionWithGroupActionsList </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList INVADER </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList SHIP </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name0"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name0"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList destroyOutsideBehavior </xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList INVADER1_OBJECT_NAME INVADER2_OBJECT_NAME INVADER3_OBJECT_NAME SHIP_OBJECT_NAME BACKGROUND_OBJECT_NAME BULLET_OBJECT_NAME LEFT_OBJECT_NAME RIGHT_OBJECT_NAME FIRE_OBJECT_NAME SCORETEXT_OBJECT_NAME SCORENUM_OBJECT_NAME </xsl:text><xsl:value-of select="$name13"/><xsl:text>_OBJECT_NAME BOMB_OBJECT_NAME COUNT_OBJECT_NAME BOMBTEXTNUM_OBJECT_NAME BASE_OBJECT_NAME gdUtil gameGlobals gdExtensionGDNodes SPRITE TEXTOBJECT__TEXT </xsl:text><xsl:value-of select="$name17"/><xsl:text> </xsl:text><xsl:value-of select="$name18"/><xsl:text> </xsl:text><xsl:value-of select="$name19"/><xsl:text> </xsl:text><xsl:value-of select="$name20"/><xsl:text> </xsl:text><xsl:value-of select="$name21"/><xsl:text> </xsl:text><xsl:value-of select="$name22"/><xsl:text> </xsl:text><xsl:value-of select="$name23"/><xsl:text> </xsl:text><xsl:value-of select="$name24"/><xsl:text> </xsl:text><xsl:value-of select="$name25"/><xsl:text> </xsl:text><xsl:value-of select="$name26"/><xsl:text> </xsl:text><xsl:value-of select="$name27"/><xsl:text> </xsl:text><xsl:value-of select="$name28"/><xsl:text> InvaderTimerTimeDelayHelper mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text> </xsl:text><xsl:value-of select="$name13"/><xsl:text>TimerTimeDelayHelper eventListenerInterfaceLastPoint lastPointGDNode inUseMotionEventListIndex processingMotionEventListIndex motionEventListOfList inUseScrollingMotionEventListIndex processingScrollingMotionEventListIndex scrollingMotionEventListOfList lastMotionGestureInput lastScrollingMotionGestureInput </xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerDestroyedList layerManagerEventListener
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sv_instance: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sget_instance :: proc() -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__clinit(); return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sv_instance; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sset_instance :: proc(v: i64) -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__clinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sv_instance = v; return v; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sinit = 1;
    GDSceneGlobals__clinit();
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_EMPTY_STRING(this, jgetf_EMPTY_STRING(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_stringUtil(this)));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_groupFactory(this, GroupFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_gdNodeUtil(this, GDNodeUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_touchMotionGestureFactory(this, TouchMotionGestureFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_PROCESS_RELEASE(this, jr_str("processReleased"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_highscoreSubmissionComplete(this, 0);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_LandscapeBasesGDNode(this, jgetf_NULL_GDNODE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_gdNodeUtil(this)));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_PortraitBasesGDNode(this, jgetf_NULL_GDNODE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_gdNodeUtil(this)));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_graphics(this, Graphics__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_ENEMY_OBJECT_GROUPS_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name1"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_ENEMY_OBJECT_GROUPS_NAME(this)));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDConditionWithGroupActionsList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_INVADER(this, jr_str("Invader"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_SHIP(this, jr_str("</xsl:text><xsl:value-of select="$name5"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name7"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name7"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name8"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name8"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name10"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name11"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name12"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name12"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name13"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name13"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name14"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name15"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name16"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name16"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name0"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name0"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDInstanceGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDInstanceGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDInstanceGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_destroyOutsideBehavior(this, DestroyOutsideBehavior__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name16"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_INVADER1_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name2"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_INVADER2_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name3"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_INVADER3_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name4"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_SHIP_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name5"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_BACKGROUND_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name6"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_BULLET_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name7"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_LEFT_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name8"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_RIGHT_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name9"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_FIRE_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name10"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_SCORETEXT_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name11"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_SCORENUM_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name12"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name13"/><xsl:text>_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name13"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_BOMB_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name14"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_COUNT_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name15"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_BOMBTEXTNUM_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name16"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_BASE_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name0"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_SPRITE(this, jgetf_SPRITE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_gameGlobals(this)));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_TEXTOBJECT__TEXT(this, jgetf_TEXTOBJECT__TEXT(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_gameGlobals(this)));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name17"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name29"/><xsl:text>);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name18"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name30"/><xsl:text>);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name19"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name31"/><xsl:text>);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name20"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name32"/><xsl:text>);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name21"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name33"/><xsl:text>);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name22"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name34"/><xsl:text>);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name23"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name35"/><xsl:text>);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name24"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name36"/><xsl:text>);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name25"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name37"/><xsl:text>);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name26"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name38"/><xsl:text>);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name27"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name39"/><xsl:text>);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name28"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name40"/><xsl:text>);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_InvaderTimerTimeDelayHelper(this, TimeDelayHelper__new_1(ji((jldiv(ji(1000 * jm_Variable_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_gdUtil(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name19"/><xsl:text>(this))), jm_GlobalVariable_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_gdUtil(this), jgetf_defaultDenominator(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_gameGlobals(this))))))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>(this, jgetf_NULL_GDNODE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_gdNodeUtil(this)));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name13"/><xsl:text>TimerTimeDelayHelper(this, TimeDelayHelper__new_1((ji(1000 * 15))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_eventListenerInterfaceLastPoint(this, GDMotionGestureEventListener__sget_NULL_GD_MOTION_GESTURE_EVENT_LISTENER());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_lastPointGDNode(this, jgetf_NULL_GDNODE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_gdNodeUtil(this)));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_inUseMotionEventListIndex(this, 0);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_processingMotionEventListIndex(this, 0);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_motionEventListOfList(this, jr_arrayOf([]i64{BasicArrayListD__new_0(), BasicArrayListD__new_0()}));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_inUseScrollingMotionEventListIndex(this, 0);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_processingScrollingMotionEventListIndex(this, 0);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_scrollingMotionEventListOfList(this, jr_arrayOf([]i64{BasicArrayListD__new_0(), BasicArrayListD__new_0()}));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_lastMotionGestureInput(this, jgetf_NO_MOTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_touchMotionGestureFactory(this)));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_lastScrollingMotionGestureInput(this, jgetf_NO_MOTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_touchMotionGestureFactory(this)));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstanceOrCreate_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__clinit();
        if jt(jb(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sset_instance(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__clinit();
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__m_reset_0 :: proc(this: i64) -&gt; i64 {
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name17"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name29"/><xsl:text>);
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name18"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name30"/><xsl:text>);
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name19"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name31"/><xsl:text>);
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name20"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name32"/><xsl:text>);
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name21"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name33"/><xsl:text>);
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name22"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name34"/><xsl:text>);
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name23"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name35"/><xsl:text>);
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name24"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name36"/><xsl:text>);
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name25"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name37"/><xsl:text>);
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name26"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name38"/><xsl:text>);
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name27"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name39"/><xsl:text>);
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name28"/><xsl:text>(this, </xsl:text><xsl:value-of select="$name40"/><xsl:text>);
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__init_0 :: proc(this: i64) -&gt; i64 {
    GDSceneGlobals__init_0(this);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__initFields(this);
        l_scale: i64 = jgetf_scale(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil__s_getInstance_0());
        if jexc != 0 { return 0; }
        l_scaleLayout: i64 = 1;
        l_scaleTouchButtons: i64 = jd(1.0);
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_INVADER1_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_INVADER2_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_INVADER3_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_SHIP_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_BACKGROUND_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_BULLET_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_LEFT_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_RIGHT_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_FIRE_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_SCORETEXT_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_SCORENUM_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name13"/><xsl:text>_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_BOMB_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_COUNT_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name16"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_BOMBTEXTNUM_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_BASE_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList(this));
        if jexc != 0 { return 0; }
        jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList(this));
        if jexc != 0 { return 0; }
        jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList(this));
        if jexc != 0 { return 0; }
        jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList(this));
        if jexc != 0 { return 0; }
        jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList(this));
        if jexc != 0 { return 0; }
        jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList(this));
        if jexc != 0 { return 0; }
        jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerListOfList(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList(this));
        if jexc != 0 { return 0; }
        jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerRemoveListOfList(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList(this));
        if jexc != 0 { return 0; }
        jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerListOfList(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList(this));
        if jexc != 0 { return 0; }
        l_layerManagerEventHandler: i64 = LayerManagerEventHandler__s_getInstance_0();
        if jexc != 0 { return 0; }
        // local class LayoutSceneLayerManagerEventListener
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_layerManagerEventListener(this, LayoutSceneLayerManagerEventListener__new_1(this));
        if jexc != 0 { return 0; }
        jm_addListener_1(l_layerManagerEventHandler, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_layerManagerEventListener(this));
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__m_layerManagerEventListenerRemove_1 :: proc(this: i64, p_layerInterface: i64) -&gt; i64 {
    l_layerInterface: i64 = p_layerInterface;
        if jt(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface)) {
            jm_remove_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface);
            if jexc != 0 { return 0; }
            if jt(jnot(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface))) {
                jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface);
                if jexc != 0 { return 0; }
            } else {
            }
        }
        if jt(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface)) {
            jm_remove_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface);
            if jexc != 0 { return 0; }
            if jt(jnot(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface))) {
                jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface);
                if jexc != 0 { return 0; }
            } else {
            }
        }
        if jt(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface)) {
            jm_remove_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface);
            if jexc != 0 { return 0; }
            if jt(jnot(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface))) {
                jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface);
                if jexc != 0 { return 0; }
            } else {
            }
        }
        if jt(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface)) {
            jm_remove_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface);
            if jexc != 0 { return 0; }
            if jt(jnot(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface))) {
                jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface);
                if jexc != 0 { return 0; }
            } else {
            }
        }
        if jt(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface)) {
            jm_remove_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface);
            if jexc != 0 { return 0; }
            if jt(jnot(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface))) {
                jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface);
                if jexc != 0 { return 0; }
            } else {
            }
        }
        if jt(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface)) {
            jm_remove_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface);
            if jexc != 0 { return 0; }
            if jt(jnot(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface))) {
                jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface);
                if jexc != 0 { return 0; }
            } else {
            }
        }
        if jt(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface)) {
            jm_remove_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface);
            if jexc != 0 { return 0; }
            if jt(jnot(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface))) {
                jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface);
                if jexc != 0 { return 0; }
            } else {
            }
        }
        if jt(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface)) {
            jm_remove_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface);
            if jexc != 0 { return 0; }
            if jt(jnot(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface))) {
                jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface);
                if jexc != 0 { return 0; }
            } else {
            }
        }
        if jt(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface)) {
            jm_remove_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface);
            if jexc != 0 { return 0; }
            if jt(jnot(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface))) {
                jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface);
                if jexc != 0 { return 0; }
            } else {
            }
        }
        if jt(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface)) {
            jm_remove_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface);
            if jexc != 0 { return 0; }
            if jt(jnot(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface))) {
                jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface);
                if jexc != 0 { return 0; }
            } else {
            }
        }
        if jt(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface)) {
            jm_remove_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface);
            if jexc != 0 { return 0; }
            if jt(jnot(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface))) {
                jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface);
                if jexc != 0 { return 0; }
            } else {
            }
        }
        if jt(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface)) {
            jm_remove_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface);
            if jexc != 0 { return 0; }
            if jt(jnot(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface))) {
                jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface);
                if jexc != 0 { return 0; }
            } else {
            }
        }
    return 0;
}

// jclass LayoutSceneLayerManagerEventListener extends LayerManagerEventListener
// jfield LayoutSceneLayerManagerEventListener gdGameGlobals
// jouter LayoutSceneLayerManagerEventListener GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
LayoutSceneLayerManagerEventListener__sinit: i64 = 0;
LayoutSceneLayerManagerEventListener__clinit :: proc() -&gt; i64 {
    if LayoutSceneLayerManagerEventListener__sinit != 0 { return 0; }
    LayoutSceneLayerManagerEventListener__sinit = 1;
    LayerManagerEventListener__clinit();
    return 0;
}
LayoutSceneLayerManagerEventListener__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
LayoutSceneLayerManagerEventListener__init_1 :: proc(this: i64, p_gdGameGlobals: i64) -&gt; i64 {
    l_gdGameGlobals: i64 = p_gdGameGlobals;
    LayerManagerEventListener__init_0(this);
    if jexc != 0 { return 0; }
    LayoutSceneLayerManagerEventListener__initFields(this);
                LayoutSceneLayerManagerEventListener__uset_gdGameGlobals(this, l_gdGameGlobals);
    return 0;
}
LayoutSceneLayerManagerEventListener__new_1 :: proc(p_gdGameGlobals: i64) -&gt; i64 {
    LayoutSceneLayerManagerEventListener__clinit();
    this := jnew(jcid_LayoutSceneLayerManagerEventListener, jsize_LayoutSceneLayerManagerEventListener);
    LayoutSceneLayerManagerEventListener__init_1(this, p_gdGameGlobals);
    if jexc != 0 { return 0; }
    return this;
}
LayoutSceneLayerManagerEventListener__m_onDeleteLayerManagerEvent_1 :: proc(this: i64, p_layerManagerEvent: i64) -&gt; i64 {
    l_layerManagerEvent: i64 = p_layerManagerEvent;
                l_layerInterface: i64 = jm_getLayerInterface_0(l_layerManagerEvent);
                if jexc != 0 { return 0; }
                jm_layerManagerEventListenerRemove_1(LayoutSceneLayerManagerEventListener__uget_gdGameGlobals(this), l_layerInterface);
                if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>/*
 *game
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Font
// jimport javax.microedition.lcdui.Graphics
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.json.me.JSONTokener
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.game.layout.GDConfig
// jimport org.allbinary.animation.text.CustomTextAnimation
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.configuration.persistance.GDStructure
// jimport org.allbinary.game.identification.Group
// jimport org.allbinary.game.identification.GroupFactory
// jimport org.allbinary.game.input.GameInputProcessor
// jimport org.allbinary.game.input.InputFactory
// jimport org.allbinary.game.layer.behavior.DestroyOutsideBehavior
// jimport org.allbinary.game.layer.behavior.GDBehavior
// jimport org.allbinary.game.layer.SWTUtil
// jimport org.allbinary.game.layer.GDGameLayerStrings
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.special.GDConditionWithGroupActions
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layout.GDNodes
// jimport org.allbinary.game.layout.GDNodeUtil
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
// jimport org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
// jimport org.allbinary.layer.AllBinaryLayer
// jimport org.allbinary.layer.event.LayerManagerEvent
// jimport org.allbinary.layer.event.LayerManagerEventHandler
// jimport org.allbinary.layer.event.LayerManagerEventListener
// jimport org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.util.event.EventListenerInterface
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.media.audio.Sound
// jimport org.allbinary.time.GameTickTimeDelayHelper
// jimport org.allbinary.time.TimeDelayHelper
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.logic.math.SmallIntegerSingletonFactory
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDUtil

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals extends GDSceneGlobals
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals logUtil commonStrings stringUtil EMPTY_STRING nullUtil arrayUtil groupFactory gameTickDisplayInfoSingleton smallIntegerSingletonFactory pointFactory gdNodeUtil touchMotionGestureFactory PROCESS_RELEASE highscoreSubmissionComplete graphics </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList </xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList </xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList </xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList </xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList BACKGROUND_OBJECT_NAME TITLE_OBJECT_NAME INSTRUCTION1_OBJECT_NAME INSTRUCTION2_OBJECT_NAME INSTRUCTION1B_OBJECT_NAME gdUtil gameGlobals gdExtensionGDNodes SPRITE TEXTOBJECT__TEXT mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text> eventListenerInterfaceLastPoint lastPointGDNode inUseMotionEventListIndex processingMotionEventListIndex motionEventListOfList inUseScrollingMotionEventListIndex processingScrollingMotionEventListIndex scrollingMotionEventListOfList lastMotionGestureInput lastScrollingMotionGestureInput </xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface </xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList </xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList layerManagerEventListener
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sv_instance: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sget_instance :: proc() -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__clinit(); return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sv_instance; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sset_instance :: proc(v: i64) -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__clinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sv_instance = v; return v; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sinit = 1;
    GDSceneGlobals__clinit();
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_commonStrings(this, CommonStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_EMPTY_STRING(this, jgetf_EMPTY_STRING(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_stringUtil(this)));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_groupFactory(this, GroupFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_gameTickDisplayInfoSingleton(this, GameTickDisplayInfoSingleton__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_smallIntegerSingletonFactory(this, SmallIntegerSingletonFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_gdNodeUtil(this, GDNodeUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_touchMotionGestureFactory(this, TouchMotionGestureFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_PROCESS_RELEASE(this, jr_str("processReleased"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_highscoreSubmissionComplete(this, 0);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_graphics(this, Graphics__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>RemoveList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>RectangleList(this, BasicArrayListD__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDInstanceGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_BACKGROUND_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name2"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_TITLE_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name3"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_INSTRUCTION1_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name4"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_INSTRUCTION2_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name5"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_INSTRUCTION1B_OBJECT_NAME(this, jr_str("</xsl:text><xsl:value-of select="$name6"/><xsl:text>"));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_SPRITE(this, jgetf_SPRITE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_gameGlobals(this)));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_TEXTOBJECT__TEXT(this, jgetf_TEXTOBJECT__TEXT(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_gameGlobals(this)));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>(this, jgetf_NULL_GDNODE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_gdNodeUtil(this)));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_eventListenerInterfaceLastPoint(this, GDMotionGestureEventListener__sget_NULL_GD_MOTION_GESTURE_EVENT_LISTENER());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_lastPointGDNode(this, jgetf_NULL_GDNODE(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_gdNodeUtil(this)));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_inUseMotionEventListIndex(this, 0);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_processingMotionEventListIndex(this, 0);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_motionEventListOfList(this, jr_arrayOf([]i64{BasicArrayListD__new_0(), BasicArrayListD__new_0()}));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_inUseScrollingMotionEventListIndex(this, 0);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_processingScrollingMotionEventListIndex(this, 0);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_scrollingMotionEventListOfList(this, jr_arrayOf([]i64{BasicArrayListD__new_0(), BasicArrayListD__new_0()}));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_lastMotionGestureInput(this, jgetf_NO_MOTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_touchMotionGestureFactory(this)));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_lastScrollingMotionGestureInput(this, jgetf_NO_MOTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_touchMotionGestureFactory(this)));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerDestroyedList(this, BasicArrayList__new_1(jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_nullUtil(this))));
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstanceOrCreate_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__clinit();
        if jt(jb(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sset_instance(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__new_0());
            if jexc != 0 { return 0; }
        }
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstance_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__clinit();
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__m_reset_0 :: proc(this: i64) -&gt; i64 {
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__init_0 :: proc(this: i64) -&gt; i64 {
    GDSceneGlobals__init_0(this);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__initFields(this);
        l_scale: i64 = jgetf_scale(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil__s_getInstance_0());
        if jexc != 0 { return 0; }
        l_scaleLayout: i64 = 1;
        l_scaleTouchButtons: i64 = jm_getGameScale_3(GDConfig__s_getInstance_0(), jd(1.0), jd(1.0), jd(1.0));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_BACKGROUND_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_TITLE_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_INSTRUCTION1_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_INSTRUCTION2_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GroupInterface(this, jm_getNextGroupByName_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_groupFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_INSTRUCTION1B_OBJECT_NAME(this)));
        if jexc != 0 { return 0; }
        l_layerManagerEventHandler: i64 = LayerManagerEventHandler__s_getInstance_0();
        if jexc != 0 { return 0; }
        // local class LayoutSceneLayerManagerEventListener
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uset_layerManagerEventListener(this, LayoutSceneLayerManagerEventListener__new_1(this));
        if jexc != 0 { return 0; }
        jm_addListener_1(l_layerManagerEventHandler, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_layerManagerEventListener(this));
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__m_layerManagerEventListenerRemove_1 :: proc(this: i64, p_layerInterface: i64) -&gt; i64 {
    l_layerInterface: i64 = p_layerInterface;
        if jt(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface)) {
            jm_remove_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerDestroyedList(this), l_layerInterface);
            if jexc != 0 { return 0; }
            if jt(jnot(jm_contains_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface))) {
                jm_add_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__uget_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList(this), l_layerInterface);
                if jexc != 0 { return 0; }
            } else {
            }
        }
    return 0;
}

// jclass LayoutSceneLayerManagerEventListener extends LayerManagerEventListener
// jfield LayoutSceneLayerManagerEventListener gdGameGlobals
// jouter LayoutSceneLayerManagerEventListener GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals
LayoutSceneLayerManagerEventListener__sinit: i64 = 0;
LayoutSceneLayerManagerEventListener__clinit :: proc() -&gt; i64 {
    if LayoutSceneLayerManagerEventListener__sinit != 0 { return 0; }
    LayoutSceneLayerManagerEventListener__sinit = 1;
    LayerManagerEventListener__clinit();
    return 0;
}
LayoutSceneLayerManagerEventListener__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
LayoutSceneLayerManagerEventListener__init_1 :: proc(this: i64, p_gdGameGlobals: i64) -&gt; i64 {
    l_gdGameGlobals: i64 = p_gdGameGlobals;
    LayerManagerEventListener__init_0(this);
    if jexc != 0 { return 0; }
    LayoutSceneLayerManagerEventListener__initFields(this);
                LayoutSceneLayerManagerEventListener__uset_gdGameGlobals(this, l_gdGameGlobals);
    return 0;
}
LayoutSceneLayerManagerEventListener__new_1 :: proc(p_gdGameGlobals: i64) -&gt; i64 {
    LayoutSceneLayerManagerEventListener__clinit();
    this := jnew(jcid_LayoutSceneLayerManagerEventListener, jsize_LayoutSceneLayerManagerEventListener);
    LayoutSceneLayerManagerEventListener__init_1(this, p_gdGameGlobals);
    if jexc != 0 { return 0; }
    return this;
}
LayoutSceneLayerManagerEventListener__m_onDeleteLayerManagerEvent_1 :: proc(this: i64, p_layerManagerEvent: i64) -&gt; i64 {
    l_layerManagerEvent: i64 = p_layerManagerEvent;
                l_layerInterface: i64 = jm_getLayerInterface_0(l_layerManagerEvent);
                if jexc != 0 { return 0; }
                jm_layerManagerEventListenerRemove_1(LayoutSceneLayerManagerEventListener__uget_gdGameGlobals(this), l_layerInterface);
                if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objects[16]/name"/>
<xsl:variable name="name1" select="$scene/objectsGroups[1]/name"/>
<xsl:variable name="name2" select="$scene/objects[1]/name"/>
<xsl:variable name="name3" select="$scene/objects[2]/name"/>
<xsl:variable name="name4" select="$scene/objects[3]/name"/>
<xsl:variable name="name5" select="$scene/objects[4]/name"/>
<xsl:variable name="name6" select="$scene/objects[5]/name"/>
<xsl:variable name="name7" select="$scene/objects[6]/name"/>
<xsl:variable name="name8" select="$scene/objects[7]/name"/>
<xsl:variable name="name9" select="$scene/objects[8]/name"/>
<xsl:variable name="name10" select="$scene/objects[9]/name"/>
<xsl:variable name="name11" select="$scene/objects[10]/name"/>
<xsl:variable name="name12" select="$scene/objects[11]/name"/>
<xsl:variable name="name13" select="$scene/objects[12]/name"/>
<xsl:variable name="name14" select="$scene/objects[13]/name"/>
<xsl:variable name="name15" select="$scene/objects[14]/name"/>
<xsl:variable name="name16" select="$scene/objects[15]/name"/>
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
<xsl:variable name="name29" select="$scene/variables[1]/value"/>
<xsl:variable name="name30" select="$scene/variables[2]/value"/>
<xsl:variable name="name31" select="$scene/variables[3]/value"/>
<xsl:variable name="name32" select="$scene/variables[4]/value"/>
<xsl:variable name="name33" select="$scene/variables[5]/value"/>
<xsl:variable name="name34" select="$scene/variables[6]/value"/>
<xsl:variable name="name35" select="$scene/variables[7]/value"/>
<xsl:variable name="name36" select="$scene/variables[8]/value"/>
<xsl:variable name="name37" select="$scene/variables[9]/value"/>
<xsl:variable name="name38" select="$scene/variables[10]/value"/>
<xsl:variable name="name39" select="$scene/variables[11]/value"/>
<xsl:variable name="name40" select="$scene/variables[12]/value"/>
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
