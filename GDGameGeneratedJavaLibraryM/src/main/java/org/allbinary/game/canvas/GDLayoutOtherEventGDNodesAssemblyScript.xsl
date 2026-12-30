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
<xsl:variable name="node17091" select="number(substring(generate-id($events[1]),2)) - 65536"/>
<xsl:variable name="node17114" select="number(substring(generate-id($events[2]),2)) - 65536"/>
<xsl:variable name="node17416" select="number(substring(generate-id($events[5]),2)) - 65536"/>
<xsl:variable name="node17461" select="number(substring(generate-id($events[6]),2)) - 65536"/>
<xsl:variable name="node17506" select="number(substring(generate-id($events[7]),2)) - 65536"/>
<xsl:variable name="node17551" select="number(substring(generate-id($events[8]),2)) - 65536"/>
<xsl:variable name="node17626" select="number(substring(generate-id($events[10]),2)) - 65536"/>
<xsl:variable name="node19536" select="number(substring(generate-id($conditions[27]),2)) - 65536"/>
<xsl:variable name="node21119" select="number(substring(generate-id($actions[124]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutOtherEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDGameLayerFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layout.GDObjectStrings
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.CollidableCompositeLayer
// import org.allbinary.game.layer.identification.GroupLayerManagerListener
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.io.file.FileSystem
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD0BuiltIn1GDNodes

//LayoutOtherEvent name=Phase1
@global export class GD0SpecialAnimationOtherEventGDNodes extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationOtherEventGDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0SpecialAnimationOtherEventGDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0SpecialAnimationOtherEventGDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0SpecialAnimationOtherEventGDNodes.jclinitDone = true;
        GD0SpecialAnimationOtherEventGDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0SpecialAnimationOtherEventGDNodes.jclinit();
        return GD0SpecialAnimationOtherEventGDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0SpecialAnimationOtherEventGDNodes.jclinit();
        GD0SpecialAnimationOtherEventGDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0SpecialAnimationOtherEventGDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    objectStrings: GDObjectStrings | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD0GDObjectsFactory | null = null;
    imageResources: GD0SpecialAnimationImageResources | null = null;
    resources: GD0SpecialAnimationGDResources | null = null;

    jfields_GD0SpecialAnimationOtherEventGDNodes(): void {
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.objectStrings = GDObjectStrings.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
    this.imageResources = GD0SpecialAnimationImageResources.getInstance();
    this.resources = GD0SpecialAnimationGDResources.getInstance();
    }
    

    static getInstance(): GD0SpecialAnimationOtherEventGDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD0SpecialAnimationOtherEventGDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0SpecialAnimationOtherEventGDNodes().jinit_GD0SpecialAnimationOtherEventGDNodes_0(); if (JThrowable.pending !== null) return null; GD0SpecialAnimationOtherEventGDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0SpecialAnimationOtherEventGDNodes | null&gt;(GD0SpecialAnimationOtherEventGDNodes.instance);
    }
    

    jinit_GD0SpecialAnimationOtherEventGDNodes_0(): GD0SpecialAnimationOtherEventGDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD0SpecialAnimationOtherEventGDNodes(); if (JThrowable.pending !== null) return this;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
            let scale: f32 = jnn(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17091"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17091"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17114"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17114"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17416"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17416"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17461"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17461"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17506"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17506"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17551"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17551"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node17626"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node17626"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17688) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("17688")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17688, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_17688); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17722) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("17722")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17722, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_17722); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17773) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("17773")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17773, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_17773); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17831) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("17831")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17831, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_17831); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17859) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("17859")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17859, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_17859); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17910) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("17910")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17910, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_17910); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17956) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("17956")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17956, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_17956); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17979) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("17979")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_17979, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_17979); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18127) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18127")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18127, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_18127); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18188) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18188")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18188, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_18188); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18241) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18241")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18241, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_18241); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18301) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18301")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18301, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_18301); if (JThrowable.pending !== null) break;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18375) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18375")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18375, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_18375); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18397) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18397")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18397, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_18397); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18456) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18456")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18456, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_18456); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18551) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18551")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18551, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_18551); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18610) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18610")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18610, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_18610); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18701) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18701")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18701, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_18701); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18711) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18711")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18711, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_18711); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18770) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18770")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18770, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_18770); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18890) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18890")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18890, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_18890); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18965) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18965")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18965, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_18965); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18970) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("18970")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_18970, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_18970); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19029) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19029")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19029, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_19029); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19072) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19072")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19072, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_19072); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19166) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19166")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19166, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_19166); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19236) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19236")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19236, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_19236); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19296) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19296")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19296, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_19296); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19356) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19356")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19356, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_19356); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19416) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19416")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19416, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_19416); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19476) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19476")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19476, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_19476); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node19536"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node19536"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19559) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19559")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19559, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_19559); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19652) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19652")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19652, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_19652); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19676) != null) { if (JThrowable.pending !== null) break;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19676")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19676, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_19676); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19719) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19719")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19719, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_19719); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19743) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19743")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19743, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_19743); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19786) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19786")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19786, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_19786); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19810) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19810")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19810, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_19810); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19883) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19883")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19883, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_19883); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19906) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19906")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19906, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_19906); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19925) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19925")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19925, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_19925); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19968) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19968")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19968, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_19968); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19987) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("19987")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_19987, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_19987); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20030) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20030")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20030, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_20030); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20049) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20049")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20049, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_20049); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20121) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20121")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20121, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_20121); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20144) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20144")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20144, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_20144); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20258) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20258")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20258, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_20258); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20354) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20354")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20354, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_20354); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20432) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20432")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20432, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_20432); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20455) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20455")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20455, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_20455); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20497) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20497")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20497, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_20497); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20520) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20520")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20520, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_20520); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20543) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20543")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20543, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_20543); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20603) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20603")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20603, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_20603); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20699) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20699")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20699, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_20699); if (JThrowable.pending !== null) break;
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20722) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20722")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20722, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_20722); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20744) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20744")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20744, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_20744); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20805) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20805")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20805, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_20805); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20828) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20828")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20828, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_20828); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20877) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20877")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20877, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_20877); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20991) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("20991")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_20991, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_20991); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21014) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("21014")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21014, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_21014); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21072) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("21072")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21072, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_21072); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21095) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("21095")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21095, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_21095); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("</xsl:text><xsl:value-of select="$node21119"/><xsl:text>")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_</xsl:text><xsl:value-of select="$node21119"/><xsl:text>); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21172) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("21172")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21172, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_21172); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21241) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("21241")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21241, jnn(GD0BuiltIn0GDNodes.getInstance()).NODE_21241); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21267) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("21267")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_21267, jnn(GD0BuiltIn1GDNodes.getInstance()).NODE_21267); if (JThrowable.pending !== null) break;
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

<xsl:template name="fragment5">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import javax.microedition.lcdui.Image
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layer.GDGameLayerFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layout.GDObjectStrings
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.CollidableCompositeLayer
// import org.allbinary.game.layer.identification.GroupLayerManagerListener
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.input.motion.gesture.MotionGestureInput
// import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.io.file.FileSystem
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes
// import org.allbinary.game.canvas.node.builtin.GD1BuiltIn1GDNodes
// import org.allbinary.game.canvas.node.builtin.GD1BuiltIn0GDNodes

//LayoutOtherEvent name=Title
@global export class GD1SpecialAnimationOtherEventGDNodes extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationOtherEventGDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1SpecialAnimationOtherEventGDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1SpecialAnimationOtherEventGDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1SpecialAnimationOtherEventGDNodes.jclinitDone = true;
        GD1SpecialAnimationOtherEventGDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1SpecialAnimationOtherEventGDNodes.jclinit();
        return GD1SpecialAnimationOtherEventGDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1SpecialAnimationOtherEventGDNodes.jclinit();
        GD1SpecialAnimationOtherEventGDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1SpecialAnimationOtherEventGDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    objectStrings: GDObjectStrings | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD1GDObjectsFactory | null = null;
    imageResources: GD1SpecialAnimationImageResources | null = null;
    resources: GD1SpecialAnimationGDResources | null = null;

    jfields_GD1SpecialAnimationOtherEventGDNodes(): void {
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.objectStrings = GDObjectStrings.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.globals = GD1SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD1GDObjectsFactory.getInstance();
    this.imageResources = GD1SpecialAnimationImageResources.getInstance();
    this.resources = GD1SpecialAnimationGDResources.getInstance();
    }
    

    static getInstance(): GD1SpecialAnimationOtherEventGDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD1SpecialAnimationOtherEventGDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1SpecialAnimationOtherEventGDNodes().jinit_GD1SpecialAnimationOtherEventGDNodes_0(); if (JThrowable.pending !== null) return null; GD1SpecialAnimationOtherEventGDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1SpecialAnimationOtherEventGDNodes | null&gt;(GD1SpecialAnimationOtherEventGDNodes.instance);
    }
    

    jinit_GD1SpecialAnimationOtherEventGDNodes_0(): GD1SpecialAnimationOtherEventGDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD1SpecialAnimationOtherEventGDNodes(); if (JThrowable.pending !== null) return this;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
            let scale: f32 = jnn(GD1LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = jnn(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0)); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22250) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("22250")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22250, jnn(GD1BuiltIn0GDNodes.getInstance()).NODE_22250); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22387) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("22387")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22387, jnn(GD1BuiltIn1GDNodes.getInstance()).NODE_22387); if (JThrowable.pending !== null) break;
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22424) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("22424")); break; }
            } if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_22424, jnn(GD1BuiltIn0GDNodes.getInstance()).NODE_22424); if (JThrowable.pending !== null) break;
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
