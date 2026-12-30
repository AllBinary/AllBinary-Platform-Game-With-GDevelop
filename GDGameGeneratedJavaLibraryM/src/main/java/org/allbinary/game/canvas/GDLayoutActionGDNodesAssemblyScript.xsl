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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Canvas
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.json.me.JSONTokener
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.canvas.GameGlobalsFactory
// import org.allbinary.game.commands.GameCommandsFactory
// import org.allbinary.game.GDGameCommandFactory
// import org.allbinary.game.GameInfo
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.GDStructure
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
// import org.allbinary.game.input.GameInputProcessor
// import org.allbinary.game.input.InputFactory
// import org.allbinary.game.input.event.GameKeyEvent
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layout.GDObjectFactory
// import org.allbinary.game.layer.GDGameLayerFactory
// import org.allbinary.game.layer.identification.GroupLayerManagerListener
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layer.GDPrimitiveDrawing
// import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
// import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
// import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
// import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
// import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
// import org.allbinary.game.physics.velocity.DragVelocityBehavior
// import org.allbinary.game.physics.velocity.NoDragVelocityBehavior
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.game.score.BasicHighScoresFactory
// import org.allbinary.game.score.HighScore
// import org.allbinary.game.score.HighScoreNamePersistanceSingleton
// import org.allbinary.game.score.HighScores
// import org.allbinary.game.score.HighScoresHelperBase
// import org.allbinary.game.score.HighScoresResultsListener
// import org.allbinary.game.score.displayable.HighScoreUtil
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.SmallBasicColorCacheFactory
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.graphics.displayable.MyCanvas
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.graphics.displayable.command.MyCommandsFactory
// import org.allbinary.input.event.VirtualKeyboardEventHandler
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.layer.AllBinaryLayerManager
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.io.file.FileSystem
// import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// import org.allbinary.media.audio.Sound
// import org.allbinary.math.NoDecimalTrigTable
// import org.allbinary.time.GameTickTimeDelayHelper
// import org.allbinary.time.GameTickTimeDelayHelperFactory
// import org.allbinary.time.TimeDelayHelper
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil
// import org.allbinary.media.audio.PlayerComposite
// import org.allbinary.thread.SecondaryThreadPool
// import org.allbinary.game.layer.behavior.GDBehaviorUtil
// import org.allbinary.game.layer.behavior.PathFindingBehavior
// import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
// import org.allbinary.thread.PathFindingThreadPool
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD0Action0GDNodes

//LayoutAction name=Phase1
@global export class GD0SpecialAnimationActionGDNodes extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationActionGDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0SpecialAnimationActionGDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0SpecialAnimationActionGDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0SpecialAnimationActionGDNodes.jclinitDone = true;
        GD0SpecialAnimationActionGDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0SpecialAnimationActionGDNodes.jclinit();
        return GD0SpecialAnimationActionGDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0SpecialAnimationActionGDNodes.jclinit();
        GD0SpecialAnimationActionGDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0SpecialAnimationActionGDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    abeClientInformation: AbeClientInformationInterface | null = null;

    jfields_GD0SpecialAnimationActionGDNodes(): void {
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.abeClientInformation = changetype&lt;AbeClientInformationInterface | null&gt;(GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);
    }
    

    static getInstance(): GD0SpecialAnimationActionGDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD0SpecialAnimationActionGDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0SpecialAnimationActionGDNodes().jinit_GD0SpecialAnimationActionGDNodes_0(); if (JThrowable.pending !== null) return null; GD0SpecialAnimationActionGDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0SpecialAnimationActionGDNodes | null&gt;(GD0SpecialAnimationActionGDNodes.instance);
    }
    

    jinit_GD0SpecialAnimationActionGDNodes_0(): GD0SpecialAnimationActionGDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD0SpecialAnimationActionGDNodes(); if (JThrowable.pending !== null) return this;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
            let scale: f32 = jnn(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
            let globalImageResources: GDGlobalSpecialAnimationImageResources | null = GDGlobalSpecialAnimationImageResources.getInstanceOrCreate(); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17130"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>, jnn(GD0Action0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17130"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17144"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>, jnn(GD0Action0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17144"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17158"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>, jnn(GD0Action1GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17158"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17176"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>, jnn(GD0Action1GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17176"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17194"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>, jnn(GD0Action0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17194"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17212"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>, jnn(GD0Action0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17212"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17230"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>, jnn(GD0Action0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17230"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17248"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>, jnn(GD0Action1GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17248"/><xsl:text>); if (JThrowable.pending !== null) break;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17266"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>, jnn(GD0Action1GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17266"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17284"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>, jnn(GD0Action0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17284"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17302"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>, jnn(GD0Action0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17302"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17320"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>, jnn(GD0Action0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17320"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17338"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>, jnn(GD0Action1GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17338"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17421"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>, jnn(GD0Action0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17421"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17439"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>, jnn(GD0Action1GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17439"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17466"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>, jnn(GD0Action1GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17466"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17484"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>, jnn(GD0Action0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17484"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17511"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>, jnn(GD0Action0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17511"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17529"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>, jnn(GD0Action1GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17529"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17556"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>, jnn(GD0Action1GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17556"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17574"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>, jnn(GD0Action0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17574"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17634) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("17634")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17634, jnn(GD0Action0GDNodes.getInstance()).NODE_17634); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17699) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("17699")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17699, jnn(GD0Action1GDNodes.getInstance()).NODE_17699); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17727) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("17727")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17727, jnn(GD0Action1GDNodes.getInstance()).NODE_17727); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17748) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("17748")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17748, jnn(GD0Action1GDNodes.getInstance()).NODE_17748); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17778) != null) { if (JThrowable.pending !== null) break;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("17778")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17778, jnn(GD0Action1GDNodes.getInstance()).NODE_17778); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17836"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>, jnn(GD0Action1GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17836"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17864) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("17864")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17864, jnn(GD0Action0GDNodes.getInstance()).NODE_17864); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17885) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("17885")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17885, jnn(GD0Action1GDNodes.getInstance()).NODE_17885); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17915) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("17915")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17915, jnn(GD0Action1GDNodes.getInstance()).NODE_17915); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17933) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("17933")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17933, jnn(GD0Action0GDNodes.getInstance()).NODE_17933); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node18005"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>, jnn(GD0Action1GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node18005"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18027) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18027")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18027, jnn(GD0Action1GDNodes.getInstance()).NODE_18027); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18045) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18045")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18045, jnn(GD0Action1GDNodes.getInstance()).NODE_18045); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18067) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18067")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18067, jnn(GD0Action1GDNodes.getInstance()).NODE_18067); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18085) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18085")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18085, jnn(GD0Action1GDNodes.getInstance()).NODE_18085); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18107) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18107")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18107, jnn(GD0Action1GDNodes.getInstance()).NODE_18107); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18132) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18132")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18132, jnn(GD0Action0GDNodes.getInstance()).NODE_18132); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18150) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18150")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18150, jnn(GD0Action0GDNodes.getInstance()).NODE_18150); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18168) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18168")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18168, jnn(GD0Action1GDNodes.getInstance()).NODE_18168); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18264) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18264")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18264, jnn(GD0Action0GDNodes.getInstance()).NODE_18264); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18282) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18282")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18282, jnn(GD0Action0GDNodes.getInstance()).NODE_18282); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18324) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18324")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18324, jnn(GD0Action0GDNodes.getInstance()).NODE_18324); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18338) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18338")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18338, jnn(GD0Action1GDNodes.getInstance()).NODE_18338); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18350) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18350")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18350, jnn(GD0Action0GDNodes.getInstance()).NODE_18350); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18362) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18362")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18362, jnn(GD0Action0GDNodes.getInstance()).NODE_18362); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18402) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18402")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18402, jnn(GD0Action0GDNodes.getInstance()).NODE_18402); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18420) != null) { if (JThrowable.pending !== null) break;
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18420")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18420, jnn(GD0Action0GDNodes.getInstance()).NODE_18420); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18438) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18438")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18438, jnn(GD0Action1GDNodes.getInstance()).NODE_18438); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18506) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18506")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18506, jnn(GD0Action1GDNodes.getInstance()).NODE_18506); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18528) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18528")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18528, jnn(GD0Action1GDNodes.getInstance()).NODE_18528); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node18556"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>, jnn(GD0Action1GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node18556"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18574) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18574")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18574, jnn(GD0Action0GDNodes.getInstance()).NODE_18574); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18592) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18592")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18592, jnn(GD0Action0GDNodes.getInstance()).NODE_18592); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18660) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18660")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18660, jnn(GD0Action0GDNodes.getInstance()).NODE_18660); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18682) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18682")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18682, jnn(GD0Action0GDNodes.getInstance()).NODE_18682); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18716) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18716")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18716, jnn(GD0Action1GDNodes.getInstance()).NODE_18716); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18734) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18734")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18734, jnn(GD0Action0GDNodes.getInstance()).NODE_18734); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18752) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18752")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18752, jnn(GD0Action0GDNodes.getInstance()).NODE_18752); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node18820"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>, jnn(GD0Action0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node18820"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18842) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18842")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18842, jnn(GD0Action0GDNodes.getInstance()).NODE_18842); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18860) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18860")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18860, jnn(GD0Action0GDNodes.getInstance()).NODE_18860); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18895) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18895")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18895, jnn(GD0Action1GDNodes.getInstance()).NODE_18895); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18909) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18909")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18909, jnn(GD0Action1GDNodes.getInstance()).NODE_18909); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18993) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18993")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18993, jnn(GD0Action0GDNodes.getInstance()).NODE_18993); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19011) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19011")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19011, jnn(GD0Action0GDNodes.getInstance()).NODE_19011); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19052) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19052")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19052, jnn(GD0Action0GDNodes.getInstance()).NODE_19052); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19095) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19095")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19095, jnn(GD0Action1GDNodes.getInstance()).NODE_19095); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19113) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19113")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19113, jnn(GD0Action0GDNodes.getInstance()).NODE_19113); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19190) != null) { if (JThrowable.pending !== null) break;
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19190")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19190, jnn(GD0Action0GDNodes.getInstance()).NODE_19190); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19259) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19259")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19259, jnn(GD0Action1GDNodes.getInstance()).NODE_19259); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19277) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19277")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19277, jnn(GD0Action1GDNodes.getInstance()).NODE_19277); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19319) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19319")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19319, jnn(GD0Action1GDNodes.getInstance()).NODE_19319); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19337) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19337")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19337, jnn(GD0Action1GDNodes.getInstance()).NODE_19337); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19379) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19379")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19379, jnn(GD0Action1GDNodes.getInstance()).NODE_19379); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19397) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19397")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19397, jnn(GD0Action1GDNodes.getInstance()).NODE_19397); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19439) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19439")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19439, jnn(GD0Action1GDNodes.getInstance()).NODE_19439); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19457) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19457")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19457, jnn(GD0Action1GDNodes.getInstance()).NODE_19457); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19499) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19499")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19499, jnn(GD0Action1GDNodes.getInstance()).NODE_19499); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19517) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19517")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19517, jnn(GD0Action1GDNodes.getInstance()).NODE_19517); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19578) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19578")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19578, jnn(GD0Action1GDNodes.getInstance()).NODE_19578); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19592) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19592")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19592, jnn(GD0Action0GDNodes.getInstance()).NODE_19592); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19606) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19606")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19606, jnn(GD0Action1GDNodes.getInstance()).NODE_19606); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19620) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19620")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19620, jnn(GD0Action0GDNodes.getInstance()).NODE_19620); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19634) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19634")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19634, jnn(GD0Action0GDNodes.getInstance()).NODE_19634); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19699) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19699")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19699, jnn(GD0Action1GDNodes.getInstance()).NODE_19699); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node19766"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>, jnn(GD0Action1GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node19766"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19833) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19833")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19833, jnn(GD0Action0GDNodes.getInstance()).NODE_19833); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19855) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19855")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19855, jnn(GD0Action1GDNodes.getInstance()).NODE_19855); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19948) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19948")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19948, jnn(GD0Action1GDNodes.getInstance()).NODE_19948); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20010) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20010")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20010, jnn(GD0Action0GDNodes.getInstance()).NODE_20010); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20072) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20072")); break; }
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20072, jnn(GD0Action0GDNodes.getInstance()).NODE_20072); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20094) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20094")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20094, jnn(GD0Action0GDNodes.getInstance()).NODE_20094); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20168) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20168")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20168, jnn(GD0Action1GDNodes.getInstance()).NODE_20168); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20182) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20182")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20182, jnn(GD0Action0GDNodes.getInstance()).NODE_20182); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20196) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20196")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20196, jnn(GD0Action1GDNodes.getInstance()).NODE_20196); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node20214"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>, jnn(GD0Action0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node20214"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20232) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20232")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20232, jnn(GD0Action0GDNodes.getInstance()).NODE_20232); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20282) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20282")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20282, jnn(GD0Action0GDNodes.getInstance()).NODE_20282); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20296) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20296")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20296, jnn(GD0Action1GDNodes.getInstance()).NODE_20296); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node20310"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>, jnn(GD0Action0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node20310"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20328) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20328")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20328, jnn(GD0Action1GDNodes.getInstance()).NODE_20328); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20378) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20378")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20378, jnn(GD0Action1GDNodes.getInstance()).NODE_20378); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20392) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20392")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20392, jnn(GD0Action0GDNodes.getInstance()).NODE_20392); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20406) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20406")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20406, jnn(GD0Action1GDNodes.getInstance()).NODE_20406); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20437) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20437")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20437, jnn(GD0Action1GDNodes.getInstance()).NODE_20437); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20478) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20478")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20478, jnn(GD0Action1GDNodes.getInstance()).NODE_20478); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20525) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20525")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20525, jnn(GD0Action1GDNodes.getInstance()).NODE_20525); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20566) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20566")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20566, jnn(GD0Action1GDNodes.getInstance()).NODE_20566); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20580) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20580")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20580, jnn(GD0Action0GDNodes.getInstance()).NODE_20580); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20627) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20627")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20627, jnn(GD0Action1GDNodes.getInstance()).NODE_20627); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20641) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20641")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20641, jnn(GD0Action0GDNodes.getInstance()).NODE_20641); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20655) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20655")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20655, jnn(GD0Action1GDNodes.getInstance()).NODE_20655); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20673) != null) { if (JThrowable.pending !== null) break;
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20673")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20673, jnn(GD0Action0GDNodes.getInstance()).NODE_20673); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20767) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20767")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20767, jnn(GD0Action1GDNodes.getInstance()).NODE_20767); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20789) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20789")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20789, jnn(GD0Action1GDNodes.getInstance()).NODE_20789); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20810) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20810")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20810, jnn(GD0Action0GDNodes.getInstance()).NODE_20810); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20847) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20847")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20847, jnn(GD0Action1GDNodes.getInstance()).NODE_20847); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20901) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20901")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20901, jnn(GD0Action0GDNodes.getInstance()).NODE_20901); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20915) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20915")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20915, jnn(GD0Action1GDNodes.getInstance()).NODE_20915); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20929) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20929")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20929, jnn(GD0Action1GDNodes.getInstance()).NODE_20929); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20947) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20947")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20947, jnn(GD0Action1GDNodes.getInstance()).NODE_20947); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20965) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20965")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20965, jnn(GD0Action1GDNodes.getInstance()).NODE_20965); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21037) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("21037")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21037, jnn(GD0Action1GDNodes.getInstance()).NODE_21037); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node21053"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>, jnn(GD0Action0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node21053"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21100) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("21100")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21100, jnn(GD0Action0GDNodes.getInstance()).NODE_21100); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21224) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("21224")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21224, jnn(GD0Action0GDNodes.getInstance()).NODE_21224); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21272) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("21272")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21272, jnn(GD0Action0GDNodes.getInstance()).NODE_21272); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21290) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("21290")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21290, jnn(GD0Action0GDNodes.getInstance()).NODE_21290); if (JThrowable.pending !== null) break;
            jnn(this.logUtil).putF(jnn(this.commonStrings).END, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Canvas
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.json.me.JSONTokener
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.canvas.GameGlobalsFactory
// import org.allbinary.game.commands.GameCommandsFactory
// import org.allbinary.game.GDGameCommandFactory
// import org.allbinary.game.GameInfo
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.GDStructure
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas
// import org.allbinary.game.input.GameInputProcessor
// import org.allbinary.game.input.InputFactory
// import org.allbinary.game.input.event.GameKeyEvent
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layout.GDObjectFactory
// import org.allbinary.game.layer.GDGameLayerFactory
// import org.allbinary.game.layer.identification.GroupLayerManagerListener
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layer.GDPrimitiveDrawing
// import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawing
// import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnly
// import org.allbinary.game.layer.GDPrimitiveDrawingLinesOnlyAnimationFactory
// import org.allbinary.game.layer.GDPrimitiveDrawingAnimationFactory
// import org.allbinary.game.layer.GDRectOnlyPrimitiveDrawingAnimationFactory
// import org.allbinary.game.physics.velocity.DragVelocityBehavior
// import org.allbinary.game.physics.velocity.NoDragVelocityBehavior
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.game.score.BasicHighScoresFactory
// import org.allbinary.game.score.HighScore
// import org.allbinary.game.score.HighScoreNamePersistanceSingleton
// import org.allbinary.game.score.HighScores
// import org.allbinary.game.score.HighScoresHelperBase
// import org.allbinary.game.score.HighScoresResultsListener
// import org.allbinary.game.score.displayable.HighScoreUtil
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.Rectangle
// import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
// import org.allbinary.graphics.color.BasicColor
// import org.allbinary.graphics.color.SmallBasicColorCacheFactory
// import org.allbinary.graphics.color.BasicColorUtil
// import org.allbinary.graphics.displayable.MyCanvas
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.graphics.displayable.command.MyCommandsFactory
// import org.allbinary.input.event.VirtualKeyboardEventHandler
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.layer.AllBinaryLayerManager
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.io.file.FileSystem
// import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// import org.allbinary.media.audio.Sound
// import org.allbinary.math.NoDecimalTrigTable
// import org.allbinary.time.GameTickTimeDelayHelper
// import org.allbinary.time.GameTickTimeDelayHelperFactory
// import org.allbinary.time.TimeDelayHelper
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil
// import org.allbinary.media.audio.PlayerComposite
// import org.allbinary.thread.SecondaryThreadPool
// import org.allbinary.game.layer.behavior.GDBehaviorUtil
// import org.allbinary.game.layer.behavior.PathFindingBehavior
// import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
// import org.allbinary.thread.PathFindingThreadPool
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.game.canvas.node.action.GD1Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD1Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD1Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD1Action0GDNodes
// import org.allbinary.game.canvas.node.action.GD1Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD1Action1GDNodes
// import org.allbinary.game.canvas.node.action.GD1Action0GDNodes

//LayoutAction name=Title
@global export class GD1SpecialAnimationActionGDNodes extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationActionGDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1SpecialAnimationActionGDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1SpecialAnimationActionGDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1SpecialAnimationActionGDNodes.jclinitDone = true;
        GD1SpecialAnimationActionGDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1SpecialAnimationActionGDNodes.jclinit();
        return GD1SpecialAnimationActionGDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1SpecialAnimationActionGDNodes.jclinit();
        GD1SpecialAnimationActionGDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1SpecialAnimationActionGDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    abeClientInformation: AbeClientInformationInterface | null = null;

    jfields_GD1SpecialAnimationActionGDNodes(): void {
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.abeClientInformation = changetype&lt;AbeClientInformationInterface | null&gt;(GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);
    }
    

    static getInstance(): GD1SpecialAnimationActionGDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD1SpecialAnimationActionGDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1SpecialAnimationActionGDNodes().jinit_GD1SpecialAnimationActionGDNodes_0(); if (JThrowable.pending !== null) return null; GD1SpecialAnimationActionGDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1SpecialAnimationActionGDNodes | null&gt;(GD1SpecialAnimationActionGDNodes.instance);
    }
    

    jinit_GD1SpecialAnimationActionGDNodes_0(): GD1SpecialAnimationActionGDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD1SpecialAnimationActionGDNodes(); if (JThrowable.pending !== null) return this;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
            let scale: f32 = jnn(GD1LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = jnn(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0)); if (JThrowable.pending !== null) break;
            let globalImageResources: GDGlobalSpecialAnimationImageResources | null = GDGlobalSpecialAnimationImageResources.getInstanceOrCreate(); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22266) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("22266")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22266, jnn(GD1Action1GDNodes.getInstance()).NODE_22266); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22284) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("22284")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22284, jnn(GD1Action0GDNodes.getInstance()).NODE_22284); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22302) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("22302")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22302, jnn(GD1Action0GDNodes.getInstance()).NODE_22302); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22320) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("22320")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22320, jnn(GD1Action0GDNodes.getInstance()).NODE_22320); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22338) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("22338")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22338, jnn(GD1Action1GDNodes.getInstance()).NODE_22338); if (JThrowable.pending !== null) break;
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22406) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("22406")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22406, jnn(GD1Action1GDNodes.getInstance()).NODE_22406); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22440) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("22440")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22440, jnn(GD1Action0GDNodes.getInstance()).NODE_22440); if (JThrowable.pending !== null) break;
            jnn(this.logUtil).putF(jnn(this.commonStrings).END, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return this;
        } if (JThrowable.pending !== null) return this;
        return this;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
