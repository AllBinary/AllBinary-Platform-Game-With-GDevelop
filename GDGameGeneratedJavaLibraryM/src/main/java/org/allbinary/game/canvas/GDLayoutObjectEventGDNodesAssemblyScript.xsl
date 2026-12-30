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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutObjectEventGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layout.GDObjectStrings
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.CollidableCompositeLayer
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.game.layout.GDUtil

//LayoutObjectEvent name=Phase1
@global export class GD0SpecialAnimationObjectEventGDNodes extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationObjectEventGDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0SpecialAnimationObjectEventGDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0SpecialAnimationObjectEventGDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0SpecialAnimationObjectEventGDNodes.jclinitDone = true;
        GD0SpecialAnimationObjectEventGDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0SpecialAnimationObjectEventGDNodes.jclinit();
        return GD0SpecialAnimationObjectEventGDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0SpecialAnimationObjectEventGDNodes.jclinit();
        GD0SpecialAnimationObjectEventGDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0SpecialAnimationObjectEventGDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    objectStrings: GDObjectStrings | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;

    jfields_GD0SpecialAnimationObjectEventGDNodes(): void {
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.objectStrings = GDObjectStrings.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    }
    

    static getInstance(): GD0SpecialAnimationObjectEventGDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD0SpecialAnimationObjectEventGDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0SpecialAnimationObjectEventGDNodes().jinit_GD0SpecialAnimationObjectEventGDNodes_0(); if (JThrowable.pending !== null) return null; GD0SpecialAnimationObjectEventGDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0SpecialAnimationObjectEventGDNodes | null&gt;(GD0SpecialAnimationObjectEventGDNodes.instance);
    }
    

    jinit_GD0SpecialAnimationObjectEventGDNodes_0(): GD0SpecialAnimationObjectEventGDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD0SpecialAnimationObjectEventGDNodes(); if (JThrowable.pending !== null) return this;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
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

<xsl:template name="fragment1">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layout.GDObjectStrings
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.CollidableCompositeLayer
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.game.layout.GDUtil

//LayoutObjectEvent name=Title
@global export class GD1SpecialAnimationObjectEventGDNodes extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationObjectEventGDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1SpecialAnimationObjectEventGDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1SpecialAnimationObjectEventGDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1SpecialAnimationObjectEventGDNodes.jclinitDone = true;
        GD1SpecialAnimationObjectEventGDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1SpecialAnimationObjectEventGDNodes.jclinit();
        return GD1SpecialAnimationObjectEventGDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1SpecialAnimationObjectEventGDNodes.jclinit();
        GD1SpecialAnimationObjectEventGDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1SpecialAnimationObjectEventGDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    gameTickDisplayInfoSingleton: GameTickDisplayInfoSingleton | null = null;
    smallIntegerSingletonFactory: SmallIntegerSingletonFactory | null = null;
    objectStrings: GDObjectStrings | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;

    jfields_GD1SpecialAnimationObjectEventGDNodes(): void {
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton.getInstance();
    this.smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
    this.objectStrings = GDObjectStrings.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.globals = GD1SpecialAnimationGlobals.getInstance();
    }
    

    static getInstance(): GD1SpecialAnimationObjectEventGDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD1SpecialAnimationObjectEventGDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1SpecialAnimationObjectEventGDNodes().jinit_GD1SpecialAnimationObjectEventGDNodes_0(); if (JThrowable.pending !== null) return null; GD1SpecialAnimationObjectEventGDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1SpecialAnimationObjectEventGDNodes | null&gt;(GD1SpecialAnimationObjectEventGDNodes.instance);
    }
    

    jinit_GD1SpecialAnimationObjectEventGDNodes_0(): GD1SpecialAnimationObjectEventGDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD1SpecialAnimationObjectEventGDNodes(); if (JThrowable.pending !== null) return this;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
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
