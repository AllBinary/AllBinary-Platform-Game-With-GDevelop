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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Canvas;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.commands.GameCommandsFactory;
import org.allbinary.game.GDGameCommandFactory;
import org.allbinary.game.GameInfo;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.physics.velocity.DragVelocityBehavior;
import org.allbinary.game.physics.velocity.NoDragVelocityBehavior;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.game.score.BasicHighScoresFactory;
import org.allbinary.game.score.HighScore;
import org.allbinary.game.score.HighScoreNamePersistanceSingleton;
import org.allbinary.game.score.HighScores;
import org.allbinary.game.score.HighScoresHelperBase;
import org.allbinary.game.score.HighScoresResultsListener;
import org.allbinary.game.score.displayable.HighScoreUtil;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.command.MyCommandsFactory;
import org.allbinary.input.event.VirtualKeyboardEventHandler;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.media.audio.Sound;
import org.allbinary.math.NoDecimalTrigTable;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.thread.SecondaryThreadPool;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.layer.behavior.PathFindingBehavior;
import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer;
import org.allbinary.thread.PathFindingThreadPool;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD0Action0GDNodes;

//LayoutAction name=Phase1
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD0SpecialAnimationActionGDNodes extends SpecialAnimation {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getInstance() : GD0SpecialAnimationActionGDNodes {
        if (GD0SpecialAnimationActionGDNodes.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD0SpecialAnimationActionGDNodes.instance = new GD0SpecialAnimationActionGDNodes();
        }
        return (cast GD0SpecialAnimationActionGDNodes.instance : GD0SpecialAnimationActionGDNodes);
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final abeClientInformation : AbeClientInformationInterface;
    public function new() {
        super(AnimationBehavior.getInstance());
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.abeClientInformation = (cast GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION : AbeClientInformationInterface);
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            final scale : Float = jre.lang.JavaNumber.toFloat(GD0LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = 1.0;
            final globalImageResources : GDGlobalSpecialAnimationImageResources = GDGlobalSpecialAnimationImageResources.getInstanceOrCreate();
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17130"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17144"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17158"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17176"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17194"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17212"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17230"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17248"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17266"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17284"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17302"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17320"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17338"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17421"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>] != null) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17439"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17466"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17484"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17511"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17529"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17556"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17574"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17634] != null) {
                throw new jre.lang.JavaException("17634");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17634] = GD0Action0GDNodes.getInstance().NODE_17634;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17699] != null) {
                throw new jre.lang.JavaException("17699");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17699] = GD0Action1GDNodes.getInstance().NODE_17699;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17727] != null) {
                throw new jre.lang.JavaException("17727");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17727] = GD0Action1GDNodes.getInstance().NODE_17727;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17748] != null) {
                throw new jre.lang.JavaException("17748");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17748] = GD0Action1GDNodes.getInstance().NODE_17748;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17778] != null) {
                throw new jre.lang.JavaException("17778");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17778] = GD0Action1GDNodes.getInstance().NODE_17778;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node17836"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17864] != null) {
                throw new jre.lang.JavaException("17864");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17864] = GD0Action0GDNodes.getInstance().NODE_17864;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17885] != null) {
                throw new jre.lang.JavaException("17885");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17885] = GD0Action1GDNodes.getInstance().NODE_17885;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17915] != null) {
                throw new jre.lang.JavaException("17915");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17915] = GD0Action1GDNodes.getInstance().NODE_17915;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_17933] != null) {
                throw new jre.lang.JavaException("17933");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_17933] = GD0Action0GDNodes.getInstance().NODE_17933;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node18005"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18027] != null) {
                throw new jre.lang.JavaException("18027");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18027] = GD0Action1GDNodes.getInstance().NODE_18027;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045] != null) {
                throw new jre.lang.JavaException("18045");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18045] = GD0Action1GDNodes.getInstance().NODE_18045;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18067] != null) {
                throw new jre.lang.JavaException("18067");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18067] = GD0Action1GDNodes.getInstance().NODE_18067;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085] != null) {
                throw new jre.lang.JavaException("18085");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18085] = GD0Action1GDNodes.getInstance().NODE_18085;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18107] != null) {
                throw new jre.lang.JavaException("18107");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18107] = GD0Action1GDNodes.getInstance().NODE_18107;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18132] != null) {
                throw new jre.lang.JavaException("18132");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18132] = GD0Action0GDNodes.getInstance().NODE_18132;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18150] != null) {
                throw new jre.lang.JavaException("18150");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18150] = GD0Action0GDNodes.getInstance().NODE_18150;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18168] != null) {
                throw new jre.lang.JavaException("18168");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18168] = GD0Action1GDNodes.getInstance().NODE_18168;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18264] != null) {
                throw new jre.lang.JavaException("18264");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18264] = GD0Action0GDNodes.getInstance().NODE_18264;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18282] != null) {
                throw new jre.lang.JavaException("18282");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18282] = GD0Action0GDNodes.getInstance().NODE_18282;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18324] != null) {
                throw new jre.lang.JavaException("18324");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18324] = GD0Action0GDNodes.getInstance().NODE_18324;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18338] != null) {
                throw new jre.lang.JavaException("18338");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18338] = GD0Action1GDNodes.getInstance().NODE_18338;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18350] != null) {
                throw new jre.lang.JavaException("18350");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18350] = GD0Action0GDNodes.getInstance().NODE_18350;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18362] != null) {
                throw new jre.lang.JavaException("18362");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18362] = GD0Action0GDNodes.getInstance().NODE_18362;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18402] != null) {
                throw new jre.lang.JavaException("18402");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18402] = GD0Action0GDNodes.getInstance().NODE_18402;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18420] != null) {
                throw new jre.lang.JavaException("18420");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18420] = GD0Action0GDNodes.getInstance().NODE_18420;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18438] != null) {
                throw new jre.lang.JavaException("18438");
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18438] = GD0Action1GDNodes.getInstance().NODE_18438;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18506] != null) {
                throw new jre.lang.JavaException("18506");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18506] = GD0Action1GDNodes.getInstance().NODE_18506;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18528] != null) {
                throw new jre.lang.JavaException("18528");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18528] = GD0Action1GDNodes.getInstance().NODE_18528;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node18556"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18574] != null) {
                throw new jre.lang.JavaException("18574");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18574] = GD0Action0GDNodes.getInstance().NODE_18574;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18592] != null) {
                throw new jre.lang.JavaException("18592");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18592] = GD0Action0GDNodes.getInstance().NODE_18592;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18660] != null) {
                throw new jre.lang.JavaException("18660");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18660] = GD0Action0GDNodes.getInstance().NODE_18660;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18682] != null) {
                throw new jre.lang.JavaException("18682");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18682] = GD0Action0GDNodes.getInstance().NODE_18682;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18716] != null) {
                throw new jre.lang.JavaException("18716");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18716] = GD0Action1GDNodes.getInstance().NODE_18716;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18734] != null) {
                throw new jre.lang.JavaException("18734");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18734] = GD0Action0GDNodes.getInstance().NODE_18734;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18752] != null) {
                throw new jre.lang.JavaException("18752");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18752] = GD0Action0GDNodes.getInstance().NODE_18752;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node18820"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18842] != null) {
                throw new jre.lang.JavaException("18842");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18842] = GD0Action0GDNodes.getInstance().NODE_18842;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18860] != null) {
                throw new jre.lang.JavaException("18860");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18860] = GD0Action0GDNodes.getInstance().NODE_18860;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18895] != null) {
                throw new jre.lang.JavaException("18895");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18895] = GD0Action1GDNodes.getInstance().NODE_18895;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18909] != null) {
                throw new jre.lang.JavaException("18909");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18909] = GD0Action1GDNodes.getInstance().NODE_18909;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_18993] != null) {
                throw new jre.lang.JavaException("18993");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_18993] = GD0Action0GDNodes.getInstance().NODE_18993;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19011] != null) {
                throw new jre.lang.JavaException("19011");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19011] = GD0Action0GDNodes.getInstance().NODE_19011;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19052] != null) {
                throw new jre.lang.JavaException("19052");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19052] = GD0Action0GDNodes.getInstance().NODE_19052;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19095] != null) {
                throw new jre.lang.JavaException("19095");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19095] = GD0Action1GDNodes.getInstance().NODE_19095;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19113] != null) {
                throw new jre.lang.JavaException("19113");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19113] = GD0Action0GDNodes.getInstance().NODE_19113;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19190] != null) {
                throw new jre.lang.JavaException("19190");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19190] = GD0Action0GDNodes.getInstance().NODE_19190;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19259] != null) {
                throw new jre.lang.JavaException("19259");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19259] = GD0Action1GDNodes.getInstance().NODE_19259;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19277] != null) {
                throw new jre.lang.JavaException("19277");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19277] = GD0Action1GDNodes.getInstance().NODE_19277;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19319] != null) {
                throw new jre.lang.JavaException("19319");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19319] = GD0Action1GDNodes.getInstance().NODE_19319;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19337] != null) {
                throw new jre.lang.JavaException("19337");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19337] = GD0Action1GDNodes.getInstance().NODE_19337;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19379] != null) {
                throw new jre.lang.JavaException("19379");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19379] = GD0Action1GDNodes.getInstance().NODE_19379;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19397] != null) {
                throw new jre.lang.JavaException("19397");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19397] = GD0Action1GDNodes.getInstance().NODE_19397;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19439] != null) {
                throw new jre.lang.JavaException("19439");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19439] = GD0Action1GDNodes.getInstance().NODE_19439;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19457] != null) {
                throw new jre.lang.JavaException("19457");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19457] = GD0Action1GDNodes.getInstance().NODE_19457;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19499] != null) {
                throw new jre.lang.JavaException("19499");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19499] = GD0Action1GDNodes.getInstance().NODE_19499;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19517] != null) {
                throw new jre.lang.JavaException("19517");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19517] = GD0Action1GDNodes.getInstance().NODE_19517;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19578] != null) {
                throw new jre.lang.JavaException("19578");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19578] = GD0Action1GDNodes.getInstance().NODE_19578;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19592] != null) {
                throw new jre.lang.JavaException("19592");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19592] = GD0Action0GDNodes.getInstance().NODE_19592;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19606] != null) {
                throw new jre.lang.JavaException("19606");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19606] = GD0Action1GDNodes.getInstance().NODE_19606;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19620] != null) {
                throw new jre.lang.JavaException("19620");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19620] = GD0Action0GDNodes.getInstance().NODE_19620;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19634] != null) {
                throw new jre.lang.JavaException("19634");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19634] = GD0Action0GDNodes.getInstance().NODE_19634;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19699] != null) {
                throw new jre.lang.JavaException("19699");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19699] = GD0Action1GDNodes.getInstance().NODE_19699;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node19766"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>] = GD0Action1GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833] != null) {
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                throw new jre.lang.JavaException("19833");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19833] = GD0Action0GDNodes.getInstance().NODE_19833;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19855] != null) {
                throw new jre.lang.JavaException("19855");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19855] = GD0Action1GDNodes.getInstance().NODE_19855;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_19948] != null) {
                throw new jre.lang.JavaException("19948");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_19948] = GD0Action1GDNodes.getInstance().NODE_19948;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20010] != null) {
                throw new jre.lang.JavaException("20010");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20010] = GD0Action0GDNodes.getInstance().NODE_20010;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072] != null) {
                throw new jre.lang.JavaException("20072");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20072] = GD0Action0GDNodes.getInstance().NODE_20072;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20094] != null) {
                throw new jre.lang.JavaException("20094");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20094] = GD0Action0GDNodes.getInstance().NODE_20094;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20168] != null) {
                throw new jre.lang.JavaException("20168");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20168] = GD0Action1GDNodes.getInstance().NODE_20168;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20182] != null) {
                throw new jre.lang.JavaException("20182");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20182] = GD0Action0GDNodes.getInstance().NODE_20182;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20196] != null) {
                throw new jre.lang.JavaException("20196");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20196] = GD0Action1GDNodes.getInstance().NODE_20196;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node20214"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20232] != null) {
                throw new jre.lang.JavaException("20232");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20232] = GD0Action0GDNodes.getInstance().NODE_20232;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20282] != null) {
                throw new jre.lang.JavaException("20282");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20282] = GD0Action0GDNodes.getInstance().NODE_20282;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20296] != null) {
                throw new jre.lang.JavaException("20296");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20296] = GD0Action1GDNodes.getInstance().NODE_20296;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node20310"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20328] != null) {
                throw new jre.lang.JavaException("20328");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20328] = GD0Action1GDNodes.getInstance().NODE_20328;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20378] != null) {
                throw new jre.lang.JavaException("20378");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20378] = GD0Action1GDNodes.getInstance().NODE_20378;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20392] != null) {
                throw new jre.lang.JavaException("20392");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20392] = GD0Action0GDNodes.getInstance().NODE_20392;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20406] != null) {
                throw new jre.lang.JavaException("20406");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20406] = GD0Action1GDNodes.getInstance().NODE_20406;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20437] != null) {
                throw new jre.lang.JavaException("20437");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20437] = GD0Action1GDNodes.getInstance().NODE_20437;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20478] != null) {
                throw new jre.lang.JavaException("20478");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20478] = GD0Action1GDNodes.getInstance().NODE_20478;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20525] != null) {
                throw new jre.lang.JavaException("20525");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20525] = GD0Action1GDNodes.getInstance().NODE_20525;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20566] != null) {
                throw new jre.lang.JavaException("20566");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20566] = GD0Action1GDNodes.getInstance().NODE_20566;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20580] != null) {
                throw new jre.lang.JavaException("20580");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20580] = GD0Action0GDNodes.getInstance().NODE_20580;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20627] != null) {
                throw new jre.lang.JavaException("20627");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20627] = GD0Action1GDNodes.getInstance().NODE_20627;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20641] != null) {
                throw new jre.lang.JavaException("20641");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20641] = GD0Action0GDNodes.getInstance().NODE_20641;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20655] != null) {
                throw new jre.lang.JavaException("20655");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20655] = GD0Action1GDNodes.getInstance().NODE_20655;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20673] != null) {
                throw new jre.lang.JavaException("20673");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20673] = GD0Action0GDNodes.getInstance().NODE_20673;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767] != null) {
                throw new jre.lang.JavaException("20767");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20767] = GD0Action1GDNodes.getInstance().NODE_20767;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20789] != null) {
                throw new jre.lang.JavaException("20789");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20789] = GD0Action1GDNodes.getInstance().NODE_20789;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20810] != null) {
                throw new jre.lang.JavaException("20810");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20810] = GD0Action0GDNodes.getInstance().NODE_20810;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20847] != null) {
                throw new jre.lang.JavaException("20847");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20847] = GD0Action1GDNodes.getInstance().NODE_20847;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20901] != null) {
                throw new jre.lang.JavaException("20901");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20901] = GD0Action0GDNodes.getInstance().NODE_20901;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20915] != null) {
                throw new jre.lang.JavaException("20915");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20915] = GD0Action1GDNodes.getInstance().NODE_20915;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20929] != null) {
                throw new jre.lang.JavaException("20929");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20929] = GD0Action1GDNodes.getInstance().NODE_20929;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20947] != null) {
                throw new jre.lang.JavaException("20947");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20947] = GD0Action1GDNodes.getInstance().NODE_20947;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_20965] != null) {
                throw new jre.lang.JavaException("20965");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_20965] = GD0Action1GDNodes.getInstance().NODE_20965;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21037] != null) {
                throw new jre.lang.JavaException("21037");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21037] = GD0Action1GDNodes.getInstance().NODE_21037;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>] != null) {
                throw new jre.lang.JavaException("</xsl:text><xsl:value-of select="$node21053"/><xsl:text>");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>] = GD0Action0GDNodes.getInstance().NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21100] != null) {
                throw new jre.lang.JavaException("21100");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21100] = GD0Action0GDNodes.getInstance().NODE_21100;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21224] != null) {
                throw new jre.lang.JavaException("21224");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21224] = GD0Action0GDNodes.getInstance().NODE_21224;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21272] != null) {
                throw new jre.lang.JavaException("21272");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21272] = GD0Action0GDNodes.getInstance().NODE_21272;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_21290] != null) {
                throw new jre.lang.JavaException("21290");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_21290] = GD0Action0GDNodes.getInstance().NODE_21290;
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
package org.allbinary.game.canvas;

import javax.microedition.lcdui.Canvas;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import org.json.me.JSONArray;
import org.json.me.JSONObject;
import org.json.me.JSONTokener;
import org.allbinary.AndroidUtil;
import org.allbinary.J2MEUtil;
import org.allbinary.game.layout.GDConfig;
import org.allbinary.animation.AnimationBehavior;
import org.allbinary.animation.special.SpecialAnimation;
import org.allbinary.canvas.GameGlobalsFactory;
import org.allbinary.game.commands.GameCommandsFactory;
import org.allbinary.game.GDGameCommandFactory;
import org.allbinary.game.GameInfo;
import org.allbinary.game.canvas.GDExtensionGDNodes;
import org.allbinary.game.configuration.persistance.GDStructure;
import org.allbinary.game.configuration.persistance.JSONPersistance;
import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas;
import org.allbinary.game.input.GameInputProcessor;
import org.allbinary.game.input.InputFactory;
import org.allbinary.game.input.event.GameKeyEvent;
import org.allbinary.game.layer.GDGameLayer;
import org.allbinary.game.layout.GDNode;
import org.allbinary.game.layer.special.TempGameLayerUtil;
import org.allbinary.game.layout.GDObject;
import org.allbinary.game.layer.AllBinaryGameLayerManager;
import org.allbinary.game.layout.GDObjectFactory;
import org.allbinary.game.layer.GDGameLayerFactory;
import org.allbinary.game.layer.identification.GroupLayerManagerListener;
import org.allbinary.game.layer.special.GDConditionWithGroupActions;
import org.allbinary.game.layer.GDPrimitiveDrawing;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly;
import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory;
import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory;
import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory;
import org.allbinary.game.physics.velocity.DragVelocityBehavior;
import org.allbinary.game.physics.velocity.NoDragVelocityBehavior;
import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.game.score.BasicHighScoresFactory;
import org.allbinary.game.score.HighScore;
import org.allbinary.game.score.HighScoreNamePersistanceSingleton;
import org.allbinary.game.score.HighScores;
import org.allbinary.game.score.HighScoresHelperBase;
import org.allbinary.game.score.HighScoresResultsListener;
import org.allbinary.game.score.displayable.HighScoreUtil;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory;
import org.allbinary.graphics.color.BasicColor;
import org.allbinary.graphics.color.SmallBasicColorCacheFactory;
import org.allbinary.graphics.color.BasicColorUtil;
import org.allbinary.graphics.displayable.MyCanvas;
import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton;
import org.allbinary.graphics.displayable.command.MyCommandsFactory;
import org.allbinary.input.event.VirtualKeyboardEventHandler;
import org.allbinary.input.motion.gesture.observer.MotionGestureEvent;
import org.allbinary.layer.AllBinaryLayerManager;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.string.CommonSeps;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.NullUtil;
import org.allbinary.logic.io.file.FileSystem;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.media.audio.Sound;
import org.allbinary.math.NoDecimalTrigTable;
import org.allbinary.time.GameTickTimeDelayHelper;
import org.allbinary.time.GameTickTimeDelayHelperFactory;
import org.allbinary.time.TimeDelayHelper;
import org.allbinary.util.ArrayUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.TsUtil;
import org.allbinary.media.audio.PlayerComposite;
import org.allbinary.thread.SecondaryThreadPool;
import org.allbinary.game.layer.behavior.GDBehaviorUtil;
import org.allbinary.game.layer.behavior.PathFindingBehavior;
import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer;
import org.allbinary.thread.PathFindingThreadPool;
import org.allbinary.logic.math.SmallIntegerSingletonFactory;
import org.allbinary.game.layout.GDUtil;
import org.allbinary.game.canvas.node.action.GD1Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD1Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD1Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD1Action0GDNodes;
import org.allbinary.game.canvas.node.action.GD1Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD1Action1GDNodes;
import org.allbinary.game.canvas.node.action.GD1Action0GDNodes;

//LayoutAction name=Title
#if cpp
@:cppFileCode('#include &lt;mutex&gt;')
#end
class GD1SpecialAnimationActionGDNodes extends SpecialAnimation {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard&lt;std::recursive_mutex&gt; guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : Any;
    private static function get_instance() : Any { ensureJavaStaticFields(); return jvalue_instance; }
    private static function set_instance(v : Any) : Any { ensureJavaStaticFields(); return jvalue_instance = v; }
    private static var instance(get, set) : Any
    #else
    private static var instance : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getInstance() : GD1SpecialAnimationActionGDNodes {
        if (GD1SpecialAnimationActionGDNodes.instance == NullUtil.getInstance().NULL_OBJECT) {
            GD1SpecialAnimationActionGDNodes.instance = new GD1SpecialAnimationActionGDNodes();
        }
        return (cast GD1SpecialAnimationActionGDNodes.instance : GD1SpecialAnimationActionGDNodes);
    }

    private final gdUtil : GDUtil;
    private final gameGlobals : GDGameGlobals;
    private final gdExtensionGDNodes : GDExtensionGDNodes;
    private final abeClientInformation : AbeClientInformationInterface;
    public function new() {
        super(AnimationBehavior.getInstance());
        this.gdUtil = GDUtil.getInstance();
        this.gameGlobals = GDGameGlobals.getInstance();
        this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
        this.abeClientInformation = (cast GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION : AbeClientInformationInterface);
        try {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            final scale : Float = jre.lang.JavaNumber.toFloat(GD1LayoutUtil.getInstance().scale);
            final scaleLayout : Int = 1;
            final scaleTouchButtons : Float = jre.lang.JavaNumber.toFloat(GDConfig.getInstance().getGameScale(1.0, 1.0, 1.0));
            final globalImageResources : GDGlobalSpecialAnimationImageResources = GDGlobalSpecialAnimationImageResources.getInstanceOrCreate();
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22266] != null) {
                throw new jre.lang.JavaException("22266");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22266] = GD1Action1GDNodes.getInstance().NODE_22266;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22284] != null) {
                throw new jre.lang.JavaException("22284");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22284] = GD1Action0GDNodes.getInstance().NODE_22284;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22302] != null) {
                throw new jre.lang.JavaException("22302");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22302] = GD1Action0GDNodes.getInstance().NODE_22302;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22320] != null) {
                throw new jre.lang.JavaException("22320");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22320] = GD1Action0GDNodes.getInstance().NODE_22320;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22338] != null) {
                throw new jre.lang.JavaException("22338");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22338] = GD1Action1GDNodes.getInstance().NODE_22338;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22406] != null) {
                throw new jre.lang.JavaException("22406");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22406] = GD1Action1GDNodes.getInstance().NODE_22406;
            if (this.gameGlobals.nodeArray[this.gameGlobals.NODE_22440] != null) {
                throw new jre.lang.JavaException("22440");
            }
            this.gameGlobals.nodeArray[this.gameGlobals.NODE_22440] = GD1Action0GDNodes.getInstance().NODE_22440;
            this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.CONSTRUCTOR);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
    }

}</xsl:text>
</xsl:template>
</xsl:stylesheet>
