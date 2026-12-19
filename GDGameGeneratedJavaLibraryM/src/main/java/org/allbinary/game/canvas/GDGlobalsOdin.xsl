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
// jimport org.allbinary.game.layer.SWTUtil
// jimport org.allbinary.animation.text.CustomTextAnimation
// jimport org.allbinary.game.identification.Group
// jimport org.allbinary.game.identification.GroupFactory
// jimport org.allbinary.game.input.GameInputProcessor
// jimport org.allbinary.game.input.InputFactory
// jimport org.allbinary.game.layer.GDGameLayerStrings
// jimport org.allbinary.game.layer.GDGameLayer
// jimport org.allbinary.game.layer.special.GDConditionWithGroupActions
// jimport org.allbinary.game.layout.GDNode
// jimport org.allbinary.game.layer.special.TempGameLayerUtil
// jimport org.allbinary.game.layout.GDObject
// jimport org.allbinary.game.layer.behavior.DestroyOutsideBehavior
// jimport org.allbinary.game.layer.behavior.GDBehavior
// jimport org.allbinary.game.rand.MyRandomFactory
// jimport org.allbinary.game.score.HighScoresHelper2
// jimport org.allbinary.game.score.HighScoresHelperBase
// jimport org.allbinary.graphics.color.BasicColor
// jimport org.allbinary.graphics.color.SmallBasicColorCacheFactory
// jimport org.allbinary.graphics.color.BasicColorUtil
// jimport org.allbinary.graphics.GPoint
// jimport org.allbinary.graphics.PointFactory
// jimport org.allbinary.graphics.Rectangle
// jimport org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// jimport org.allbinary.input.motion.gesture.observer.BaseMotionGestureEventListener
// jimport org.allbinary.input.motion.gesture.observer.GDMotionGestureEventListener
// jimport org.allbinary.layer.AllBinaryLayer
// jimport org.allbinary.layer.event.LayerManagerEvent
// jimport org.allbinary.layer.event.LayerManagerEventHandler
// jimport org.allbinary.layer.event.LayerManagerEventListener
// jimport org.allbinary.logic.string.StringUtil
// jimport org.allbinary.string.CommonStrings
// jimport org.allbinary.logic.string.StringMaker
// jimport org.allbinary.logic.util.event.EventListenerInterface
// jimport org.allbinary.logic.io.file.FileSystem
// jimport org.allbinary.logic.communication.log.LogUtil
// jimport org.allbinary.media.audio.Sound
// jimport org.allbinary.time.TimeDelayHelper
// jimport org.allbinary.util.ArrayUtil
// jimport org.allbinary.util.BasicArrayList
// jimport org.allbinary.util.BasicArrayListD
// jimport org.allbinary.TsUtil

// jclass GDGameGlobals extends GDGlobals
// jfield GDGameGlobals logUtil stringUtil basicColorUtil smallBasicColorCacheFactory gameLayerStrings highScoresHelper</xsl:text>
<xsl:for-each select="$nodes"><xsl:text> </xsl:text><xsl:choose><xsl:when test="self::parameters">PARAM_NODE_</xsl:when><xsl:otherwise>NODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text></xsl:text></xsl:for-each>
<xsl:text> MAX_NODES nodeArray channelSoundArray SPRITE TEXTOBJECT__TEXT eventListenerInterfaceLastPoint scoreLong difficultyNominator defaultDenominator controlsTimeoutTime player_hold_num0_key player_turnright_key player_turnleft_key tempGameLayerArray creationIndex layerManagerEventListener
GDGameGlobals__sinit: i64 = 0;
GDGameGlobals__sv_instance: i64 = 0;
GDGameGlobals__sget_instance :: proc() -&gt; i64 { GDGameGlobals__clinit(); return GDGameGlobals__sv_instance; }
GDGameGlobals__sset_instance :: proc(v: i64) -&gt; i64 { GDGameGlobals__clinit(); GDGameGlobals__sv_instance = v; return v; }
GDGameGlobals__clinit :: proc() -&gt; i64 {
    if GDGameGlobals__sinit != 0 { return 0; }
    GDGameGlobals__sinit = 1;
    GDGlobals__clinit();
    GDGameGlobals__sv_instance = GDGameGlobals__new_0();
    return 0;
}
GDGameGlobals__initFields :: proc(this: i64) -&gt; i64 {
    GDGameGlobals__uset_logUtil(this, LogUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameGlobals__uset_stringUtil(this, StringUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameGlobals__uset_basicColorUtil(this, BasicColorUtil__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameGlobals__uset_smallBasicColorCacheFactory(this, SmallBasicColorCacheFactory__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameGlobals__uset_gameLayerStrings(this, GDGameLayerStrings__s_getInstance_0());
    if jexc != 0 { return 0; }
    GDGameGlobals__uset_highScoresHelper(this, HighScoresHelper2__new_0());
    if jexc != 0 { return 0; }
</xsl:text>
<xsl:for-each select="$nodes"><xsl:text>    GDGameGlobals__uset_</xsl:text><xsl:choose><xsl:when test="self::parameters">PARAM_NODE_</xsl:when><xsl:otherwise>NODE_</xsl:otherwise></xsl:choose><xsl:value-of select="number(substring(generate-id(),2)) - 65536"/><xsl:text>(this, </xsl:text><xsl:value-of select="position()-1"/><xsl:text>);
    if jexc != 0 { return 0; }
</xsl:text></xsl:for-each>
<xsl:text>    GDGameGlobals__uset_MAX_NODES(this, </xsl:text><xsl:value-of select="count($nodes)"/><xsl:text>);
    if jexc != 0 { return 0; }
    GDGameGlobals__uset_nodeArray(this, jr_newArray(GDGameGlobals__uget_MAX_NODES(this)));
    if jexc != 0 { return 0; }
    GDGameGlobals__uset_channelSoundArray(this, jr_newArray(16));
    if jexc != 0 { return 0; }
    GDGameGlobals__uset_SPRITE(this, jr_str("Sprite"));
    if jexc != 0 { return 0; }
    GDGameGlobals__uset_TEXTOBJECT__TEXT(this, jr_str("TextObject::Text"));
    if jexc != 0 { return 0; }
    GDGameGlobals__uset_eventListenerInterfaceLastPoint(this, GDMotionGestureEventListener__sget_NULL_GD_MOTION_GESTURE_EVENT_LISTENER());
    if jexc != 0 { return 0; }
    GDGameGlobals__uset_scoreLong(this, 0);
    if jexc != 0 { return 0; }
    GDGameGlobals__uset_difficultyNominator(this, 1000);
    if jexc != 0 { return 0; }
    GDGameGlobals__uset_defaultDenominator(this, 1000);
    if jexc != 0 { return 0; }
    GDGameGlobals__uset_controlsTimeoutTime(this, (-1));
    if jexc != 0 { return 0; }
    GDGameGlobals__uset_player_hold_num0_key(this, jgetf_EMPTY_STRING(GDGameGlobals__uget_stringUtil(this)));
    if jexc != 0 { return 0; }
    GDGameGlobals__uset_player_turnright_key(this, jgetf_EMPTY_STRING(GDGameGlobals__uget_stringUtil(this)));
    if jexc != 0 { return 0; }
    GDGameGlobals__uset_player_turnleft_key(this, jgetf_EMPTY_STRING(GDGameGlobals__uget_stringUtil(this)));
    if jexc != 0 { return 0; }
    GDGameGlobals__uset_tempGameLayerArray(this, jr_newArray(51));
    if jexc != 0 { return 0; }
    GDGameGlobals__uset_creationIndex(this, jr_newArray(26));
    if jexc != 0 { return 0; }
    return 0;
}
GDGameGlobals__s_getInstance_0 :: proc() -&gt; i64 {
    GDGameGlobals__clinit();
        { return GDGameGlobals__sget_instance(); }
    return 0;
}
GDGameGlobals__init_0 :: proc(this: i64) -&gt; i64 {
    GDGlobals__init_0(this);
    if jexc != 0 { return 0; }
    GDGameGlobals__initFields(this);
        jm_putF_3(GDGameGlobals__uget_logUtil(this), jgetf_START(GDGameGlobals__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GDGameGlobals__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
        l_size: i64 = jr_alen(GDGameGlobals__uget_channelSoundArray(this));
        if true {
            l_index: i64 = 0;
            jfirst_N93960 := true;
            for {
                if !jfirst_N93960 {
                    l_index = ji(l_index + 1);
                }
                jfirst_N93960 = false;
                if !jt(jb(l_index &lt; l_size)) { break; }
            jr_aset(GDGameGlobals__uget_channelSoundArray(this), l_index, BasicArrayListD__new_0());
            if jexc != 0 { break; }
            }
        }
        if jexc != 0 { return 0; }
        l_layerManagerEventHandler: i64 = LayerManagerEventHandler__s_getInstance_0();
        if jexc != 0 { return 0; }
        // local class GlobalsLayerManagerEventListener
        GDGameGlobals__uset_layerManagerEventListener(this, GlobalsLayerManagerEventListener__new_1(this));
        if jexc != 0 { return 0; }
        jm_addListener_1(l_layerManagerEventHandler, GDGameGlobals__uget_layerManagerEventListener(this));
        if jexc != 0 { return 0; }
        jm_putF_3(GDGameGlobals__uget_logUtil(this), jgetf_END(GDGameGlobals__uget_commonStrings(this)), this, jgetf_CONSTRUCTOR(GDGameGlobals__uget_commonStrings(this)));
        if jexc != 0 { return 0; }
    return 0;
}
GDGameGlobals__new_0 :: proc() -&gt; i64 {
    GDGameGlobals__clinit();
    this := jnew(jcid_GDGameGlobals, jsize_GDGameGlobals);
    GDGameGlobals__init_0(this);
    if jexc != 0 { return 0; }
    return this;
}
GDGameGlobals__m_layerManagerEventListenerRemove_1 :: proc(this: i64, p_layerInterface: i64) -&gt; i64 {
    l_layerInterface: i64 = p_layerInterface;
    return 0;
}
GDGameGlobals__m_reset_0 :: proc(this: i64) -&gt; i64 {
    return 0;
}
GDGameGlobals__m_VariableString_1 :: proc(this: i64, p_string: i64) -&gt; i64 {
    l_string: i64 = p_string;
        { return l_string; }
    return 0;
}

// jclass GlobalsLayerManagerEventListener extends LayerManagerEventListener
// jfield GlobalsLayerManagerEventListener gdGameGlobals
// jouter GlobalsLayerManagerEventListener GDGameGlobals
GlobalsLayerManagerEventListener__sinit: i64 = 0;
GlobalsLayerManagerEventListener__clinit :: proc() -&gt; i64 {
    if GlobalsLayerManagerEventListener__sinit != 0 { return 0; }
    GlobalsLayerManagerEventListener__sinit = 1;
    LayerManagerEventListener__clinit();
    return 0;
}
GlobalsLayerManagerEventListener__initFields :: proc(this: i64) -&gt; i64 {
    return 0;
}
GlobalsLayerManagerEventListener__init_1 :: proc(this: i64, p_gdGameGlobals: i64) -&gt; i64 {
    l_gdGameGlobals: i64 = p_gdGameGlobals;
    LayerManagerEventListener__init_0(this);
    if jexc != 0 { return 0; }
    GlobalsLayerManagerEventListener__initFields(this);
                GlobalsLayerManagerEventListener__uset_gdGameGlobals(this, l_gdGameGlobals);
    return 0;
}
GlobalsLayerManagerEventListener__new_1 :: proc(p_gdGameGlobals: i64) -&gt; i64 {
    GlobalsLayerManagerEventListener__clinit();
    this := jnew(jcid_GlobalsLayerManagerEventListener, jsize_GlobalsLayerManagerEventListener);
    GlobalsLayerManagerEventListener__init_1(this, p_gdGameGlobals);
    if jexc != 0 { return 0; }
    return this;
}
GlobalsLayerManagerEventListener__m_onDeleteLayerManagerEvent_1 :: proc(this: i64, p_layerManagerEvent: i64) -&gt; i64 {
    l_layerManagerEvent: i64 = p_layerManagerEvent;
                l_layerInterface: i64 = jm_getLayerInterface_0(l_layerManagerEvent);
                if jexc != 0 { return 0; }
                jm_layerManagerEventListenerRemove_1(GlobalsLayerManagerEventListener__uget_gdGameGlobals(this), l_layerInterface);
                if jexc != 0 { return 0; }
    return 0;
}

</xsl:text></xsl:template>
<xsl:template match="/game">
<xsl:call-template name="part0"/></xsl:template></xsl:stylesheet>
