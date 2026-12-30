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
<xsl:variable name="item" select="$scene/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=5"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=6"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=7"><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=8"><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment10"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment11"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment12"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment13"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil

//CreateInstance name=Phase1
@global export class GD0Game0CreateInstance extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0Game0CreateInstance";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0Game0CreateInstance.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0Game0CreateInstance.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0Game0CreateInstance.jclinitDone = true;
        GD0Game0CreateInstance.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0Game0CreateInstance.jclinit();
        return GD0Game0CreateInstance.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0Game0CreateInstance.jclinit();
        GD0Game0CreateInstance.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0Game0CreateInstance.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD0GDObjectsFactory | null = null;

    jfields_GD0Game0CreateInstance(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
    }
    

    static getInstance(): GD0Game0CreateInstance | null {
        if (JThrowable.pending !== null) return null;
        if (GD0Game0CreateInstance.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0Game0CreateInstance().jinit_GD0Game0CreateInstance_0(); if (JThrowable.pending !== null) return null; GD0Game0CreateInstance.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0Game0CreateInstance | null&gt;(GD0Game0CreateInstance.instance);
    }
    

    jinit_GD0Game0CreateInstance_0(): GD0Game0CreateInstance {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD0Game0CreateInstance();
        return this;
    }
    

    init(imageResources: GD0SpecialAnimationImageResources | null, resources: GD0SpecialAnimationGDResources | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let scale: f32 = jnn(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
            let baseLayerScale: f32 = scale;
            let abToGBUtil: ABToGBUtil | null = ABToGBUtil.getInstance(); if (JThrowable.pending !== null) break;
            let allBinaryGameLayerManager: AllBinaryGameLayerManager | null = jnn(abToGBUtil).allBinaryGameLayerManager; if (JThrowable.pending !== null) break;
            if (true) {
                let width: i32 = (&lt;i32&gt;(jnn(jnn(imageResources).ShipRectangle).getWidth())); if (JThrowable.pending !== null) break;
                let height: i32 = jnn(jnn(imageResources).ShipRectangle).getHeight(); if (JThrowable.pending !== null) break;
                let customScale: f32 = (&lt;f32&gt;1.0);
                let tempX: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) * baseLayerScale;
                let tempY: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) * baseLayerScale;
                let ShipX: i32 = JMath.toInt(tempX);
                let ShipY: i32 = JMath.toInt(tempY);
                if (jnn(jnn(this.globals).ShipGDGameLayerList).objectArray == jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                    jnn(jnn(this.globals).ShipGDGameLayerList).ensureCapacity(1); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                let Ship: Ship | null = changetype&lt;Ship | null&gt;(jnn(jnn(this.gdObjectsFactory).ShipGDObjectFactory).get(width, height, jnn(this.globals).SHIP_OBJECT_NAME)); if (JThrowable.pending !== null) break;
                { const jarg1 = jnn(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) break; jnn(Ship).set_4_Stringintintint(jarg1, ShipX, ShipY, 201); } if (JThrowable.pending !== null) break;
                jnn(Ship).customScale = customScale; if (JThrowable.pending !== null) break;
                let index: i32 = jnn(jnn(this.globals).ShipGDGameLayerList).size(); if (JThrowable.pending !== null) break;
                let stringBuilder: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) break;
                let ShipGDGameLayer: GDGameLayer | null = jnn(jnn(resources).ShipGDGameLayerFactory).create(0, JObject.jtoString(jnn(jnn(jnn(stringBuilder).append(jnn(this.globals).SHIP_OBJECT_NAME)).append(jnn(CommonSeps.getInstance()).UNDERSCORE)).appendint(index)), Ship, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS); if (JThrowable.pending !== null) break;
                jnn(ShipGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).ShipGDGameLayerList).add(ShipGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).ShipGDInstanceGDGameLayerList).add(ShipGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(ShipGDGameLayer).updateGDObject(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                jnn(allBinaryGameLayerManager).insert(ShipGDGameLayer); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil

//CreateInstance name=Phase1
@global export class GD0Game1CreateInstance extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0Game1CreateInstance";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0Game1CreateInstance.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0Game1CreateInstance.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0Game1CreateInstance.jclinitDone = true;
        GD0Game1CreateInstance.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0Game1CreateInstance.jclinit();
        return GD0Game1CreateInstance.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0Game1CreateInstance.jclinit();
        GD0Game1CreateInstance.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0Game1CreateInstance.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD0GDObjectsFactory | null = null;

    jfields_GD0Game1CreateInstance(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
    }
    

    static getInstance(): GD0Game1CreateInstance | null {
        if (JThrowable.pending !== null) return null;
        if (GD0Game1CreateInstance.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0Game1CreateInstance().jinit_GD0Game1CreateInstance_0(); if (JThrowable.pending !== null) return null; GD0Game1CreateInstance.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0Game1CreateInstance | null&gt;(GD0Game1CreateInstance.instance);
    }
    

    jinit_GD0Game1CreateInstance_0(): GD0Game1CreateInstance {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD0Game1CreateInstance();
        return this;
    }
    

    init(imageResources: GD0SpecialAnimationImageResources | null, resources: GD0SpecialAnimationGDResources | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let scale: f32 = jnn(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
            let baseLayerScale: f32 = scale;
            let abToGBUtil: ABToGBUtil | null = ABToGBUtil.getInstance(); if (JThrowable.pending !== null) break;
            let allBinaryGameLayerManager: AllBinaryGameLayerManager | null = jnn(abToGBUtil).allBinaryGameLayerManager; if (JThrowable.pending !== null) break;
            if (true) {
                let width: i32 = 128;
                let height: i32 = 128;
                let customScale: f32 = (&lt;f32&gt;1.0);
                let tempX: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) * baseLayerScale;
                let tempY: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) * baseLayerScale;
                let LeftX: i32 = JMath.toInt(tempX);
                let LeftY: i32 = JMath.toInt(tempY);
                if (jnn(jnn(this.globals).LeftGDGameLayerList).objectArray == jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                    jnn(jnn(this.globals).LeftGDGameLayerList).ensureCapacity(1); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                let Left: Left | null = changetype&lt;Left | null&gt;(jnn(jnn(this.gdObjectsFactory).LeftGDObjectFactory).get(width, height, jnn(this.globals).LEFT_OBJECT_NAME)); if (JThrowable.pending !== null) break;
                { const jarg1 = jnn(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) break; jnn(Left).set_4_Stringintintint(jarg1, LeftX, LeftY, 604); } if (JThrowable.pending !== null) break;
                jnn(Left).customScale = customScale; if (JThrowable.pending !== null) break;
                let index: i32 = jnn(jnn(this.globals).LeftGDGameLayerList).size(); if (JThrowable.pending !== null) break;
                let stringBuilder: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) break;
                let LeftGDGameLayer: GDGameLayer | null = jnn(jnn(resources).LeftGDGameLayerFactory).create(0, JObject.jtoString(jnn(jnn(jnn(stringBuilder).append(jnn(this.globals).LEFT_OBJECT_NAME)).append(jnn(CommonSeps.getInstance()).UNDERSCORE)).appendint(index)), Left, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS); if (JThrowable.pending !== null) break;
                jnn(LeftGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).LeftGDGameLayerList).add(LeftGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).LeftGDInstanceGDGameLayerList).add(LeftGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(LeftGDGameLayer).updateGDObject(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                jnn(allBinaryGameLayerManager).insert(LeftGDGameLayer); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil

//CreateInstance name=Phase1
@global export class GD0Game2CreateInstance extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0Game2CreateInstance";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0Game2CreateInstance.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0Game2CreateInstance.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0Game2CreateInstance.jclinitDone = true;
        GD0Game2CreateInstance.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0Game2CreateInstance.jclinit();
        return GD0Game2CreateInstance.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0Game2CreateInstance.jclinit();
        GD0Game2CreateInstance.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0Game2CreateInstance.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD0GDObjectsFactory | null = null;

    jfields_GD0Game2CreateInstance(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
    }
    

    static getInstance(): GD0Game2CreateInstance | null {
        if (JThrowable.pending !== null) return null;
        if (GD0Game2CreateInstance.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0Game2CreateInstance().jinit_GD0Game2CreateInstance_0(); if (JThrowable.pending !== null) return null; GD0Game2CreateInstance.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0Game2CreateInstance | null&gt;(GD0Game2CreateInstance.instance);
    }
    

    jinit_GD0Game2CreateInstance_0(): GD0Game2CreateInstance {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD0Game2CreateInstance();
        return this;
    }
    

    init(imageResources: GD0SpecialAnimationImageResources | null, resources: GD0SpecialAnimationGDResources | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let scale: f32 = jnn(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
            let baseLayerScale: f32 = scale;
            let abToGBUtil: ABToGBUtil | null = ABToGBUtil.getInstance(); if (JThrowable.pending !== null) break;
            let allBinaryGameLayerManager: AllBinaryGameLayerManager | null = jnn(abToGBUtil).allBinaryGameLayerManager; if (JThrowable.pending !== null) break;
            if (true) {
                let width: i32 = 128;
                let height: i32 = 128;
                let customScale: f32 = (&lt;f32&gt;1.0);
                let tempX: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) * baseLayerScale;
                let tempY: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) * baseLayerScale;
                let RightX: i32 = JMath.toInt(tempX);
                let RightY: i32 = JMath.toInt(tempY);
                if (jnn(jnn(this.globals).RightGDGameLayerList).objectArray == jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                    jnn(jnn(this.globals).RightGDGameLayerList).ensureCapacity(1); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                let Right: Right | null = changetype&lt;Right | null&gt;(jnn(jnn(this.gdObjectsFactory).RightGDObjectFactory).get(width, height, jnn(this.globals).RIGHT_OBJECT_NAME)); if (JThrowable.pending !== null) break;
                { const jarg1 = jnn(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) break; jnn(Right).set_4_Stringintintint(jarg1, RightX, RightY, 604); } if (JThrowable.pending !== null) break;
                jnn(Right).customScale = customScale; if (JThrowable.pending !== null) break;
                let index: i32 = jnn(jnn(this.globals).RightGDGameLayerList).size(); if (JThrowable.pending !== null) break;
                let stringBuilder: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) break;
                let RightGDGameLayer: GDGameLayer | null = jnn(jnn(resources).RightGDGameLayerFactory).create(0, JObject.jtoString(jnn(jnn(jnn(stringBuilder).append(jnn(this.globals).RIGHT_OBJECT_NAME)).append(jnn(CommonSeps.getInstance()).UNDERSCORE)).appendint(index)), Right, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS); if (JThrowable.pending !== null) break;
                jnn(RightGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).RightGDGameLayerList).add(RightGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).RightGDInstanceGDGameLayerList).add(RightGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(RightGDGameLayer).updateGDObject(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                jnn(allBinaryGameLayerManager).insert(RightGDGameLayer); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil

//CreateInstance name=Phase1
@global export class GD0Game3CreateInstance extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0Game3CreateInstance";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0Game3CreateInstance.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0Game3CreateInstance.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0Game3CreateInstance.jclinitDone = true;
        GD0Game3CreateInstance.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0Game3CreateInstance.jclinit();
        return GD0Game3CreateInstance.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0Game3CreateInstance.jclinit();
        GD0Game3CreateInstance.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0Game3CreateInstance.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD0GDObjectsFactory | null = null;

    jfields_GD0Game3CreateInstance(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
    }
    

    static getInstance(): GD0Game3CreateInstance | null {
        if (JThrowable.pending !== null) return null;
        if (GD0Game3CreateInstance.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0Game3CreateInstance().jinit_GD0Game3CreateInstance_0(); if (JThrowable.pending !== null) return null; GD0Game3CreateInstance.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0Game3CreateInstance | null&gt;(GD0Game3CreateInstance.instance);
    }
    

    jinit_GD0Game3CreateInstance_0(): GD0Game3CreateInstance {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD0Game3CreateInstance();
        return this;
    }
    

    init(imageResources: GD0SpecialAnimationImageResources | null, resources: GD0SpecialAnimationGDResources | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let scale: f32 = jnn(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
            let baseLayerScale: f32 = scale;
            let abToGBUtil: ABToGBUtil | null = ABToGBUtil.getInstance(); if (JThrowable.pending !== null) break;
            let allBinaryGameLayerManager: AllBinaryGameLayerManager | null = jnn(abToGBUtil).allBinaryGameLayerManager; if (JThrowable.pending !== null) break;
            if (true) {
                let width: i32 = 128;
                let height: i32 = 128;
                let customScale: f32 = (&lt;f32&gt;1.0);
                let tempX: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) * baseLayerScale;
                let tempY: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) * baseLayerScale;
                let FireX: i32 = JMath.toInt(tempX);
                let FireY: i32 = JMath.toInt(tempY);
                if (jnn(jnn(this.globals).FireGDGameLayerList).objectArray == jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                    jnn(jnn(this.globals).FireGDGameLayerList).ensureCapacity(1); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                let Fire: Fire | null = changetype&lt;Fire | null&gt;(jnn(jnn(this.gdObjectsFactory).FireGDObjectFactory).get(width, height, jnn(this.globals).FIRE_OBJECT_NAME)); if (JThrowable.pending !== null) break;
                { const jarg1 = jnn(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) break; jnn(Fire).set_4_Stringintintint(jarg1, FireX, FireY, 604); } if (JThrowable.pending !== null) break;
                jnn(Fire).customScale = customScale; if (JThrowable.pending !== null) break;
                let index: i32 = jnn(jnn(this.globals).FireGDGameLayerList).size(); if (JThrowable.pending !== null) break;
                let stringBuilder: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) break;
                let FireGDGameLayer: GDGameLayer | null = jnn(jnn(resources).FireGDGameLayerFactory).create(0, JObject.jtoString(jnn(jnn(jnn(stringBuilder).append(jnn(this.globals).FIRE_OBJECT_NAME)).append(jnn(CommonSeps.getInstance()).UNDERSCORE)).appendint(index)), Fire, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS); if (JThrowable.pending !== null) break;
                jnn(FireGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).FireGDGameLayerList).add(FireGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).FireGDInstanceGDGameLayerList).add(FireGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(FireGDGameLayer).updateGDObject(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                jnn(allBinaryGameLayerManager).insert(FireGDGameLayer); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil

//CreateInstance name=Phase1
@global export class GD0Game4CreateInstance extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0Game4CreateInstance";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0Game4CreateInstance.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0Game4CreateInstance.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0Game4CreateInstance.jclinitDone = true;
        GD0Game4CreateInstance.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0Game4CreateInstance.jclinit();
        return GD0Game4CreateInstance.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0Game4CreateInstance.jclinit();
        GD0Game4CreateInstance.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0Game4CreateInstance.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD0GDObjectsFactory | null = null;

    jfields_GD0Game4CreateInstance(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
    }
    

    static getInstance(): GD0Game4CreateInstance | null {
        if (JThrowable.pending !== null) return null;
        if (GD0Game4CreateInstance.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0Game4CreateInstance().jinit_GD0Game4CreateInstance_0(); if (JThrowable.pending !== null) return null; GD0Game4CreateInstance.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0Game4CreateInstance | null&gt;(GD0Game4CreateInstance.instance);
    }
    

    jinit_GD0Game4CreateInstance_0(): GD0Game4CreateInstance {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD0Game4CreateInstance();
        return this;
    }
    

    init(imageResources: GD0SpecialAnimationImageResources | null, resources: GD0SpecialAnimationGDResources | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let scale: f32 = jnn(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
            let baseLayerScale: f32 = scale;
            let abToGBUtil: ABToGBUtil | null = ABToGBUtil.getInstance(); if (JThrowable.pending !== null) break;
            let allBinaryGameLayerManager: AllBinaryGameLayerManager | null = jnn(abToGBUtil).allBinaryGameLayerManager; if (JThrowable.pending !== null) break;
            if (true) {
                let width: i32 = (&lt;i32&gt;(jnn(jnn(imageResources).CountRectangle).getWidth())); if (JThrowable.pending !== null) break;
                let height: i32 = jnn(jnn(imageResources).CountRectangle).getHeight(); if (JThrowable.pending !== null) break;
                let customScale: f32 = (&lt;f32&gt;1.0);
                let tempX: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) * baseLayerScale;
                let tempY: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) * baseLayerScale;
                let CountX: i32 = JMath.toInt(tempX);
                let CountY: i32 = JMath.toInt(tempY);
                if (jnn(jnn(this.globals).CountGDGameLayerList).objectArray == jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                    jnn(jnn(this.globals).CountGDGameLayerList).ensureCapacity(1); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                let Count: Count | null = changetype&lt;Count | null&gt;(jnn(jnn(this.gdObjectsFactory).CountGDObjectFactory).get(width, height, jnn(this.globals).COUNT_OBJECT_NAME)); if (JThrowable.pending !== null) break;
                { const jarg1 = jnn(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) break; jnn(Count).set_4_Stringintintint(jarg1, CountX, CountY, 202); } if (JThrowable.pending !== null) break;
                jnn(Count).customScale = customScale; if (JThrowable.pending !== null) break;
                let index: i32 = jnn(jnn(this.globals).CountGDGameLayerList).size(); if (JThrowable.pending !== null) break;
                let stringBuilder: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) break;
                let CountGDGameLayer: GDGameLayer | null = jnn(jnn(resources).CountGDGameLayerFactory).create(0, JObject.jtoString(jnn(jnn(jnn(stringBuilder).append(jnn(this.globals).COUNT_OBJECT_NAME)).append(jnn(CommonSeps.getInstance()).UNDERSCORE)).appendint(index)), Count, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS); if (JThrowable.pending !== null) break;
                jnn(CountGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).CountGDGameLayerList).add(CountGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).CountGDInstanceGDGameLayerList).add(CountGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(CountGDGameLayer).updateGDObject(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                jnn(allBinaryGameLayerManager).insert(CountGDGameLayer); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil

//CreateInstance name=Phase1
@global export class GD0Game5CreateInstance extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0Game5CreateInstance";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0Game5CreateInstance.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0Game5CreateInstance.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0Game5CreateInstance.jclinitDone = true;
        GD0Game5CreateInstance.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0Game5CreateInstance.jclinit();
        return GD0Game5CreateInstance.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0Game5CreateInstance.jclinit();
        GD0Game5CreateInstance.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0Game5CreateInstance.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD0GDObjectsFactory | null = null;

    jfields_GD0Game5CreateInstance(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
    }
    

    static getInstance(): GD0Game5CreateInstance | null {
        if (JThrowable.pending !== null) return null;
        if (GD0Game5CreateInstance.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0Game5CreateInstance().jinit_GD0Game5CreateInstance_0(); if (JThrowable.pending !== null) return null; GD0Game5CreateInstance.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0Game5CreateInstance | null&gt;(GD0Game5CreateInstance.instance);
    }
    

    jinit_GD0Game5CreateInstance_0(): GD0Game5CreateInstance {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD0Game5CreateInstance();
        return this;
    }
    

    init(imageResources: GD0SpecialAnimationImageResources | null, resources: GD0SpecialAnimationGDResources | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let scale: f32 = jnn(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
            let baseLayerScale: f32 = scale;
            let abToGBUtil: ABToGBUtil | null = ABToGBUtil.getInstance(); if (JThrowable.pending !== null) break;
            let allBinaryGameLayerManager: AllBinaryGameLayerManager | null = jnn(abToGBUtil).allBinaryGameLayerManager; if (JThrowable.pending !== null) break;
            if (true) {
                let width: i32 = 89;
                let height: i32 = 20;
                let customScale: f32 = (&lt;f32&gt;1.0);
                let tempX: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) * baseLayerScale;
                let tempY: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) * baseLayerScale;
                let ScoreNUMX: i32 = JMath.toInt(tempX);
                let ScoreNUMY: i32 = JMath.toInt(tempY);
                if (jnn(jnn(this.globals).ScoreNUMGDGameLayerList).objectArray == jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                    jnn(jnn(this.globals).ScoreNUMGDGameLayerList).ensureCapacity(1); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                let ScoreNUM: ScoreNUM | null = changetype&lt;ScoreNUM | null&gt;(jnn(jnn(this.gdObjectsFactory).ScoreNUMGDObjectFactory).get(width, height, jnn(this.globals).SCORENUM_OBJECT_NAME)); if (JThrowable.pending !== null) break;
                { const jarg1 = jnn(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) break; jnn(ScoreNUM).set_4_Stringintintint(jarg1, ScoreNUMX, ScoreNUMY, 202); } if (JThrowable.pending !== null) break;
                jnn(ScoreNUM).customScale = customScale; if (JThrowable.pending !== null) break;
                let index: i32 = jnn(jnn(this.globals).ScoreNUMGDGameLayerList).size(); if (JThrowable.pending !== null) break;
                let stringBuilder: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) break;
                let ScoreNUMGDGameLayer: GDGameLayer | null = jnn(jnn(resources).ScoreNUMGDGameLayerFactory).create(0, JObject.jtoString(jnn(jnn(jnn(stringBuilder).append(jnn(this.globals).SCORENUM_OBJECT_NAME)).append(jnn(CommonSeps.getInstance()).UNDERSCORE)).appendint(index)), ScoreNUM, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS); if (JThrowable.pending !== null) break;
                jnn(ScoreNUMGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).ScoreNUMGDGameLayerList).add(ScoreNUMGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).ScoreNUMGDInstanceGDGameLayerList).add(ScoreNUMGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(ScoreNUMGDGameLayer).updateGDObject(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                jnn(allBinaryGameLayerManager).insert(ScoreNUMGDGameLayer); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil

//CreateInstance name=Phase1
@global export class GD0Game6CreateInstance extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0Game6CreateInstance";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0Game6CreateInstance.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0Game6CreateInstance.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0Game6CreateInstance.jclinitDone = true;
        GD0Game6CreateInstance.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0Game6CreateInstance.jclinit();
        return GD0Game6CreateInstance.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0Game6CreateInstance.jclinit();
        GD0Game6CreateInstance.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0Game6CreateInstance.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD0GDObjectsFactory | null = null;

    jfields_GD0Game6CreateInstance(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
    }
    

    static getInstance(): GD0Game6CreateInstance | null {
        if (JThrowable.pending !== null) return null;
        if (GD0Game6CreateInstance.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0Game6CreateInstance().jinit_GD0Game6CreateInstance_0(); if (JThrowable.pending !== null) return null; GD0Game6CreateInstance.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0Game6CreateInstance | null&gt;(GD0Game6CreateInstance.instance);
    }
    

    jinit_GD0Game6CreateInstance_0(): GD0Game6CreateInstance {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD0Game6CreateInstance();
        return this;
    }
    

    init(imageResources: GD0SpecialAnimationImageResources | null, resources: GD0SpecialAnimationGDResources | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let scale: f32 = jnn(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
            let baseLayerScale: f32 = scale;
            let abToGBUtil: ABToGBUtil | null = ABToGBUtil.getInstance(); if (JThrowable.pending !== null) break;
            let allBinaryGameLayerManager: AllBinaryGameLayerManager | null = jnn(abToGBUtil).allBinaryGameLayerManager; if (JThrowable.pending !== null) break;
            if (true) {
                let width: i32 = (&lt;i32&gt;(jnn(jnn(imageResources).ScoreTEXTRectangle).getWidth())); if (JThrowable.pending !== null) break;
                let height: i32 = jnn(jnn(imageResources).ScoreTEXTRectangle).getHeight(); if (JThrowable.pending !== null) break;
                let customScale: f32 = (&lt;f32&gt;1.0);
                let tempX: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) * baseLayerScale;
                let tempY: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) * baseLayerScale;
                let ScoreTEXTX: i32 = JMath.toInt(tempX);
                let ScoreTEXTY: i32 = JMath.toInt(tempY);
                if (jnn(jnn(this.globals).ScoreTEXTGDGameLayerList).objectArray == jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                    jnn(jnn(this.globals).ScoreTEXTGDGameLayerList).ensureCapacity(1); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                let ScoreTEXT: ScoreTEXT | null = changetype&lt;ScoreTEXT | null&gt;(jnn(jnn(this.gdObjectsFactory).ScoreTEXTGDObjectFactory).get(width, height, jnn(this.globals).SCORETEXT_OBJECT_NAME)); if (JThrowable.pending !== null) break;
                { const jarg1 = jnn(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) break; jnn(ScoreTEXT).set_4_Stringintintint(jarg1, ScoreTEXTX, ScoreTEXTY, 202); } if (JThrowable.pending !== null) break;
                jnn(ScoreTEXT).customScale = customScale; if (JThrowable.pending !== null) break;
                let index: i32 = jnn(jnn(this.globals).ScoreTEXTGDGameLayerList).size(); if (JThrowable.pending !== null) break;
                let stringBuilder: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) break;
                let ScoreTEXTGDGameLayer: GDGameLayer | null = jnn(jnn(resources).ScoreTEXTGDGameLayerFactory).create(0, JObject.jtoString(jnn(jnn(jnn(stringBuilder).append(jnn(this.globals).SCORETEXT_OBJECT_NAME)).append(jnn(CommonSeps.getInstance()).UNDERSCORE)).appendint(index)), ScoreTEXT, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS); if (JThrowable.pending !== null) break;
                jnn(ScoreTEXTGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).ScoreTEXTGDGameLayerList).add(ScoreTEXTGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).ScoreTEXTGDInstanceGDGameLayerList).add(ScoreTEXTGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(ScoreTEXTGDGameLayer).updateGDObject(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                jnn(allBinaryGameLayerManager).insert(ScoreTEXTGDGameLayer); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil

//CreateInstance name=Phase1
@global export class GD0Game7CreateInstance extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0Game7CreateInstance";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0Game7CreateInstance.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0Game7CreateInstance.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0Game7CreateInstance.jclinitDone = true;
        GD0Game7CreateInstance.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0Game7CreateInstance.jclinit();
        return GD0Game7CreateInstance.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0Game7CreateInstance.jclinit();
        GD0Game7CreateInstance.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0Game7CreateInstance.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD0GDObjectsFactory | null = null;

    jfields_GD0Game7CreateInstance(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
    }
    

    static getInstance(): GD0Game7CreateInstance | null {
        if (JThrowable.pending !== null) return null;
        if (GD0Game7CreateInstance.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0Game7CreateInstance().jinit_GD0Game7CreateInstance_0(); if (JThrowable.pending !== null) return null; GD0Game7CreateInstance.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0Game7CreateInstance | null&gt;(GD0Game7CreateInstance.instance);
    }
    

    jinit_GD0Game7CreateInstance_0(): GD0Game7CreateInstance {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD0Game7CreateInstance();
        return this;
    }
    

    init(imageResources: GD0SpecialAnimationImageResources | null, resources: GD0SpecialAnimationGDResources | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let scale: f32 = jnn(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
            let baseLayerScale: f32 = scale;
            let abToGBUtil: ABToGBUtil | null = ABToGBUtil.getInstance(); if (JThrowable.pending !== null) break;
            let allBinaryGameLayerManager: AllBinaryGameLayerManager | null = jnn(abToGBUtil).allBinaryGameLayerManager; if (JThrowable.pending !== null) break;
            if (true) {
                let width: i32 = (&lt;i32&gt;(jnn(jnn(imageResources).BombTextNUMRectangle).getWidth())); if (JThrowable.pending !== null) break;
                let height: i32 = jnn(jnn(imageResources).BombTextNUMRectangle).getHeight(); if (JThrowable.pending !== null) break;
                let customScale: f32 = (&lt;f32&gt;1.0);
                let tempX: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) * baseLayerScale;
                let tempY: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) * baseLayerScale;
                let BombTextNUMX: i32 = JMath.toInt(tempX);
                let BombTextNUMY: i32 = JMath.toInt(tempY);
                if (jnn(jnn(this.globals).BombTextNUMGDGameLayerList).objectArray == jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                    jnn(jnn(this.globals).BombTextNUMGDGameLayerList).ensureCapacity(1); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                let BombTextNUM: BombTextNUM | null = changetype&lt;BombTextNUM | null&gt;(jnn(jnn(this.gdObjectsFactory).BombTextNUMGDObjectFactory).get(width, height, jnn(this.globals).BOMBTEXTNUM_OBJECT_NAME)); if (JThrowable.pending !== null) break;
                { const jarg1 = jnn(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) break; jnn(BombTextNUM).set_4_Stringintintint(jarg1, BombTextNUMX, BombTextNUMY, 202); } if (JThrowable.pending !== null) break;
                jnn(BombTextNUM).customScale = customScale; if (JThrowable.pending !== null) break;
                let index: i32 = jnn(jnn(this.globals).BombTextNUMGDGameLayerList).size(); if (JThrowable.pending !== null) break;
                let stringBuilder: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) break;
                let BombTextNUMGDGameLayer: GDGameLayer | null = jnn(jnn(resources).BombTextNUMGDGameLayerFactory).create(0, JObject.jtoString(jnn(jnn(jnn(stringBuilder).append(jnn(this.globals).BOMBTEXTNUM_OBJECT_NAME)).append(jnn(CommonSeps.getInstance()).UNDERSCORE)).appendint(index)), BombTextNUM, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS); if (JThrowable.pending !== null) break;
                jnn(BombTextNUMGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).BombTextNUMGDGameLayerList).add(BombTextNUMGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).BombTextNUMGDInstanceGDGameLayerList).add(BombTextNUMGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(BombTextNUMGDGameLayer).updateGDObject(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                jnn(allBinaryGameLayerManager).insert(BombTextNUMGDGameLayer); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>/*
 *layoutIndex=0
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil

//CreateInstance name=Phase1
@global export class GD0Game8CreateInstance extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0Game8CreateInstance";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0Game8CreateInstance.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0Game8CreateInstance.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0Game8CreateInstance.jclinitDone = true;
        GD0Game8CreateInstance.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0Game8CreateInstance.jclinit();
        return GD0Game8CreateInstance.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0Game8CreateInstance.jclinit();
        GD0Game8CreateInstance.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0Game8CreateInstance.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD0SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD0GDObjectsFactory | null = null;

    jfields_GD0Game8CreateInstance(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.globals = GD0SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD0GDObjectsFactory.getInstance();
    }
    

    static getInstance(): GD0Game8CreateInstance | null {
        if (JThrowable.pending !== null) return null;
        if (GD0Game8CreateInstance.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0Game8CreateInstance().jinit_GD0Game8CreateInstance_0(); if (JThrowable.pending !== null) return null; GD0Game8CreateInstance.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0Game8CreateInstance | null&gt;(GD0Game8CreateInstance.instance);
    }
    

    jinit_GD0Game8CreateInstance_0(): GD0Game8CreateInstance {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD0Game8CreateInstance();
        return this;
    }
    

    init(imageResources: GD0SpecialAnimationImageResources | null, resources: GD0SpecialAnimationGDResources | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let scale: f32 = jnn(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
            let baseLayerScale: f32 = scale;
            let abToGBUtil: ABToGBUtil | null = ABToGBUtil.getInstance(); if (JThrowable.pending !== null) break;
            let allBinaryGameLayerManager: AllBinaryGameLayerManager | null = jnn(abToGBUtil).allBinaryGameLayerManager; if (JThrowable.pending !== null) break;
            if (true) {
                let width: i32 = 1000;
                let height: i32 = 600;
                let customScale: f32 = (&lt;f32&gt;1.0);
                let tempX: f32 = (&lt;f32&gt;(-35)) * baseLayerScale;
                let tempY: f32 = (&lt;f32&gt;(-32)) * baseLayerScale;
                let BackgroundX: i32 = JMath.toInt(tempX);
                let BackgroundY: i32 = JMath.toInt(tempY);
                if (jnn(jnn(this.globals).BackgroundGDGameLayerList).objectArray == jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                    jnn(jnn(this.globals).BackgroundGDGameLayerList).ensureCapacity(1); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                let Background: Background | null = changetype&lt;Background | null&gt;(jnn(jnn(this.gdObjectsFactory).BackgroundGDObjectFactory).get(width, height, jnn(this.globals).BACKGROUND_OBJECT_NAME)); if (JThrowable.pending !== null) break;
                { const jarg1 = jnn(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) break; jnn(Background).set_4_Stringintintint(jarg1, BackgroundX, BackgroundY, 0); } if (JThrowable.pending !== null) break;
                jnn(Background).customScale = customScale; if (JThrowable.pending !== null) break;
                let index: i32 = jnn(jnn(this.globals).BackgroundGDGameLayerList).size(); if (JThrowable.pending !== null) break;
                let stringBuilder: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) break;
                let BackgroundGDGameLayer: GDGameLayer | null = jnn(jnn(resources).BackgroundGDGameLayerFactory).create(0, JObject.jtoString(jnn(jnn(jnn(stringBuilder).append(jnn(this.globals).BACKGROUND_OBJECT_NAME)).append(jnn(CommonSeps.getInstance()).UNDERSCORE)).appendint(index)), Background, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS); if (JThrowable.pending !== null) break;
                jnn(BackgroundGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).BackgroundGDGameLayerList).add(BackgroundGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).BackgroundGDInstanceGDGameLayerList).add(BackgroundGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(BackgroundGDGameLayer).updateGDObject(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                jnn(allBinaryGameLayerManager).insert(BackgroundGDGameLayer); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>/*
 *layoutIndex=1
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil

//CreateInstance name=Title
@global export class GD1Game0CreateInstance extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1Game0CreateInstance";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1Game0CreateInstance.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1Game0CreateInstance.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1Game0CreateInstance.jclinitDone = true;
        GD1Game0CreateInstance.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1Game0CreateInstance.jclinit();
        return GD1Game0CreateInstance.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1Game0CreateInstance.jclinit();
        GD1Game0CreateInstance.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1Game0CreateInstance.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD1GDObjectsFactory | null = null;

    jfields_GD1Game0CreateInstance(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.globals = GD1SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD1GDObjectsFactory.getInstance();
    }
    

    static getInstance(): GD1Game0CreateInstance | null {
        if (JThrowable.pending !== null) return null;
        if (GD1Game0CreateInstance.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1Game0CreateInstance().jinit_GD1Game0CreateInstance_0(); if (JThrowable.pending !== null) return null; GD1Game0CreateInstance.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1Game0CreateInstance | null&gt;(GD1Game0CreateInstance.instance);
    }
    

    jinit_GD1Game0CreateInstance_0(): GD1Game0CreateInstance {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD1Game0CreateInstance();
        return this;
    }
    

    init(imageResources: GD1SpecialAnimationImageResources | null, resources: GD1SpecialAnimationGDResources | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let scale: f32 = jnn(GD1LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = jnn(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0)); if (JThrowable.pending !== null) break;
            let baseLayerScale: f32 = scale;
            let abToGBUtil: ABToGBUtil | null = ABToGBUtil.getInstance(); if (JThrowable.pending !== null) break;
            let allBinaryGameLayerManager: AllBinaryGameLayerManager | null = jnn(abToGBUtil).allBinaryGameLayerManager; if (JThrowable.pending !== null) break;
            if (true) {
                let width: i32 = 339;
                let height: i32 = 40;
                let customScale: f32 = (&lt;f32&gt;1.0);
                let tempX: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) * baseLayerScale;
                let tempY: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) * baseLayerScale;
                let TitleX: i32 = JMath.toInt(tempX);
                let TitleY: i32 = JMath.toInt(tempY);
                if (jnn(jnn(this.globals).TitleGDGameLayerList).objectArray == jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                    jnn(jnn(this.globals).TitleGDGameLayerList).ensureCapacity(1); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                let Title: Title | null = changetype&lt;Title | null&gt;(jnn(jnn(this.gdObjectsFactory).TitleGDObjectFactory).get(width, height, jnn(this.globals).TITLE_OBJECT_NAME)); if (JThrowable.pending !== null) break;
                { const jarg1 = jnn(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) break; jnn(Title).set_4_Stringintintint(jarg1, TitleX, TitleY, 201); } if (JThrowable.pending !== null) break;
                jnn(Title).customScale = customScale; if (JThrowable.pending !== null) break;
                let index: i32 = jnn(jnn(this.globals).TitleGDGameLayerList).size(); if (JThrowable.pending !== null) break;
                let stringBuilder: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) break;
                let TitleGDGameLayer: GDGameLayer | null = jnn(jnn(resources).TitleGDGameLayerFactory).create(1, JObject.jtoString(jnn(jnn(jnn(stringBuilder).append(jnn(this.globals).TITLE_OBJECT_NAME)).append(jnn(CommonSeps.getInstance()).UNDERSCORE)).appendint(index)), Title, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS); if (JThrowable.pending !== null) break;
                jnn(TitleGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).TitleGDGameLayerList).add(TitleGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).TitleGDInstanceGDGameLayerList).add(TitleGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(TitleGDGameLayer).updateGDObject(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                jnn(allBinaryGameLayerManager).insert(TitleGDGameLayer); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>/*
 *layoutIndex=1
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil

//CreateInstance name=Title
@global export class GD1Game1CreateInstance extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1Game1CreateInstance";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1Game1CreateInstance.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1Game1CreateInstance.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1Game1CreateInstance.jclinitDone = true;
        GD1Game1CreateInstance.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1Game1CreateInstance.jclinit();
        return GD1Game1CreateInstance.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1Game1CreateInstance.jclinit();
        GD1Game1CreateInstance.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1Game1CreateInstance.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD1GDObjectsFactory | null = null;

    jfields_GD1Game1CreateInstance(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.globals = GD1SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD1GDObjectsFactory.getInstance();
    }
    

    static getInstance(): GD1Game1CreateInstance | null {
        if (JThrowable.pending !== null) return null;
        if (GD1Game1CreateInstance.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1Game1CreateInstance().jinit_GD1Game1CreateInstance_0(); if (JThrowable.pending !== null) return null; GD1Game1CreateInstance.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1Game1CreateInstance | null&gt;(GD1Game1CreateInstance.instance);
    }
    

    jinit_GD1Game1CreateInstance_0(): GD1Game1CreateInstance {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD1Game1CreateInstance();
        return this;
    }
    

    init(imageResources: GD1SpecialAnimationImageResources | null, resources: GD1SpecialAnimationGDResources | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let scale: f32 = jnn(GD1LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = jnn(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0)); if (JThrowable.pending !== null) break;
            let baseLayerScale: f32 = scale;
            let abToGBUtil: ABToGBUtil | null = ABToGBUtil.getInstance(); if (JThrowable.pending !== null) break;
            let allBinaryGameLayerManager: AllBinaryGameLayerManager | null = jnn(abToGBUtil).allBinaryGameLayerManager; if (JThrowable.pending !== null) break;
            if (true) {
                let width: i32 = (&lt;i32&gt;(jnn(jnn(imageResources).Instruction2Rectangle).getWidth())); if (JThrowable.pending !== null) break;
                let height: i32 = jnn(jnn(imageResources).Instruction2Rectangle).getHeight(); if (JThrowable.pending !== null) break;
                let customScale: f32 = (&lt;f32&gt;1.0);
                let tempX: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) * baseLayerScale;
                let tempY: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) * baseLayerScale;
                let Instruction2X: i32 = JMath.toInt(tempX);
                let Instruction2Y: i32 = JMath.toInt(tempY);
                if (jnn(jnn(this.globals).Instruction2GDGameLayerList).objectArray == jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                    jnn(jnn(this.globals).Instruction2GDGameLayerList).ensureCapacity(1); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                let Instruction2: Instruction2 | null = changetype&lt;Instruction2 | null&gt;(jnn(jnn(this.gdObjectsFactory).Instruction2GDObjectFactory).get(width, height, jnn(this.globals).INSTRUCTION2_OBJECT_NAME)); if (JThrowable.pending !== null) break;
                { const jarg1 = jnn(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) break; jnn(Instruction2).set_4_Stringintintint(jarg1, Instruction2X, Instruction2Y, 202); } if (JThrowable.pending !== null) break;
                jnn(Instruction2).customScale = customScale; if (JThrowable.pending !== null) break;
                let index: i32 = jnn(jnn(this.globals).Instruction2GDGameLayerList).size(); if (JThrowable.pending !== null) break;
                let stringBuilder: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) break;
                let Instruction2GDGameLayer: GDGameLayer | null = jnn(jnn(resources).Instruction2GDGameLayerFactory).create(1, JObject.jtoString(jnn(jnn(jnn(stringBuilder).append(jnn(this.globals).INSTRUCTION2_OBJECT_NAME)).append(jnn(CommonSeps.getInstance()).UNDERSCORE)).appendint(index)), Instruction2, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS); if (JThrowable.pending !== null) break;
                jnn(Instruction2GDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).Instruction2GDGameLayerList).add(Instruction2GDGameLayer); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).Instruction2GDInstanceGDGameLayerList).add(Instruction2GDGameLayer); if (JThrowable.pending !== null) break;
                jnn(Instruction2GDGameLayer).updateGDObject(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                jnn(allBinaryGameLayerManager).insert(Instruction2GDGameLayer); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>/*
 *layoutIndex=1
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil

//CreateInstance name=Title
@global export class GD1Game2CreateInstance extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1Game2CreateInstance";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1Game2CreateInstance.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1Game2CreateInstance.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1Game2CreateInstance.jclinitDone = true;
        GD1Game2CreateInstance.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1Game2CreateInstance.jclinit();
        return GD1Game2CreateInstance.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1Game2CreateInstance.jclinit();
        GD1Game2CreateInstance.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1Game2CreateInstance.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD1GDObjectsFactory | null = null;

    jfields_GD1Game2CreateInstance(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.globals = GD1SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD1GDObjectsFactory.getInstance();
    }
    

    static getInstance(): GD1Game2CreateInstance | null {
        if (JThrowable.pending !== null) return null;
        if (GD1Game2CreateInstance.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1Game2CreateInstance().jinit_GD1Game2CreateInstance_0(); if (JThrowable.pending !== null) return null; GD1Game2CreateInstance.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1Game2CreateInstance | null&gt;(GD1Game2CreateInstance.instance);
    }
    

    jinit_GD1Game2CreateInstance_0(): GD1Game2CreateInstance {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD1Game2CreateInstance();
        return this;
    }
    

    init(imageResources: GD1SpecialAnimationImageResources | null, resources: GD1SpecialAnimationGDResources | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let scale: f32 = jnn(GD1LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = jnn(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0)); if (JThrowable.pending !== null) break;
            let baseLayerScale: f32 = scale;
            let abToGBUtil: ABToGBUtil | null = ABToGBUtil.getInstance(); if (JThrowable.pending !== null) break;
            let allBinaryGameLayerManager: AllBinaryGameLayerManager | null = jnn(abToGBUtil).allBinaryGameLayerManager; if (JThrowable.pending !== null) break;
            if (true) {
                let width: i32 = 1077;
                let height: i32 = 557;
                let customScale: f32 = (&lt;f32&gt;1.0);
                let tempX: f32 = (&lt;f32&gt;(-15)) * baseLayerScale;
                let tempY: f32 = (&lt;f32&gt;(-14)) * baseLayerScale;
                let BackgroundX: i32 = JMath.toInt(tempX);
                let BackgroundY: i32 = JMath.toInt(tempY);
                if (jnn(jnn(this.globals).BackgroundGDGameLayerList).objectArray == jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                    jnn(jnn(this.globals).BackgroundGDGameLayerList).ensureCapacity(1); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                let Background: Background | null = changetype&lt;Background | null&gt;(jnn(jnn(this.gdObjectsFactory).BackgroundGDObjectFactory).get(width, height, jnn(this.globals).BACKGROUND_OBJECT_NAME)); if (JThrowable.pending !== null) break;
                { const jarg1 = jnn(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) break; jnn(Background).set_4_Stringintintint(jarg1, BackgroundX, BackgroundY, 197); } if (JThrowable.pending !== null) break;
                jnn(Background).customScale = customScale; if (JThrowable.pending !== null) break;
                let index: i32 = jnn(jnn(this.globals).BackgroundGDGameLayerList).size(); if (JThrowable.pending !== null) break;
                let stringBuilder: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) break;
                let BackgroundGDGameLayer: GDGameLayer | null = jnn(jnn(resources).BackgroundGDGameLayerFactory).create(1, JObject.jtoString(jnn(jnn(jnn(stringBuilder).append(jnn(this.globals).BACKGROUND_OBJECT_NAME)).append(jnn(CommonSeps.getInstance()).UNDERSCORE)).appendint(index)), Background, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS); if (JThrowable.pending !== null) break;
                jnn(BackgroundGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).BackgroundGDGameLayerList).add(BackgroundGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).BackgroundGDInstanceGDGameLayerList).add(BackgroundGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(BackgroundGDGameLayer).updateGDObject(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                jnn(allBinaryGameLayerManager).insert(BackgroundGDGameLayer); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>/*
 *layoutIndex=1
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil

//CreateInstance name=Title
@global export class GD1Game3CreateInstance extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1Game3CreateInstance";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1Game3CreateInstance.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1Game3CreateInstance.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1Game3CreateInstance.jclinitDone = true;
        GD1Game3CreateInstance.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1Game3CreateInstance.jclinit();
        return GD1Game3CreateInstance.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1Game3CreateInstance.jclinit();
        GD1Game3CreateInstance.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1Game3CreateInstance.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD1GDObjectsFactory | null = null;

    jfields_GD1Game3CreateInstance(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.globals = GD1SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD1GDObjectsFactory.getInstance();
    }
    

    static getInstance(): GD1Game3CreateInstance | null {
        if (JThrowable.pending !== null) return null;
        if (GD1Game3CreateInstance.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1Game3CreateInstance().jinit_GD1Game3CreateInstance_0(); if (JThrowable.pending !== null) return null; GD1Game3CreateInstance.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1Game3CreateInstance | null&gt;(GD1Game3CreateInstance.instance);
    }
    

    jinit_GD1Game3CreateInstance_0(): GD1Game3CreateInstance {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD1Game3CreateInstance();
        return this;
    }
    

    init(imageResources: GD1SpecialAnimationImageResources | null, resources: GD1SpecialAnimationGDResources | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let scale: f32 = jnn(GD1LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = jnn(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0)); if (JThrowable.pending !== null) break;
            let baseLayerScale: f32 = scale;
            let abToGBUtil: ABToGBUtil | null = ABToGBUtil.getInstance(); if (JThrowable.pending !== null) break;
            let allBinaryGameLayerManager: AllBinaryGameLayerManager | null = jnn(abToGBUtil).allBinaryGameLayerManager; if (JThrowable.pending !== null) break;
            if (true) {
                let width: i32 = (&lt;i32&gt;(jnn(jnn(imageResources).Instruction1Rectangle).getWidth())); if (JThrowable.pending !== null) break;
                let height: i32 = jnn(jnn(imageResources).Instruction1Rectangle).getHeight(); if (JThrowable.pending !== null) break;
                let customScale: f32 = (&lt;f32&gt;1.0);
                let tempX: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) * baseLayerScale;
                let tempY: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) * baseLayerScale;
                let Instruction1X: i32 = JMath.toInt(tempX);
                let Instruction1Y: i32 = JMath.toInt(tempY);
                if (jnn(jnn(this.globals).Instruction1GDGameLayerList).objectArray == jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                    jnn(jnn(this.globals).Instruction1GDGameLayerList).ensureCapacity(1); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                let Instruction1: Instruction1 | null = changetype&lt;Instruction1 | null&gt;(jnn(jnn(this.gdObjectsFactory).Instruction1GDObjectFactory).get(width, height, jnn(this.globals).INSTRUCTION1_OBJECT_NAME)); if (JThrowable.pending !== null) break;
                { const jarg1 = jnn(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) break; jnn(Instruction1).set_4_Stringintintint(jarg1, Instruction1X, Instruction1Y, 204); } if (JThrowable.pending !== null) break;
                jnn(Instruction1).customScale = customScale; if (JThrowable.pending !== null) break;
                let index: i32 = jnn(jnn(this.globals).Instruction1GDGameLayerList).size(); if (JThrowable.pending !== null) break;
                let stringBuilder: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) break;
                let Instruction1GDGameLayer: GDGameLayer | null = jnn(jnn(resources).Instruction1GDGameLayerFactory).create(1, JObject.jtoString(jnn(jnn(jnn(stringBuilder).append(jnn(this.globals).INSTRUCTION1_OBJECT_NAME)).append(jnn(CommonSeps.getInstance()).UNDERSCORE)).appendint(index)), Instruction1, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS); if (JThrowable.pending !== null) break;
                jnn(Instruction1GDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).Instruction1GDGameLayerList).add(Instruction1GDGameLayer); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).Instruction1GDInstanceGDGameLayerList).add(Instruction1GDGameLayer); if (JThrowable.pending !== null) break;
                jnn(Instruction1GDGameLayer).updateGDObject(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                jnn(allBinaryGameLayerManager).insert(Instruction1GDGameLayer); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>/*
 *layoutIndex=1
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.configuration.persistance.JSONPersistance
// import org.allbinary.graphics.displayable.GameTickDisplayInfoSingleton
// import org.allbinary.game.layer.special.GDConditionWithGroupActions
// import org.allbinary.game.layer.AllBinaryGameLayerManager
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.BaseGDNodeStats
// import org.allbinary.game.layout.GDNodeStatsFactory
// import org.allbinary.game.layout.GDNode
// import org.allbinary.game.layer.special.TempGameLayerUtil
// import org.allbinary.game.rand.MyRandomFactory
// import org.allbinary.string.CommonStrings
// import org.allbinary.string.CommonSeps
// import org.allbinary.logic.string.StringUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.string.StringMaker
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil

//CreateInstance name=Title
@global export class GD1Game4CreateInstance extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1Game4CreateInstance";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1Game4CreateInstance.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1Game4CreateInstance.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1Game4CreateInstance.jclinitDone = true;
        GD1Game4CreateInstance.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD1Game4CreateInstance.jclinit();
        return GD1Game4CreateInstance.jv_instance;
    }
    static set instance(value: Object | null) {
        GD1Game4CreateInstance.jclinit();
        GD1Game4CreateInstance.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1Game4CreateInstance.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    logUtil: LogUtil | null = null;
    commonStrings: CommonStrings | null = null;
    stringUtil: StringUtil | null = null;
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    globals: GD1SpecialAnimationGlobals | null = null;
    gdObjectsFactory: GD1GDObjectsFactory | null = null;

    jfields_GD1Game4CreateInstance(): void {
    this.logUtil = LogUtil.getInstance();
    this.commonStrings = CommonStrings.getInstance();
    this.stringUtil = StringUtil.getInstance();
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.globals = GD1SpecialAnimationGlobals.getInstance();
    this.gdObjectsFactory = GD1GDObjectsFactory.getInstance();
    }
    

    static getInstance(): GD1Game4CreateInstance | null {
        if (JThrowable.pending !== null) return null;
        if (GD1Game4CreateInstance.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD1Game4CreateInstance().jinit_GD1Game4CreateInstance_0(); if (JThrowable.pending !== null) return null; GD1Game4CreateInstance.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD1Game4CreateInstance | null&gt;(GD1Game4CreateInstance.instance);
    }
    

    jinit_GD1Game4CreateInstance_0(): GD1Game4CreateInstance {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD1Game4CreateInstance();
        return this;
    }
    

    init(imageResources: GD1SpecialAnimationImageResources | null, resources: GD1SpecialAnimationGDResources | null): void {
        if (JThrowable.pending !== null) return;
        do {
            let scale: f32 = jnn(GD1LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = jnn(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0)); if (JThrowable.pending !== null) break;
            let baseLayerScale: f32 = scale;
            let abToGBUtil: ABToGBUtil | null = ABToGBUtil.getInstance(); if (JThrowable.pending !== null) break;
            let allBinaryGameLayerManager: AllBinaryGameLayerManager | null = jnn(abToGBUtil).allBinaryGameLayerManager; if (JThrowable.pending !== null) break;
            if (true) {
                let width: i32 = (&lt;i32&gt;(jnn(jnn(imageResources).Instruction1bRectangle).getWidth())); if (JThrowable.pending !== null) break;
                let height: i32 = jnn(jnn(imageResources).Instruction1bRectangle).getHeight(); if (JThrowable.pending !== null) break;
                let customScale: f32 = (&lt;f32&gt;1.0);
                let tempX: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) * baseLayerScale;
                let tempY: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) * baseLayerScale;
                let Instruction1bX: i32 = JMath.toInt(tempX);
                let Instruction1bY: i32 = JMath.toInt(tempY);
                if (jnn(jnn(this.globals).Instruction1bGDGameLayerList).objectArray == jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                    jnn(jnn(this.globals).Instruction1bGDGameLayerList).ensureCapacity(1); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                let Instruction1b: Instruction1b | null = changetype&lt;Instruction1b | null&gt;(jnn(jnn(this.gdObjectsFactory).Instruction1bGDObjectFactory).get(width, height, jnn(this.globals).INSTRUCTION1B_OBJECT_NAME)); if (JThrowable.pending !== null) break;
                { const jarg1 = jnn(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) break; jnn(Instruction1b).set_4_Stringintintint(jarg1, Instruction1bX, Instruction1bY, 205); } if (JThrowable.pending !== null) break;
                jnn(Instruction1b).customScale = customScale; if (JThrowable.pending !== null) break;
                let index: i32 = jnn(jnn(this.globals).Instruction1bGDGameLayerList).size(); if (JThrowable.pending !== null) break;
                let stringBuilder: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) break;
                let Instruction1bGDGameLayer: GDGameLayer | null = jnn(jnn(resources).Instruction1bGDGameLayerFactory).create(1, JObject.jtoString(jnn(jnn(jnn(stringBuilder).append(jnn(this.globals).INSTRUCTION1B_OBJECT_NAME)).append(jnn(CommonSeps.getInstance()).UNDERSCORE)).appendint(index)), Instruction1b, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS); if (JThrowable.pending !== null) break;
                jnn(Instruction1bGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).Instruction1bGDGameLayerList).add(Instruction1bGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).Instruction1bGDInstanceGDGameLayerList).add(Instruction1bGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(Instruction1bGDGameLayer).updateGDObject(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                jnn(allBinaryGameLayerManager).insert(Instruction1bGDGameLayer); if (JThrowable.pending !== null) break;
            } if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
