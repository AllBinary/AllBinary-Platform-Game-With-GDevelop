<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:output method="text"/>
<xsl:param name="GD_CURRENT_INDEX" select="0"/>
<xsl:variable name="index" select="number($GD_CURRENT_INDEX)"/>
<xsl:variable name="scene" select="/game/layouts[position() = $index + 1]"/>
<xsl:variable name="nodes" select="//externalEvents | //externalLayouts | //events | //conditions | //subInstructions | //whileConditions | //actions | //actions/parameters"/>
<xsl:template name="part0"><xsl:text>/*
 *layoutName=Phase1
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Graphics
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.input.event.RawKeyEventHandler
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.form.GDFormInputProcessor
// jimport org.allbinary.game.layout.</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDNodeStats
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layout.GDNodes
// jimport org.allbinary.game.layout.GDNodeUtil
// jimport org.allbinary.game.layout.GDUtil
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.game.layout.GDNodeStatsFactory
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.graphics.color.BasicColorSetUtil
// jimport org.allbinary.graphics.displayable.MyCanvas
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// jimport org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler
// jimport org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.math.RectangleCollisionUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.time.GameTickTimeDelayHelper
// jimport org.allbinary.time.GameTickTimeDelayHelperFactory
// jimport org.allbinary.logic.io.file.FileSystem
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation extends GDSpecialAnimation
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation nullUtil arrayUtil pointFactory rectangleCollisionUtil gameTickTimeDelayHelper gdNodeStatsFactory stringBuilder gdNodes gdUtil gameGlobals gdExtensionGDNodes gdGlobalsSpecialAnimation globals builder touchMotionGestureFactory clear
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sv_instance: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sget_instance :: proc() -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__clinit(); return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sv_instance; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sset_instance :: proc(v: i64) -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__clinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sv_instance = v; return v; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sinit = 1;
    GDSpecialAnimation__clinit();
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_rectangleCollisionUtil(this, RectangleCollisionUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_gameTickTimeDelayHelper(this, GameTickTimeDelayHelperFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_gdNodeStatsFactory(this, GDNodeStatsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_stringBuilder(this, StringMaker__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_gdNodes(this, jm_getOrCreateInstance_1(GDNodeUtil__s_getInstance_0(), 0));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_gdGlobalsSpecialAnimation(this, GDGlobalsSpecialAnimation__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_touchMotionGestureFactory(this, TouchMotionGestureFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_clear(this, 0);
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__s_getInstance_2 :: proc(p_abCanvas: i64, p_allBinaryGameLayerManager: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__clinit();
    l_abCanvas: i64 = p_abCanvas;
    l_allBinaryGameLayerManager: i64 = p_allBinaryGameLayerManager;
        l_abToGBUtil: i64 = ABToGBUtil__s_getInstance_0();
        if jexc != 0 { return 0; }
        jsetf_abCanvas(l_abToGBUtil, l_abCanvas);
        jsetf_allBinaryGameLayerManager(l_abToGBUtil, l_allBinaryGameLayerManager);
        if jt(jb(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sset_instance(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__new_0());
            if jexc != 0 { return 0; }
        } else {
            l_myInstance: i64 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sget_instance();
            jm_reinitInstances_0(l_myInstance);
            if jexc != 0 { return 0; }
        }
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__s_getInstance_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__clinit();
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__init_0 :: proc(this: i64) -&gt; i64 {
    GDSpecialAnimation__init_0(this);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__initFields(this);
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_logUtil(this), jgetf_START(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
        l_scale: i64 = jgetf_scale(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil__s_getInstance_0());
        if jexc != 0 { return 0; }
        l_scaleLayout: i64 = 1;
        l_scaleTouchButtons: i64 = jd(1.0);
        jm_reset_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdNodeStatsFactory(this));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstanceOrCreate_0());
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__s_getInstanceOrCreate_0();
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_builder(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__new_0());
        if jexc != 0 { return 0; }
        jm_log_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdNodeStatsFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_stringBuilder(this), this);
        if jexc != 0 { return 0; }
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_logUtil(this), jgetf_END(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_processMotionEvents_0 :: proc(this: i64) -&gt; i64 {
        l_motionEventList: i64 = jr_aget(jgetf_motionEventListOfList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_processingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        l_motionEventSize: i64 = jm_size_0(l_motionEventList);
        if jexc != 0 { return 0; }
        l_motionGestureEvent: i64 = 0;
        l_motionGestureInput: i64 = 0;
        l_pressedAlready: i64 = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N68901 := true;
            for {
                if !jfirst_N68901 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N68901 = false;
                if !jt(jb(l_index &lt; l_motionEventSize)) { break; }
            l_motionGestureEvent = jm_get_1(l_motionEventList, l_index);
            if jexc != 0 { break; }
            l_motionGestureInput = jm_getMotionGesture_0(l_motionGestureEvent);
            if jexc != 0 { break; }
            if jt(jb(l_motionGestureInput == jgetf_PRESSED(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_touchMotionGestureFactory(this)))) {
                jsetf_lastMotionGestureInput(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), l_motionGestureInput);
                l_pressedAlready = 1;
            } else if jt(jb(l_motionGestureInput == jgetf_RELEASED(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_touchMotionGestureFactory(this)))) {
                if jt(l_pressedAlready) {
                    l_motionEventSize = l_index;
                    { break; }
                }
                jsetf_lastMotionGestureInput(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), l_motionGestureInput);
            }
            jm_processMotion_2(jgetf_lastPointGDNode(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_motionGestureEvent, jgetf_lastMotionGestureInput(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
            if jexc != 0 { break; }
            jm_processMotion_2(jgetf_mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_motionGestureEvent, jgetf_lastMotionGestureInput(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
            if jexc != 0 { break; }
            if jt(jb(l_motionGestureInput == jgetf_RELEASED(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_touchMotionGestureFactory(this)))) {
                jm_processReleased_0(jgetf_mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[413]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
            }
            }
        }
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N69494 := true;
            for {
                if !jfirst_N69494 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N69494 = false;
                if !jt(jb(l_index &lt; l_motionEventSize)) { break; }
            jm_removeAt_1(l_motionEventList, 0);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        l_scrollingMotionEventList: i64 = jr_aget(jgetf_scrollingMotionEventListOfList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_processingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        l_motionEventSize = jm_size_0(l_scrollingMotionEventList);
        if jexc != 0 { return 0; }
        l_pressedAlready = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N69741 := true;
            for {
                if !jfirst_N69741 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N69741 = false;
                if !jt(jb(l_index &lt; l_motionEventSize)) { break; }
            l_motionGestureEvent = jm_get_1(l_scrollingMotionEventList, l_index);
            if jexc != 0 { break; }
            l_motionGestureInput = jm_getMotionGesture_0(l_motionGestureEvent);
            if jexc != 0 { break; }
            if jt(jb(l_motionGestureInput == jgetf_PRESSED(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_touchMotionGestureFactory(this)))) {
                jsetf_lastMotionGestureInput(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), l_motionGestureInput);
                l_pressedAlready = 1;
            } else if jt(jb(l_motionGestureInput == jgetf_RELEASED(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_touchMotionGestureFactory(this)))) {
                if jt(l_pressedAlready) {
                    l_motionEventSize = l_index;
                    { break; }
                }
                jsetf_lastScrollingMotionGestureInput(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), l_motionGestureInput);
            }
            }
        }
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N70130 := true;
            for {
                if !jfirst_N70130 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N70130 = false;
                if !jt(jb(l_index &lt; l_motionEventSize)) { break; }
            jm_removeAt_1(l_scrollingMotionEventList, 0);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_process_0 :: proc(this: i64) -&gt; i64 {
        for {
            jm_loop_0(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this)));
            if jexc != 0 { break; }
            if jt(jb(jgetf_processingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)) == 0)) {
                jsetf_processingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), 1);
                jsetf_inUseMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), 0);
            } else {
                jsetf_processingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), 0);
                jsetf_inUseMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), 1);
            }
            if jt(jb(jgetf_processingScrollingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)) == 0)) {
                jsetf_processingScrollingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), 1);
                jsetf_inUseScrollingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), 0);
            } else {
                jsetf_processingScrollingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), 0);
                jsetf_inUseScrollingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), 1);
            }
            jm_processMotionEvents_0(this);
            if jexc != 0 { break; }
            jm_process_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdNodes(this));
            if jexc != 0 { break; }
            jm_process_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdGlobalsSpecialAnimation(this), jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[3]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[4]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[201]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[203]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[213]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[224]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[361]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[371]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[381]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[391]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[401]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[411]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[412]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[463]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[464]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[472]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[480]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[497]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[498]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[521]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[540]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[555]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[565]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[566]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[580]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[599]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[600]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[613]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[627]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[650]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[651]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[661]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[662]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[667]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[669]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[677]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[678]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            l_size: i64 = 0;
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N73056 := true;
                    for {
                        if !jfirst_N73056 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N73056 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N73438 := true;
                    for {
                        if !jfirst_N73438 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N73438 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N73820 := true;
                    for {
                        if !jfirst_N73820 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N73820 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N74202 := true;
                    for {
                        if !jfirst_N74202 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N74202 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N74584 := true;
                    for {
                        if !jfirst_N74584 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N74584 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_removeList: i64 = BasicArrayListD__new_0();
                if jexc != 0 { break; }
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                if true {
                    l_index: i64 = 0;
                    jfirst_N74985 := true;
                    for {
                        if !jfirst_N74985 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N74985 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    if jt(jm_process_3(jgetf_destroyOutsideBehavior(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index, jgetf_graphics(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)))) {
                        jm_add_1(l_removeList, jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                        if jexc != 0 { break; }
                    }
                    }
                }
                if jexc != 0 { break; }
                l_gdGameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N75242 := true;
                    for {
                        if !jfirst_N75242 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N75242 = false;
                        if !jt(jb(l_index &lt; jm_size_0(l_removeList))) { break; }
                    l_gdGameLayer = jm_get_1(l_removeList, l_index);
                    if jexc != 0 { break; }
                    jm_setDestroyed_1(l_gdGameLayer, 1);
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N75482 := true;
                    for {
                        if !jfirst_N75482 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N75482 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N75864 := true;
                    for {
                        if !jfirst_N75864 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N75864 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N76246 := true;
                    for {
                        if !jfirst_N76246 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N76246 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N76628 := true;
                    for {
                        if !jfirst_N76628 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N76628 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N77010 := true;
                    for {
                        if !jfirst_N77010 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N77010 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N77392 := true;
                    for {
                        if !jfirst_N77392 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N77392 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_removeList: i64 = BasicArrayListD__new_0();
                if jexc != 0 { break; }
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                if true {
                    l_index: i64 = 0;
                    jfirst_N77793 := true;
                    for {
                        if !jfirst_N77793 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N77793 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    if jt(jm_process_3(jgetf_destroyOutsideBehavior(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index, jgetf_graphics(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)))) {
                        jm_add_1(l_removeList, jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                        if jexc != 0 { break; }
                    }
                    }
                }
                if jexc != 0 { break; }
                l_gdGameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N78050 := true;
                    for {
                        if !jfirst_N78050 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N78050 = false;
                        if !jt(jb(l_index &lt; jm_size_0(l_removeList))) { break; }
                    l_gdGameLayer = jm_get_1(l_removeList, l_index);
                    if jexc != 0 { break; }
                    jm_setDestroyed_1(l_gdGameLayer, 1);
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N78290 := true;
                    for {
                        if !jfirst_N78290 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N78290 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N78672 := true;
                    for {
                        if !jfirst_N78672 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N78672 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N79054 := true;
                    for {
                        if !jfirst_N79054 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N79054 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N79436 := true;
                    for {
                        if !jfirst_N79436 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N79436 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N79818 := true;
                    for {
                        if !jfirst_N79818 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N79818 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            jsetf_lastStartTime(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this)), jgetf_startTime(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameTickTimeDelayHelper(this)));
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_logUtil(this), jgetf_EXCEPTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_commonStrings(this)), this, jgetf_PROCESS(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_paint_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        l_basicColorUtil: i64 = BasicColorSetUtil__s_getInstance_0();
        if jexc != 0 { return 0; }
        jm_setBasicColorP3_3(l_basicColorUtil, l_graphics, jgetf_RED(BasicColorFactory__s_getInstance_0()), jm_intValue_0(jgetf_RED(BasicColorFactory__s_getInstance_0())));
        if jexc != 0 { return 0; }
        jm_textObjectText5_2(this, l_x, l_y);
        if jexc != 0 { return 0; }
        jm_textObjectText6_2(this, l_x, l_y);
        if jexc != 0 { return 0; }
        jm_textObjectText7_2(this, l_x, l_y);
        if jexc != 0 { return 0; }
        jm_textObjectText8_2(this, l_x, l_y);
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_textObjectText5_2 :: proc(this: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        l_</xsl:text><xsl:value-of select="$name14"/><xsl:text>Size: i64 = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if jt(jb(l_</xsl:text><xsl:value-of select="$name14"/><xsl:text>Size != 0)) {
            l_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayer: i64 = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), 0);
            if jexc != 0 { return 0; }
            l_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject: i64 = jgetf_gdObject(l_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayer);
            l_</xsl:text><xsl:value-of select="$name14"/><xsl:text>X: i64 = ji(l_x + jgetf_xP(l_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject));
            l_</xsl:text><xsl:value-of select="$name14"/><xsl:text>Y: i64 = ji(l_y + jgetf_yP(l_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject));
            l_</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle: i64 = Rectangle__new_3(jm_createXY_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_pointFactory(this), l_</xsl:text><xsl:value-of select="$name14"/><xsl:text>X, l_</xsl:text><xsl:value-of select="$name14"/><xsl:text>Y), jm_Width_1(l_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject, jgetf_graphics(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))), jm_Height_1(l_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDobject, jgetf_graphics(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))));
            if jexc != 0 { return 0; }
            jm_add_1(jgetf_</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_</xsl:text><xsl:value-of select="$name14"/><xsl:text>Rectangle);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_textObjectText6_2 :: proc(this: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>Size: i64 = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if jt(jb(l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>Size != 0)) {
            l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayer: i64 = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), 0);
            if jexc != 0 { return 0; }
            l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject: i64 = jgetf_gdObject(l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayer);
            l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>X: i64 = ji(l_x + jgetf_xP(l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject));
            l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>Y: i64 = ji(l_y + jgetf_yP(l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject));
            l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle: i64 = Rectangle__new_3(jm_createXY_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_pointFactory(this), l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>X, l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>Y), jm_Width_1(l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject, jgetf_graphics(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))), jm_Height_1(l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDobject, jgetf_graphics(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))));
            if jexc != 0 { return 0; }
            jm_add_1(jgetf_</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_</xsl:text><xsl:value-of select="$name11"/><xsl:text>Rectangle);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_textObjectText7_2 :: proc(this: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        l_</xsl:text><xsl:value-of select="$name10"/><xsl:text>Size: i64 = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if jt(jb(l_</xsl:text><xsl:value-of select="$name10"/><xsl:text>Size != 0)) {
            l_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayer: i64 = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), 0);
            if jexc != 0 { return 0; }
            l_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject: i64 = jgetf_gdObject(l_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayer);
            l_</xsl:text><xsl:value-of select="$name10"/><xsl:text>X: i64 = ji(l_x + jgetf_xP(l_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject));
            l_</xsl:text><xsl:value-of select="$name10"/><xsl:text>Y: i64 = ji(l_y + jgetf_yP(l_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject));
            l_</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle: i64 = Rectangle__new_3(jm_createXY_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_pointFactory(this), l_</xsl:text><xsl:value-of select="$name10"/><xsl:text>X, l_</xsl:text><xsl:value-of select="$name10"/><xsl:text>Y), jm_Width_1(l_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject, jgetf_graphics(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))), jm_Height_1(l_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDobject, jgetf_graphics(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))));
            if jexc != 0 { return 0; }
            jm_add_1(jgetf_</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_</xsl:text><xsl:value-of select="$name10"/><xsl:text>Rectangle);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_textObjectText8_2 :: proc(this: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>Size: i64 = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if jt(jb(l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>Size != 0)) {
            l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayer: i64 = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), 0);
            if jexc != 0 { return 0; }
            l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject: i64 = jgetf_gdObject(l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayer);
            l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>X: i64 = ji(l_x + jgetf_xP(l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject));
            l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>Y: i64 = ji(l_y + jgetf_yP(l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject));
            l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle: i64 = Rectangle__new_3(jm_createXY_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_pointFactory(this), l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>X, l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>Y), jm_Width_1(l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject, jgetf_graphics(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))), jm_Height_1(l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDobject, jgetf_graphics(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))));
            if jexc != 0 { return 0; }
            jm_add_1(jgetf_</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_</xsl:text><xsl:value-of select="$name15"/><xsl:text>Rectangle);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_open_0 :: proc(this: i64) -&gt; i64 {
        jm_addListenerInterface_1(BasicMotionGesturesHandler__s_getInstance_0(), jgetf_eventListenerInterfaceLastPoint(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_addListenerInterface_1(MovedMotionGesturesHandler__s_getInstance_0(), jgetf_eventListenerInterfaceLastPoint(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_addListenerInterface_1(ScrolledMotionGesturesHandler__s_getInstance_0(), jgetf_eventListenerInterfaceLastPoint(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_open_0(GDFormInputProcessor__s_getInstance_0());
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_close_0 :: proc(this: i64) -&gt; i64 {
        jm_close_0(GDFormInputProcessor__s_getInstance_0());
        if jexc != 0 { return 0; }
        jm_removeListener_1(MovedMotionGesturesHandler__s_getInstance_0(), jgetf_eventListenerInterfaceLastPoint(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_removeListener_1(BasicMotionGesturesHandler__s_getInstance_0(), jgetf_eventListenerInterfaceLastPoint(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_removeListener_1(ScrolledMotionGesturesHandler__s_getInstance_0(), jgetf_eventListenerInterfaceLastPoint(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        l_motionEventListOfList: i64 = jgetf_motionEventListOfList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this));
        l_size: i64 = jr_alen(l_motionEventListOfList);
        if true {
            l_index: i64 = 0;
            jfirst_N83706 := true;
            for {
                if !jfirst_N83706 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N83706 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            l_motionEventList: i64 = jr_aget(l_motionEventListOfList, l_index);
            if jexc != 0 { break; }
            jm_clear_0(l_motionEventList);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jsetf_lastMotionGestureInput(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), jgetf_NO_MOTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_touchMotionGestureFactory(this)));
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_reinitInstances_0 :: proc(this: i64) -&gt; i64 {
        if jt(jnot(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_clear(this))) {
            { return 0; }
        }
        jm_reset_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this));
        if jexc != 0 { return 0; }
        l_abToGBUtil: i64 = ABToGBUtil__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_allBinaryGameLayerManager: i64 = jgetf_allBinaryGameLayerManager(l_abToGBUtil);
        l_size: i64 = 0;
        l_gameLayer: i64 = 0;
        l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N84197 := true;
            for {
                if !jfirst_N84197 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N84197 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            l_gameLayer = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index);
            if jexc != 0 { break; }
            jm_add_1(jm_getAnimationBehavior_0(jm_getDimensionalBehavior_0(l_gameLayer)), l_gameLayer);
            if jexc != 0 { break; }
            jm_reset_0(jgetf_gdObject(l_gameLayer));
            if jexc != 0 { break; }
            jm_setAllBinaryGameLayerManager_1(l_gameLayer, l_allBinaryGameLayerManager);
            if jexc != 0 { break; }
            jm_insert_1(l_allBinaryGameLayerManager, l_gameLayer);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_addAllList_1(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N84576 := true;
            for {
                if !jfirst_N84576 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N84576 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            l_gameLayer = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index);
            if jexc != 0 { break; }
            jm_add_1(jm_getAnimationBehavior_0(jm_getDimensionalBehavior_0(l_gameLayer)), l_gameLayer);
            if jexc != 0 { break; }
            jm_reset_0(jgetf_gdObject(l_gameLayer));
            if jexc != 0 { break; }
            jm_setAllBinaryGameLayerManager_1(l_gameLayer, l_allBinaryGameLayerManager);
            if jexc != 0 { break; }
            jm_insert_1(l_allBinaryGameLayerManager, l_gameLayer);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_addAllList_1(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N84955 := true;
            for {
                if !jfirst_N84955 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N84955 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            l_gameLayer = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index);
            if jexc != 0 { break; }
            jm_add_1(jm_getAnimationBehavior_0(jm_getDimensionalBehavior_0(l_gameLayer)), l_gameLayer);
            if jexc != 0 { break; }
            jm_reset_0(jgetf_gdObject(l_gameLayer));
            if jexc != 0 { break; }
            jm_setAllBinaryGameLayerManager_1(l_gameLayer, l_allBinaryGameLayerManager);
            if jexc != 0 { break; }
            jm_insert_1(l_allBinaryGameLayerManager, l_gameLayer);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_addAllList_1(jgetf_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N85334 := true;
            for {
                if !jfirst_N85334 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N85334 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            l_gameLayer = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index);
            if jexc != 0 { break; }
            jm_add_1(jm_getAnimationBehavior_0(jm_getDimensionalBehavior_0(l_gameLayer)), l_gameLayer);
            if jexc != 0 { break; }
            jm_reset_0(jgetf_gdObject(l_gameLayer));
            if jexc != 0 { break; }
            jm_setAllBinaryGameLayerManager_1(l_gameLayer, l_allBinaryGameLayerManager);
            if jexc != 0 { break; }
            jm_insert_1(l_allBinaryGameLayerManager, l_gameLayer);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_addAllList_1(jgetf_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N85713 := true;
            for {
                if !jfirst_N85713 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N85713 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            l_gameLayer = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index);
            if jexc != 0 { break; }
            jm_add_1(jm_getAnimationBehavior_0(jm_getDimensionalBehavior_0(l_gameLayer)), l_gameLayer);
            if jexc != 0 { break; }
            jm_reset_0(jgetf_gdObject(l_gameLayer));
            if jexc != 0 { break; }
            jm_setAllBinaryGameLayerManager_1(l_gameLayer, l_allBinaryGameLayerManager);
            if jexc != 0 { break; }
            jm_insert_1(l_allBinaryGameLayerManager, l_gameLayer);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_addAllList_1(jgetf_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N86092 := true;
            for {
                if !jfirst_N86092 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N86092 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            l_gameLayer = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index);
            if jexc != 0 { break; }
            jm_add_1(jm_getAnimationBehavior_0(jm_getDimensionalBehavior_0(l_gameLayer)), l_gameLayer);
            if jexc != 0 { break; }
            jm_reset_0(jgetf_gdObject(l_gameLayer));
            if jexc != 0 { break; }
            jm_setAllBinaryGameLayerManager_1(l_gameLayer, l_allBinaryGameLayerManager);
            if jexc != 0 { break; }
            jm_insert_1(l_allBinaryGameLayerManager, l_gameLayer);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_addAllList_1(jgetf_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N86471 := true;
            for {
                if !jfirst_N86471 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N86471 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            l_gameLayer = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index);
            if jexc != 0 { break; }
            jm_add_1(jm_getAnimationBehavior_0(jm_getDimensionalBehavior_0(l_gameLayer)), l_gameLayer);
            if jexc != 0 { break; }
            jm_reset_0(jgetf_gdObject(l_gameLayer));
            if jexc != 0 { break; }
            jm_setAllBinaryGameLayerManager_1(l_gameLayer, l_allBinaryGameLayerManager);
            if jexc != 0 { break; }
            jm_insert_1(l_allBinaryGameLayerManager, l_gameLayer);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_addAllList_1(jgetf_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N86850 := true;
            for {
                if !jfirst_N86850 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N86850 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            l_gameLayer = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index);
            if jexc != 0 { break; }
            jm_add_1(jm_getAnimationBehavior_0(jm_getDimensionalBehavior_0(l_gameLayer)), l_gameLayer);
            if jexc != 0 { break; }
            jm_reset_0(jgetf_gdObject(l_gameLayer));
            if jexc != 0 { break; }
            jm_setAllBinaryGameLayerManager_1(l_gameLayer, l_allBinaryGameLayerManager);
            if jexc != 0 { break; }
            jm_insert_1(l_allBinaryGameLayerManager, l_gameLayer);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_addAllList_1(jgetf_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N87229 := true;
            for {
                if !jfirst_N87229 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N87229 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            l_gameLayer = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index);
            if jexc != 0 { break; }
            jm_add_1(jm_getAnimationBehavior_0(jm_getDimensionalBehavior_0(l_gameLayer)), l_gameLayer);
            if jexc != 0 { break; }
            jm_reset_0(jgetf_gdObject(l_gameLayer));
            if jexc != 0 { break; }
            jm_setAllBinaryGameLayerManager_1(l_gameLayer, l_allBinaryGameLayerManager);
            if jexc != 0 { break; }
            jm_insert_1(l_allBinaryGameLayerManager, l_gameLayer);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_addAllList_1(jgetf_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_build_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_builder(this));
        if jexc != 0 { return 0; }
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_logUtil(this), jr_str("This layout should not be the highscore layout"), this, jgetf_PROCESS(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
        jsetf_highscoreSubmissionComplete(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), 0);
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_clear(this, 0);
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_reset_0 :: proc(this: i64) -&gt; i64 {
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_clear(this, 1);
        jm_reset_0(GDFormInputProcessor__s_getInstance_0());
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name6"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name6"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name7"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name7"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name8"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name8"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name9"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name9"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name10"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name10"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name10"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name11"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name11"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name11"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name12"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name12"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name13"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name13"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name14"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name14"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name14"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name15"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name15"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name15"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name0"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name0"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdNodes(this));
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_getGlobals_0 :: proc(this: i64) -&gt; i64 {
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this); }
    return 0;
}

</xsl:text></xsl:template>
<xsl:template name="part1"><xsl:text>/*
 *layoutName=</xsl:text><xsl:value-of select="$name2"/><xsl:text>
 */
// Generated Code Do Not Modify
package allbinary
// jpackage org.allbinary.game.canvas
// jimport javax.microedition.lcdui.Graphics
// jimport org.json.me.JSONArray
// jimport org.json.me.JSONObject
// jimport org.allbinary.animation.special.SpecialAnimation
// jimport org.allbinary.game.canvas.GDExtensionGDNodes
// jimport org.allbinary.game.input.event.RawKeyEventHandler
// jimport org.allbinary.game.layer.AllBinaryGameLayerManager
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.form.GDFormInputProcessor
// jimport org.allbinary.game.layout.BaseGDNodeStats
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layout.GDNodes
// jimport org.allbinary.game.layout.GDNodeUtil
// jimport org.allbinary.game.layout.GDUtil
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.game.layout.GDNodeStatsFactory
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.BasicColorFactory
// jimport org.allbinary.graphics.color.BasicColorSetUtil
// jimport org.allbinary.graphics.displayable.MyCanvas
// jimport org.allbinary.input.motion.gesture.MotionGestureInput
// jimport org.allbinary.input.motion.gesture.TouchMotionGestureFactory
// jimport org.allbinary.input.motion.gesture.observer.BasicMotionGesturesHandler
// jimport org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// jimport org.allbinary.input.motion.gesture.observer.MovedMotionGesturesHandler
// jimport org.allbinary.input.motion.gesture.observer.ScrolledMotionGesturesHandler
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.math.RectangleCollisionUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.time.GameTickTimeDelayHelper
// jimport org.allbinary.time.GameTickTimeDelayHelperFactory
// jimport org.allbinary.logic.io.file.FileSystem
// jimport org.allbinary.logic.NullUtil
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil
// jimport org.allbinary.AndroidUtil
// jimport org.allbinary.J2MEUtil
// jimport org.allbinary.game.layout.GDConfig

// jclass GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation extends GDSpecialAnimation
// jfield GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation nullUtil arrayUtil pointFactory rectangleCollisionUtil gameTickTimeDelayHelper gdNodeStatsFactory stringBuilder gdNodes gdUtil gameGlobals gdExtensionGDNodes gdGlobalsSpecialAnimation globals builder touchMotionGestureFactory clear
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sinit: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sv_instance: i64 = 0;
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sget_instance :: proc() -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__clinit(); return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sv_instance; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sset_instance :: proc(v: i64) -&gt; i64 { GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__clinit(); GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sv_instance = v; return v; }
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__clinit :: proc() -&gt; i64 {
    if GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sinit != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sinit = 1;
    GDSpecialAnimation__clinit();
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sv_instance = jgetf_NULL_OBJECT(NullUtil__s_getInstance_0());
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__initFields :: proc(this: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_nullUtil(this, NullUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_arrayUtil(this, ArrayUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_pointFactory(this, PointFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_rectangleCollisionUtil(this, RectangleCollisionUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_gameTickTimeDelayHelper(this, GameTickTimeDelayHelperFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_gdNodeStatsFactory(this, GDNodeStatsFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_stringBuilder(this, StringMaker__new_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_gdNodes(this, jm_getOrCreateInstance_1(GDNodeUtil__s_getInstance_0(), 1));
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_gdUtil(this, GDUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_gameGlobals(this, GDGameGlobals__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_gdExtensionGDNodes(this, GDExtensionGDNodes__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_gdGlobalsSpecialAnimation(this, GDGlobalsSpecialAnimation__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_touchMotionGestureFactory(this, TouchMotionGestureFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_clear(this, 0);
    if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__s_getInstance_2 :: proc(p_abCanvas: i64, p_allBinaryGameLayerManager: i64) -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__clinit();
    l_abCanvas: i64 = p_abCanvas;
    l_allBinaryGameLayerManager: i64 = p_allBinaryGameLayerManager;
        l_abToGBUtil: i64 = ABToGBUtil__s_getInstance_0();
        if jexc != 0 { return 0; }
        jsetf_abCanvas(l_abToGBUtil, l_abCanvas);
        jsetf_allBinaryGameLayerManager(l_abToGBUtil, l_allBinaryGameLayerManager);
        if jt(jb(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sget_instance() == jgetf_NULL_OBJECT(NullUtil__s_getInstance_0()))) {
            GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sset_instance(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__new_0());
            if jexc != 0 { return 0; }
        } else {
            l_myInstance: i64 = GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sget_instance();
            jm_reinitInstances_0(l_myInstance);
            if jexc != 0 { return 0; }
        }
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__s_getInstance_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__clinit();
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__sget_instance(); }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__init_0 :: proc(this: i64) -&gt; i64 {
    GDSpecialAnimation__init_0(this);
    if jexc != 0 { return 0; }
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__initFields(this);
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_logUtil(this), jgetf_START(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
        l_scale: i64 = jgetf_scale(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>LayoutUtil__s_getInstance_0());
        if jexc != 0 { return 0; }
        l_scaleLayout: i64 = 1;
        l_scaleTouchButtons: i64 = jm_getGameScale_3(GDConfig__s_getInstance_0(), jd(1.0), jd(1.0), jd(1.0));
        if jexc != 0 { return 0; }
        jm_reset_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdNodeStatsFactory(this));
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_globals(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationGlobals__s_getInstanceOrCreate_0());
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>GDObjectsFactory__s_getInstanceOrCreate_0();
        if jexc != 0 { return 0; }
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_builder(this, GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimationBuilder__new_0());
        if jexc != 0 { return 0; }
        jm_log_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdNodeStatsFactory(this), GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_stringBuilder(this), this);
        if jexc != 0 { return 0; }
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_logUtil(this), jgetf_END(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__new_0 :: proc() -&gt; i64 {
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__clinit();
    this := jnew(jcid_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation, jsize_GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation);
    GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_processMotionEvents_0 :: proc(this: i64) -&gt; i64 {
        l_motionEventList: i64 = jr_aget(jgetf_motionEventListOfList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_processingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        l_motionEventSize: i64 = jm_size_0(l_motionEventList);
        if jexc != 0 { return 0; }
        l_motionGestureEvent: i64 = 0;
        l_motionGestureInput: i64 = 0;
        l_pressedAlready: i64 = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N68936 := true;
            for {
                if !jfirst_N68936 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N68936 = false;
                if !jt(jb(l_index &lt; l_motionEventSize)) { break; }
            l_motionGestureEvent = jm_get_1(l_motionEventList, l_index);
            if jexc != 0 { break; }
            l_motionGestureInput = jm_getMotionGesture_0(l_motionGestureEvent);
            if jexc != 0 { break; }
            if jt(jb(l_motionGestureInput == jgetf_PRESSED(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_touchMotionGestureFactory(this)))) {
                jsetf_lastMotionGestureInput(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), l_motionGestureInput);
                l_pressedAlready = 1;
            } else if jt(jb(l_motionGestureInput == jgetf_RELEASED(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_touchMotionGestureFactory(this)))) {
                if jt(l_pressedAlready) {
                    l_motionEventSize = l_index;
                    { break; }
                }
                jsetf_lastMotionGestureInput(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), l_motionGestureInput);
            }
            jm_processMotion_2(jgetf_lastPointGDNode(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_motionGestureEvent, jgetf_lastMotionGestureInput(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
            if jexc != 0 { break; }
            jm_processMotion_2(jgetf_mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_motionGestureEvent, jgetf_lastMotionGestureInput(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
            if jexc != 0 { break; }
            if jt(jb(l_motionGestureInput == jgetf_RELEASED(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_touchMotionGestureFactory(this)))) {
                jm_processReleased_0(jgetf_mouseButtonGDNode_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[711]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
            }
            }
        }
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N69529 := true;
            for {
                if !jfirst_N69529 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N69529 = false;
                if !jt(jb(l_index &lt; l_motionEventSize)) { break; }
            jm_removeAt_1(l_motionEventList, 0);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        l_scrollingMotionEventList: i64 = jr_aget(jgetf_scrollingMotionEventListOfList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_processingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        l_motionEventSize = jm_size_0(l_scrollingMotionEventList);
        if jexc != 0 { return 0; }
        l_pressedAlready = 0;
        if true {
            l_index: i64 = 0;
            jfirst_N69776 := true;
            for {
                if !jfirst_N69776 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N69776 = false;
                if !jt(jb(l_index &lt; l_motionEventSize)) { break; }
            l_motionGestureEvent = jm_get_1(l_scrollingMotionEventList, l_index);
            if jexc != 0 { break; }
            l_motionGestureInput = jm_getMotionGesture_0(l_motionGestureEvent);
            if jexc != 0 { break; }
            if jt(jb(l_motionGestureInput == jgetf_PRESSED(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_touchMotionGestureFactory(this)))) {
                jsetf_lastMotionGestureInput(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), l_motionGestureInput);
                l_pressedAlready = 1;
            } else if jt(jb(l_motionGestureInput == jgetf_RELEASED(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_touchMotionGestureFactory(this)))) {
                if jt(l_pressedAlready) {
                    l_motionEventSize = l_index;
                    { break; }
                }
                jsetf_lastScrollingMotionGestureInput(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), l_motionGestureInput);
            }
            }
        }
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N70165 := true;
            for {
                if !jfirst_N70165 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N70165 = false;
                if !jt(jb(l_index &lt; l_motionEventSize)) { break; }
            jm_removeAt_1(l_scrollingMotionEventList, 0);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_process_0 :: proc(this: i64) -&gt; i64 {
        for {
            jm_loop_0(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this)));
            if jexc != 0 { break; }
            if jt(jb(jgetf_processingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)) == 0)) {
                jsetf_processingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), 1);
                jsetf_inUseMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), 0);
            } else {
                jsetf_processingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), 0);
                jsetf_inUseMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), 1);
            }
            if jt(jb(jgetf_processingScrollingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)) == 0)) {
                jsetf_processingScrollingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), 1);
                jsetf_inUseScrollingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), 0);
            } else {
                jsetf_processingScrollingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), 0);
                jsetf_inUseScrollingMotionEventListIndex(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), 1);
            }
            jm_processMotionEvents_0(this);
            if jexc != 0 { break; }
            jm_process_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdNodes(this));
            if jexc != 0 { break; }
            jm_process_1(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdGlobalsSpecialAnimation(this), jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[687]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[710]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            jm_process_0(jr_aget(jgetf_nodeArray(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this)), jgetf_NODE_</xsl:text><xsl:value-of select="number(substring(generate-id($nodes[716]),2)) - 65536"/><xsl:text>(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameGlobals(this))));
            if jexc != 0 { break; }
            l_size: i64 = 0;
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N71119 := true;
                    for {
                        if !jfirst_N71119 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N71119 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N71501 := true;
                    for {
                        if !jfirst_N71501 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N71501 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N71883 := true;
                    for {
                        if !jfirst_N71883 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N71883 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N72265 := true;
                    for {
                        if !jfirst_N72265 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N72265 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            if jt(jb(jgetf_objectArray(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))) != jgetf_NULL_OBJECT_ARRAY(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_nullUtil(this)))) {
                l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
                if jexc != 0 { break; }
                l_gameLayer: i64 = 0;
                if true {
                    l_index: i64 = 0;
                    jfirst_N72647 := true;
                    for {
                        if !jfirst_N72647 {
                            l_index = ji(l_index + 1);
                        }
                        jfirst_N72647 = false;
                        if !jt(jb(l_index &lt; l_size)) { break; }
                    l_gameLayer = (jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index));
                    if jexc != 0 { break; }
                    jm_process_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    jm_animate_1(l_gameLayer, jgetf_timeDelta(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this))));
                    if jexc != 0 { break; }
                    }
                }
                if jexc != 0 { break; }
            }
            jsetf_lastStartTime(jgetf_globalsGameTickTimeDelayHelper(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdUtil(this)), jgetf_startTime(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gameTickTimeDelayHelper(this)));
            break;
        }
        if jexc != 0 &amp;&amp; (jr_catch(jcid_Exception)) {
            l_e: i64 = jexc;
            jexc = 0;
            jm_put_4(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_logUtil(this), jgetf_EXCEPTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_commonStrings(this)), this, jgetf_PROCESS(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_commonStrings(this)), l_e);
            if jexc != 0 { return 0; }
        }
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_paint_3 :: proc(this: i64, p_graphics: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_graphics: i64 = p_graphics;
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        l_basicColorUtil: i64 = BasicColorSetUtil__s_getInstance_0();
        if jexc != 0 { return 0; }
        jm_setBasicColorP3_3(l_basicColorUtil, l_graphics, jgetf_RED(BasicColorFactory__s_getInstance_0()), jm_intValue_0(jgetf_RED(BasicColorFactory__s_getInstance_0())));
        if jexc != 0 { return 0; }
        jm_textObjectText1_2(this, l_x, l_y);
        if jexc != 0 { return 0; }
        jm_textObjectText2_2(this, l_x, l_y);
        if jexc != 0 { return 0; }
        jm_textObjectText4_2(this, l_x, l_y);
        if jexc != 0 { return 0; }
        jm_textObjectText5_2(this, l_x, l_y);
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_textObjectText1_2 :: proc(this: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>Size: i64 = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if jt(jb(l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>Size != 0)) {
            l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayer: i64 = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), 0);
            if jexc != 0 { return 0; }
            l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject: i64 = jgetf_gdObject(l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayer);
            l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>X: i64 = ji(l_x + jgetf_xP(l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject));
            l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>Y: i64 = ji(l_y + jgetf_yP(l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject));
            l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle: i64 = Rectangle__new_3(jm_createXY_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_pointFactory(this), l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>X, l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>Y), jm_Width_1(l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject, jgetf_graphics(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))), jm_Height_1(l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDobject, jgetf_graphics(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))));
            if jexc != 0 { return 0; }
            jm_add_1(jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_</xsl:text><xsl:value-of select="$name2"/><xsl:text>Rectangle);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_textObjectText2_2 :: proc(this: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>Size: i64 = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if jt(jb(l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>Size != 0)) {
            l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayer: i64 = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), 0);
            if jexc != 0 { return 0; }
            l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject: i64 = jgetf_gdObject(l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayer);
            l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>X: i64 = ji(l_x + jgetf_xP(l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject));
            l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>Y: i64 = ji(l_y + jgetf_yP(l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject));
            l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle: i64 = Rectangle__new_3(jm_createXY_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_pointFactory(this), l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>X, l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>Y), jm_Width_1(l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject, jgetf_graphics(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))), jm_Height_1(l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDobject, jgetf_graphics(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))));
            if jexc != 0 { return 0; }
            jm_add_1(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_</xsl:text><xsl:value-of select="$name4"/><xsl:text>Rectangle);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_textObjectText4_2 :: proc(this: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>Size: i64 = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if jt(jb(l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>Size != 0)) {
            l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayer: i64 = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), 0);
            if jexc != 0 { return 0; }
            l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject: i64 = jgetf_gdObject(l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayer);
            l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>X: i64 = ji(l_x + jgetf_xP(l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject));
            l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>Y: i64 = ji(l_y + jgetf_yP(l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject));
            l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle: i64 = Rectangle__new_3(jm_createXY_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_pointFactory(this), l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>X, l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>Y), jm_Width_1(l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject, jgetf_graphics(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))), jm_Height_1(l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDobject, jgetf_graphics(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))));
            if jexc != 0 { return 0; }
            jm_add_1(jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_</xsl:text><xsl:value-of select="$name3"/><xsl:text>Rectangle);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_textObjectText5_2 :: proc(this: i64, p_x: i64, p_y: i64) -&gt; i64 {
    l_x: i64 = p_x;
    l_y: i64 = p_y;
        l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>Size: i64 = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if jt(jb(l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>Size != 0)) {
            l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayer: i64 = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), 0);
            if jexc != 0 { return 0; }
            l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject: i64 = jgetf_gdObject(l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayer);
            l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>X: i64 = ji(l_x + jgetf_xP(l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject));
            l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>Y: i64 = ji(l_y + jgetf_yP(l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject));
            l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle: i64 = Rectangle__new_3(jm_createXY_2(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_pointFactory(this), l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>X, l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>Y), jm_Width_1(l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject, jgetf_graphics(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))), jm_Height_1(l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDobject, jgetf_graphics(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this))));
            if jexc != 0 { return 0; }
            jm_add_1(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_</xsl:text><xsl:value-of select="$name5"/><xsl:text>Rectangle);
            if jexc != 0 { return 0; }
        }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_open_0 :: proc(this: i64) -&gt; i64 {
        jm_addListenerInterface_1(BasicMotionGesturesHandler__s_getInstance_0(), jgetf_eventListenerInterfaceLastPoint(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_addListenerInterface_1(MovedMotionGesturesHandler__s_getInstance_0(), jgetf_eventListenerInterfaceLastPoint(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_addListenerInterface_1(ScrolledMotionGesturesHandler__s_getInstance_0(), jgetf_eventListenerInterfaceLastPoint(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_open_0(GDFormInputProcessor__s_getInstance_0());
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_close_0 :: proc(this: i64) -&gt; i64 {
        jm_close_0(GDFormInputProcessor__s_getInstance_0());
        if jexc != 0 { return 0; }
        jm_removeListener_1(MovedMotionGesturesHandler__s_getInstance_0(), jgetf_eventListenerInterfaceLastPoint(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_removeListener_1(BasicMotionGesturesHandler__s_getInstance_0(), jgetf_eventListenerInterfaceLastPoint(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_removeListener_1(ScrolledMotionGesturesHandler__s_getInstance_0(), jgetf_eventListenerInterfaceLastPoint(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        l_motionEventListOfList: i64 = jgetf_motionEventListOfList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this));
        l_size: i64 = jr_alen(l_motionEventListOfList);
        if true {
            l_index: i64 = 0;
            jfirst_N76535 := true;
            for {
                if !jfirst_N76535 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N76535 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            l_motionEventList: i64 = jr_aget(l_motionEventListOfList, l_index);
            if jexc != 0 { break; }
            jm_clear_0(l_motionEventList);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jsetf_lastMotionGestureInput(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), jgetf_NO_MOTION(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_touchMotionGestureFactory(this)));
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_reinitInstances_0 :: proc(this: i64) -&gt; i64 {
        if jt(jnot(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_clear(this))) {
            { return 0; }
        }
        jm_reset_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this));
        if jexc != 0 { return 0; }
        l_abToGBUtil: i64 = ABToGBUtil__s_getInstance_0();
        if jexc != 0 { return 0; }
        l_allBinaryGameLayerManager: i64 = jgetf_allBinaryGameLayerManager(l_abToGBUtil);
        l_size: i64 = 0;
        l_gameLayer: i64 = 0;
        l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N77026 := true;
            for {
                if !jfirst_N77026 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N77026 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            l_gameLayer = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index);
            if jexc != 0 { break; }
            jm_add_1(jm_getAnimationBehavior_0(jm_getDimensionalBehavior_0(l_gameLayer)), l_gameLayer);
            if jexc != 0 { break; }
            jm_reset_0(jgetf_gdObject(l_gameLayer));
            if jexc != 0 { break; }
            jm_setAllBinaryGameLayerManager_1(l_gameLayer, l_allBinaryGameLayerManager);
            if jexc != 0 { break; }
            jm_insert_1(l_allBinaryGameLayerManager, l_gameLayer);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_addAllList_1(jgetf_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N77405 := true;
            for {
                if !jfirst_N77405 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N77405 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            l_gameLayer = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index);
            if jexc != 0 { break; }
            jm_add_1(jm_getAnimationBehavior_0(jm_getDimensionalBehavior_0(l_gameLayer)), l_gameLayer);
            if jexc != 0 { break; }
            jm_reset_0(jgetf_gdObject(l_gameLayer));
            if jexc != 0 { break; }
            jm_setAllBinaryGameLayerManager_1(l_gameLayer, l_allBinaryGameLayerManager);
            if jexc != 0 { break; }
            jm_insert_1(l_allBinaryGameLayerManager, l_gameLayer);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_addAllList_1(jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N77784 := true;
            for {
                if !jfirst_N77784 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N77784 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            l_gameLayer = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index);
            if jexc != 0 { break; }
            jm_add_1(jm_getAnimationBehavior_0(jm_getDimensionalBehavior_0(l_gameLayer)), l_gameLayer);
            if jexc != 0 { break; }
            jm_reset_0(jgetf_gdObject(l_gameLayer));
            if jexc != 0 { break; }
            jm_setAllBinaryGameLayerManager_1(l_gameLayer, l_allBinaryGameLayerManager);
            if jexc != 0 { break; }
            jm_insert_1(l_allBinaryGameLayerManager, l_gameLayer);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_addAllList_1(jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N78163 := true;
            for {
                if !jfirst_N78163 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N78163 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            l_gameLayer = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index);
            if jexc != 0 { break; }
            jm_add_1(jm_getAnimationBehavior_0(jm_getDimensionalBehavior_0(l_gameLayer)), l_gameLayer);
            if jexc != 0 { break; }
            jm_reset_0(jgetf_gdObject(l_gameLayer));
            if jexc != 0 { break; }
            jm_setAllBinaryGameLayerManager_1(l_gameLayer, l_allBinaryGameLayerManager);
            if jexc != 0 { break; }
            jm_insert_1(l_allBinaryGameLayerManager, l_gameLayer);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_addAllList_1(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        l_size = jm_size_0(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        if true {
            l_index: i64 = 0;
            jfirst_N78542 := true;
            for {
                if !jfirst_N78542 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N78542 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            l_gameLayer = jm_get_1(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), l_index);
            if jexc != 0 { break; }
            jm_add_1(jm_getAnimationBehavior_0(jm_getDimensionalBehavior_0(l_gameLayer)), l_gameLayer);
            if jexc != 0 { break; }
            jm_reset_0(jgetf_gdObject(l_gameLayer));
            if jexc != 0 { break; }
            jm_setAllBinaryGameLayerManager_1(l_gameLayer, l_allBinaryGameLayerManager);
            if jexc != 0 { break; }
            jm_insert_1(l_allBinaryGameLayerManager, l_gameLayer);
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        jm_addAllList_1(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)), jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDInstanceGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_build_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_builder(this));
        if jexc != 0 { return 0; }
        jm_putF_3(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_logUtil(this), jr_str("This layout should not be the highscore layout"), this, jgetf_PROCESS(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
        jsetf_highscoreSubmissionComplete(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this), 0);
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_clear(this, 0);
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_reset_0 :: proc(this: i64) -&gt; i64 {
        GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uset_clear(this, 1);
        jm_reset_0(GDFormInputProcessor__s_getInstance_0());
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name1"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name1"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name2"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name3"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name4"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>GDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>RectangleList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(jgetf_</xsl:text><xsl:value-of select="$name5"/><xsl:text>CacheGDGameLayerList(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this)));
        if jexc != 0 { return 0; }
        jm_clear_0(GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_gdNodes(this));
        if jexc != 0 { return 0; }
    return 0;
}
GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__m_getGlobals_0 :: proc(this: i64) -&gt; i64 {
        { return GD</xsl:text><xsl:value-of select="$index"/><xsl:text>SpecialAnimation__uget_globals(this); }
    return 0;
}

</xsl:text></xsl:template>
<xsl:variable name="name0" select="$scene/objects[16]/name"/>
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
<xsl:template match="/game">
<xsl:choose>
  <xsl:when test="$index=0"><xsl:call-template name="part0"/></xsl:when>
  <xsl:when test="$index=1"><xsl:call-template name="part1"/></xsl:when>
  <xsl:otherwise><xsl:message terminate="yes">Unsupported desktop layout</xsl:message></xsl:otherwise>
</xsl:choose>
</xsl:template></xsl:stylesheet>
