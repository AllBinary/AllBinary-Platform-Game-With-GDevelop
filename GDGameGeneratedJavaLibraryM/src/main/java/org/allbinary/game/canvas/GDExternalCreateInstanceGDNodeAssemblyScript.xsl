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
<xsl:variable name="item" select="/game/externalLayouts[associatedLayout=$scene/name][last()]/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $item/name='Base'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *externalLayouts - externalLayoutsGDNodes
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
@global export class GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jclinitDone = true;
        GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jclinit();
        return GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jclinit();
        GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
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

    jfields_GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance(): void {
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
    

    static getInstance(): GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance | null {
        if (JThrowable.pending !== null) return null;
        if (GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance().jinit_GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_0(); if (JThrowable.pending !== null) return null; GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance | null&gt;(GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance.instance);
    }
    

    jinit_GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance_0(): GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance();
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
                let width: i32 = (&lt;i32&gt;(jnn(jnn(imageResources).BaseRectangle).getWidth())); if (JThrowable.pending !== null) break;
                let height: i32 = jnn(jnn(imageResources).BaseRectangle).getHeight(); if (JThrowable.pending !== null) break;
                let customScale: f32 = (&lt;f32&gt;1.0);
                let tempX: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/x"/><xsl:text>.0) * baseLayerScale;
                let tempY: f32 = (&lt;f32&gt;</xsl:text><xsl:value-of select="$item/y"/><xsl:text>.0) * baseLayerScale;
                let BaseX: i32 = JMath.toInt(tempX);
                let BaseY: i32 = JMath.toInt(tempY);
                if (jnn(jnn(this.globals).BaseGDGameLayerList).objectArray == jnn(this.nullUtil).NULL_OBJECT_ARRAY) { if (JThrowable.pending !== null) break;
                    jnn(jnn(this.globals).BaseGDGameLayerList).ensureCapacity(1); if (JThrowable.pending !== null) break;
                } if (JThrowable.pending !== null) break;
                let Base: Base | null = changetype&lt;Base | null&gt;(jnn(jnn(this.gdObjectsFactory).BaseGDObjectFactory).get(width, height, jnn(this.globals).BASE_OBJECT_NAME)); if (JThrowable.pending !== null) break;
                { const jarg1 = jnn(StringUtil.getInstance()).EMPTY_STRING; if (JThrowable.pending !== null) break; jnn(Base).set_4_Stringintintint(jarg1, BaseX, BaseY, 201); } if (JThrowable.pending !== null) break;
                jnn(Base).customScale = customScale; if (JThrowable.pending !== null) break;
                let index: i32 = jnn(jnn(this.globals).BaseGDGameLayerList).size(); if (JThrowable.pending !== null) break;
                let stringBuilder: StringMaker | null = new StringMaker().jinit_StringMaker_0(); if (JThrowable.pending !== null) break;
                let BaseGDGameLayer: GDGameLayer | null = jnn(jnn(resources).BaseGDGameLayerFactory).create(0, JObject.jtoString(jnn(jnn(jnn(stringBuilder).append(jnn(this.globals).BASE_OBJECT_NAME)).append(jnn(CommonSeps.getInstance()).UNDERSCORE)).appendint(index)), Base, scale, scale, GDConditionWithGroupActions.NULL_GD_CONDITION_WITH_GROUP_ACTIONS); if (JThrowable.pending !== null) break;
                jnn(BaseGDGameLayer).setAllBinaryGameLayerManager(allBinaryGameLayerManager); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).BaseGDGameLayerList).add(BaseGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(jnn(this.globals).BaseGDInstanceGDGameLayerList).add(BaseGDGameLayer); if (JThrowable.pending !== null) break;
                jnn(BaseGDGameLayer).updateGDObject(jnn(jnn(this.gdUtil).globalsGameTickTimeDelayHelper).timeDelta); if (JThrowable.pending !== null) break;
                jnn(allBinaryGameLayerManager).insert(BaseGDGameLayer); if (JThrowable.pending !== null) break;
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
