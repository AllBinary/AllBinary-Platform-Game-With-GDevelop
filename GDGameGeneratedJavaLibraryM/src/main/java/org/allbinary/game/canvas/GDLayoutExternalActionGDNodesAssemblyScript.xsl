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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutExternalActionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,Enemy,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.json.me.JSONTokener
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.GDStructure
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.behavior.GDBehaviorUtil
// import org.allbinary.game.layer.behavior.PathFindingBehavior
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.time.GameTickTimeDelayHelper
// import org.allbinary.time.GameTickTimeDelayHelperFactory
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.media.audio.PlayerComposite
// import org.allbinary.media.audio.Sound
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.thread.PathFindingThreadPool
// import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// import org.allbinary.game.layout.GDUtil

//LayoutExternalAction name=Phase1
@global export class GD0SpecialAnimationExternalActionGDNodes extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0SpecialAnimationExternalActionGDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0SpecialAnimationExternalActionGDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0SpecialAnimationExternalActionGDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0SpecialAnimationExternalActionGDNodes.jclinitDone = true;
        GD0SpecialAnimationExternalActionGDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0SpecialAnimationExternalActionGDNodes.jclinit();
        return GD0SpecialAnimationExternalActionGDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0SpecialAnimationExternalActionGDNodes.jclinit();
        GD0SpecialAnimationExternalActionGDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0SpecialAnimationExternalActionGDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    abeClientInformation: AbeClientInformationInterface | null = null;

    jfields_GD0SpecialAnimationExternalActionGDNodes(): void {
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.abeClientInformation = changetype&lt;AbeClientInformationInterface | null&gt;(GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);
    }
    

    static getInstance(): GD0SpecialAnimationExternalActionGDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD0SpecialAnimationExternalActionGDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0SpecialAnimationExternalActionGDNodes().jinit_GD0SpecialAnimationExternalActionGDNodes_0(); if (JThrowable.pending !== null) return null; GD0SpecialAnimationExternalActionGDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0SpecialAnimationExternalActionGDNodes | null&gt;(GD0SpecialAnimationExternalActionGDNodes.instance);
    }
    

    jinit_GD0SpecialAnimationExternalActionGDNodes_0(): GD0SpecialAnimationExternalActionGDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD0SpecialAnimationExternalActionGDNodes(); if (JThrowable.pending !== null) return this;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
            let scale: f32 = jnn(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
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
// import org.json.me.JSONTokener
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.GDStructure
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.layout.GDObject
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.behavior.GDBehaviorUtil
// import org.allbinary.game.layer.behavior.PathFindingBehavior
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.time.GameTickTimeDelayHelper
// import org.allbinary.time.GameTickTimeDelayHelperFactory
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.media.audio.PlayerComposite
// import org.allbinary.media.audio.Sound
// import org.allbinary.logic.math.SmallIntegerSingletonFactory
// import org.allbinary.thread.PathFindingThreadPool
// import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
// import org.allbinary.game.layout.GDUtil

//LayoutExternalAction name=Title
@global export class GD1SpecialAnimationExternalActionGDNodes extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1SpecialAnimationExternalActionGDNodes";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1SpecialAnimationExternalActionGDNodes.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1SpecialAnimationExternalActionGDNodes.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1SpecialAnimationExternalActionGDNodes.jclinitDone = true;
        GD1SpecialAnimationExternalActionGDNodes.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1SpecialAnimationExternalActionGDNodes.jclinit();
        return GD1SpecialAnimationExternalActionGDNodes.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1SpecialAnimationExternalActionGDNodes.jclinit();
        GD1SpecialAnimationExternalActionGDNodes.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1SpecialAnimationExternalActionGDNodes.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;
    abeClientInformation: AbeClientInformationInterface | null = null;

    jfields_GD1SpecialAnimationExternalActionGDNodes(): void {
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    this.abeClientInformation = changetype&lt;AbeClientInformationInterface | null&gt;(GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION);
    }
    

    static getInstance(): GD1SpecialAnimationExternalActionGDNodes | null {
        if (JThrowable.pending !== null) return null;
        if (GD1SpecialAnimationExternalActionGDNodes.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1SpecialAnimationExternalActionGDNodes().jinit_GD1SpecialAnimationExternalActionGDNodes_0(); if (JThrowable.pending !== null) return null; GD1SpecialAnimationExternalActionGDNodes.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1SpecialAnimationExternalActionGDNodes | null&gt;(GD1SpecialAnimationExternalActionGDNodes.instance);
    }
    

    jinit_GD1SpecialAnimationExternalActionGDNodes_0(): GD1SpecialAnimationExternalActionGDNodes {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance());
        this.jfields_GD1SpecialAnimationExternalActionGDNodes(); if (JThrowable.pending !== null) return this;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
            let scale: f32 = jnn(GD1LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = jnn(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0)); if (JThrowable.pending !== null) break;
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
