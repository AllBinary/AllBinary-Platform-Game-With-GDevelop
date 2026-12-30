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
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=1"><xsl:call-template name="fragment5"/><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalLinkLayoutGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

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

//LayoutExternalEvent name=Phase1
@global export class GD0Game0ExternalLinkLayoutGDNode extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0Game0ExternalLinkLayoutGDNode";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0Game0ExternalLinkLayoutGDNode.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0Game0ExternalLinkLayoutGDNode.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0Game0ExternalLinkLayoutGDNode.jclinitDone = true;
        GD0Game0ExternalLinkLayoutGDNode.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0Game0ExternalLinkLayoutGDNode.jclinit();
        return GD0Game0ExternalLinkLayoutGDNode.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0Game0ExternalLinkLayoutGDNode.jclinit();
        GD0Game0ExternalLinkLayoutGDNode.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0Game0ExternalLinkLayoutGDNode.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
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

    jfields_GD0Game0ExternalLinkLayoutGDNode(): void {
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
    

    static getInstance(): GD0Game0ExternalLinkLayoutGDNode | null {
        if (JThrowable.pending !== null) return null;
        if (GD0Game0ExternalLinkLayoutGDNode.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0Game0ExternalLinkLayoutGDNode().jinit_GD0Game0ExternalLinkLayoutGDNode_0(); if (JThrowable.pending !== null) return null; GD0Game0ExternalLinkLayoutGDNode.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0Game0ExternalLinkLayoutGDNode | null&gt;(GD0Game0ExternalLinkLayoutGDNode.instance);
    }
    

    jinit_GD0Game0ExternalLinkLayoutGDNode_0(): GD0Game0ExternalLinkLayoutGDNode {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD0Game0ExternalLinkLayoutGDNode();
        return this;
    }
    

    init(imageResources: GD0SpecialAnimationImageResources | null, resources: GD0SpecialAnimationGDResources | null): void {
        if (JThrowable.pending !== null) return;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
            let scale: f32 = jnn(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_106) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("106")); break; }
            } if (JThrowable.pending !== null) break;
            let NODE_106: GDNode | null = new GD0Game0ExternalLinkLayoutGDNode_Anon_init_1().jinit_GD0Game0ExternalLinkLayoutGDNode_Anon_init_1_1(106); if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_106, NODE_106); if (JThrowable.pending !== null) break;
            jnn(this.globals).LandscapeBasesGDNode = NODE_106; if (JThrowable.pending !== null) break;
            jnn(this.logUtil).putF(jnn(this.commonStrings).END, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

@global export class GD0Game0ExternalLinkLayoutGDNode_Anon_init_1 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0Game0ExternalLinkLayoutGDNode_Anon_init_1";
    }
    imageResources: GD0SpecialAnimationImageResources | null = null;
    resources: GD0SpecialAnimationGDResources | null = null;
    EVENT_AS_STRING_106: string | null = null;

    jfields_GD0Game0ExternalLinkLayoutGDNode_Anon_init_1(): void {
        
        
        
    }
        

        jinit_GD0Game0ExternalLinkLayoutGDNode_Anon_init_1_1(jarg0: Object | null): GD0Game0ExternalLinkLayoutGDNode_Anon_init_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0Game0ExternalLinkLayoutGDNode_Anon_init_1();
            { const jt = GD0SpecialAnimationImageResources.getInstance(); if (JThrowable.pending !== null) return this; this.imageResources = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGDResources.getInstance(); if (JThrowable.pending !== null) return this; this.resources = jt; }; if (JThrowable.pending !== null) return this;
            this.EVENT_AS_STRING_106 = "Event - nodeId=N65642 - 106 position=1 totalRecursions=-1 type= disable=";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            this.logUtil!.putF(jstr(this.EVENT_AS_STRING_106) + jstr("LandscapeBases"), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal0CreateInstance | null&gt;(GD0GameExternal0CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal1CreateInstance | null&gt;(GD0GameExternal1CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal2CreateInstance | null&gt;(GD0GameExternal2CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal3CreateInstance | null&gt;(GD0GameExternal3CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal4CreateInstance | null&gt;(GD0GameExternal4CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal5CreateInstance | null&gt;(GD0GameExternal5CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal6CreateInstance | null&gt;(GD0GameExternal6CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal7CreateInstance | null&gt;(GD0GameExternal7CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal8CreateInstance | null&gt;(GD0GameExternal8CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal9CreateInstance | null&gt;(GD0GameExternal9CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal10CreateInstance | null&gt;(GD0GameExternal10CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal11CreateInstance | null&gt;(GD0GameExternal11CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal12CreateInstance | null&gt;(GD0GameExternal12CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal13CreateInstance | null&gt;(GD0GameExternal13CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal14CreateInstance | null&gt;(GD0GameExternal14CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>            jnp&lt;GD0GameExternal15CreateInstance | null&gt;(GD0GameExternal15CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal16CreateInstance | null&gt;(GD0GameExternal16CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal17CreateInstance | null&gt;(GD0GameExternal17CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal18CreateInstance | null&gt;(GD0GameExternal18CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal19CreateInstance | null&gt;(GD0GameExternal19CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal20CreateInstance | null&gt;(GD0GameExternal20CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal21CreateInstance | null&gt;(GD0GameExternal21CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal22CreateInstance | null&gt;(GD0GameExternal22CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal23CreateInstance | null&gt;(GD0GameExternal23CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal24CreateInstance | null&gt;(GD0GameExternal24CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal25CreateInstance | null&gt;(GD0GameExternal25CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal26CreateInstance | null&gt;(GD0GameExternal26CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal27CreateInstance | null&gt;(GD0GameExternal27CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal28CreateInstance | null&gt;(GD0GameExternal28CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal29CreateInstance | null&gt;(GD0GameExternal29CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal30CreateInstance | null&gt;(GD0GameExternal30CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal31CreateInstance | null&gt;(GD0GameExternal31CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal32CreateInstance | null&gt;(GD0GameExternal32CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal33CreateInstance | null&gt;(GD0GameExternal33CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal34CreateInstance | null&gt;(GD0GameExternal34CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal35CreateInstance | null&gt;(GD0GameExternal35CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal36CreateInstance | null&gt;(GD0GameExternal36CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal37CreateInstance | null&gt;(GD0GameExternal37CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal38CreateInstance | null&gt;(GD0GameExternal38CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal39CreateInstance | null&gt;(GD0GameExternal39CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal40CreateInstance | null&gt;(GD0GameExternal40CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal41CreateInstance | null&gt;(GD0GameExternal41CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal42CreateInstance | null&gt;(GD0GameExternal42CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal43CreateInstance | null&gt;(GD0GameExternal43CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal44CreateInstance | null&gt;(GD0GameExternal44CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal45CreateInstance | null&gt;(GD0GameExternal45CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal46CreateInstance | null&gt;(GD0GameExternal46CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal47CreateInstance | null&gt;(GD0GameExternal47CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal48CreateInstance | null&gt;(GD0GameExternal48CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal49CreateInstance | null&gt;(GD0GameExternal49CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal50CreateInstance | null&gt;(GD0GameExternal50CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal51CreateInstance | null&gt;(GD0GameExternal51CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal52CreateInstance | null&gt;(GD0GameExternal52CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal53CreateInstance | null&gt;(GD0GameExternal53CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal54CreateInstance | null&gt;(GD0GameExternal54CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal55CreateInstance | null&gt;(GD0GameExternal55CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal56CreateInstance | null&gt;(GD0GameExternal56CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal57CreateInstance | null&gt;(GD0GameExternal57CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal58CreateInstance | null&gt;(GD0GameExternal58CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal59CreateInstance | null&gt;(GD0GameExternal59CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal60CreateInstance | null&gt;(GD0GameExternal60CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal61CreateInstance | null&gt;(GD0GameExternal61CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal62CreateInstance | null&gt;(GD0GameExternal62CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal63CreateInstance | null&gt;(GD0GameExternal63CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal64CreateInstance | null&gt;(GD0GameExternal64CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal65CreateInstance | null&gt;(GD0GameExternal65CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal66CreateInstance | null&gt;(GD0GameExternal66CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal67CreateInstance | null&gt;(GD0GameExternal67CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal68CreateInstance | null&gt;(GD0GameExternal68CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal69CreateInstance | null&gt;(GD0GameExternal69CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal70CreateInstance | null&gt;(GD0GameExternal70CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            jnp&lt;GD0GameExternal71CreateInstance | null&gt;(GD0GameExternal71CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal72CreateInstance | null&gt;(GD0GameExternal72CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal73CreateInstance | null&gt;(GD0GameExternal73CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal74CreateInstance | null&gt;(GD0GameExternal74CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal75CreateInstance | null&gt;(GD0GameExternal75CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal76CreateInstance | null&gt;(GD0GameExternal76CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal77CreateInstance | null&gt;(GD0GameExternal77CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal78CreateInstance | null&gt;(GD0GameExternal78CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal79CreateInstance | null&gt;(GD0GameExternal79CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal80CreateInstance | null&gt;(GD0GameExternal80CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal81CreateInstance | null&gt;(GD0GameExternal81CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal82CreateInstance | null&gt;(GD0GameExternal82CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal83CreateInstance | null&gt;(GD0GameExternal83CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal84CreateInstance | null&gt;(GD0GameExternal84CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal85CreateInstance | null&gt;(GD0GameExternal85CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal86CreateInstance | null&gt;(GD0GameExternal86CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal87CreateInstance | null&gt;(GD0GameExternal87CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal88CreateInstance | null&gt;(GD0GameExternal88CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal89CreateInstance | null&gt;(GD0GameExternal89CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal90CreateInstance | null&gt;(GD0GameExternal90CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal91CreateInstance | null&gt;(GD0GameExternal91CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal92CreateInstance | null&gt;(GD0GameExternal92CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal93CreateInstance | null&gt;(GD0GameExternal93CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal94CreateInstance | null&gt;(GD0GameExternal94CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal95CreateInstance | null&gt;(GD0GameExternal95CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal96CreateInstance | null&gt;(GD0GameExternal96CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal97CreateInstance | null&gt;(GD0GameExternal97CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal98CreateInstance | null&gt;(GD0GameExternal98CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal99CreateInstance | null&gt;(GD0GameExternal99CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal100CreateInstance | null&gt;(GD0GameExternal100CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal101CreateInstance | null&gt;(GD0GameExternal101CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal102CreateInstance | null&gt;(GD0GameExternal102CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal103CreateInstance | null&gt;(GD0GameExternal103CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal104CreateInstance | null&gt;(GD0GameExternal104CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal105CreateInstance | null&gt;(GD0GameExternal105CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal106CreateInstance | null&gt;(GD0GameExternal106CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal107CreateInstance | null&gt;(GD0GameExternal107CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal108CreateInstance | null&gt;(GD0GameExternal108CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal109CreateInstance | null&gt;(GD0GameExternal109CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal110CreateInstance | null&gt;(GD0GameExternal110CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal111CreateInstance | null&gt;(GD0GameExternal111CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal112CreateInstance | null&gt;(GD0GameExternal112CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal113CreateInstance | null&gt;(GD0GameExternal113CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal114CreateInstance | null&gt;(GD0GameExternal114CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal115CreateInstance | null&gt;(GD0GameExternal115CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal116CreateInstance | null&gt;(GD0GameExternal116CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal117CreateInstance | null&gt;(GD0GameExternal117CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal118CreateInstance | null&gt;(GD0GameExternal118CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal119CreateInstance | null&gt;(GD0GameExternal119CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal120CreateInstance | null&gt;(GD0GameExternal120CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal121CreateInstance | null&gt;(GD0GameExternal121CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal122CreateInstance | null&gt;(GD0GameExternal122CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal123CreateInstance | null&gt;(GD0GameExternal123CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal124CreateInstance | null&gt;(GD0GameExternal124CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal125CreateInstance | null&gt;(GD0GameExternal125CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal126CreateInstance | null&gt;(GD0GameExternal126CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>            jnp&lt;GD0GameExternal127CreateInstance | null&gt;(GD0GameExternal127CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal128CreateInstance | null&gt;(GD0GameExternal128CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal129CreateInstance | null&gt;(GD0GameExternal129CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal130CreateInstance | null&gt;(GD0GameExternal130CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal131CreateInstance | null&gt;(GD0GameExternal131CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal132CreateInstance | null&gt;(GD0GameExternal132CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal133CreateInstance | null&gt;(GD0GameExternal133CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal134CreateInstance | null&gt;(GD0GameExternal134CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal135CreateInstance | null&gt;(GD0GameExternal135CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal136CreateInstance | null&gt;(GD0GameExternal136CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal137CreateInstance | null&gt;(GD0GameExternal137CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal138CreateInstance | null&gt;(GD0GameExternal138CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal139CreateInstance | null&gt;(GD0GameExternal139CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal140CreateInstance | null&gt;(GD0GameExternal140CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal141CreateInstance | null&gt;(GD0GameExternal141CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal142CreateInstance | null&gt;(GD0GameExternal142CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal143CreateInstance | null&gt;(GD0GameExternal143CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal144CreateInstance | null&gt;(GD0GameExternal144CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal145CreateInstance | null&gt;(GD0GameExternal145CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal146CreateInstance | null&gt;(GD0GameExternal146CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal147CreateInstance | null&gt;(GD0GameExternal147CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal148CreateInstance | null&gt;(GD0GameExternal148CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal149CreateInstance | null&gt;(GD0GameExternal149CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal150CreateInstance | null&gt;(GD0GameExternal150CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal151CreateInstance | null&gt;(GD0GameExternal151CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal152CreateInstance | null&gt;(GD0GameExternal152CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal153CreateInstance | null&gt;(GD0GameExternal153CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal154CreateInstance | null&gt;(GD0GameExternal154CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal155CreateInstance | null&gt;(GD0GameExternal155CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal156CreateInstance | null&gt;(GD0GameExternal156CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal157CreateInstance | null&gt;(GD0GameExternal157CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal158CreateInstance | null&gt;(GD0GameExternal158CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal159CreateInstance | null&gt;(GD0GameExternal159CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal160CreateInstance | null&gt;(GD0GameExternal160CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal161CreateInstance | null&gt;(GD0GameExternal161CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal162CreateInstance | null&gt;(GD0GameExternal162CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal163CreateInstance | null&gt;(GD0GameExternal163CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal164CreateInstance | null&gt;(GD0GameExternal164CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal165CreateInstance | null&gt;(GD0GameExternal165CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal166CreateInstance | null&gt;(GD0GameExternal166CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal167CreateInstance | null&gt;(GD0GameExternal167CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal168CreateInstance | null&gt;(GD0GameExternal168CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal169CreateInstance | null&gt;(GD0GameExternal169CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal170CreateInstance | null&gt;(GD0GameExternal170CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal171CreateInstance | null&gt;(GD0GameExternal171CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal172CreateInstance | null&gt;(GD0GameExternal172CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal173CreateInstance | null&gt;(GD0GameExternal173CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal174CreateInstance | null&gt;(GD0GameExternal174CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal175CreateInstance | null&gt;(GD0GameExternal175CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal176CreateInstance | null&gt;(GD0GameExternal176CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal177CreateInstance | null&gt;(GD0GameExternal177CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal178CreateInstance | null&gt;(GD0GameExternal178CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal179CreateInstance | null&gt;(GD0GameExternal179CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal180CreateInstance | null&gt;(GD0GameExternal180CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal181CreateInstance | null&gt;(GD0GameExternal181CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>            jnp&lt;GD0GameExternal182CreateInstance | null&gt;(GD0GameExternal182CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal183CreateInstance | null&gt;(GD0GameExternal183CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal184CreateInstance | null&gt;(GD0GameExternal184CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal185CreateInstance | null&gt;(GD0GameExternal185CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal186CreateInstance | null&gt;(GD0GameExternal186CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal187CreateInstance | null&gt;(GD0GameExternal187CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal188CreateInstance | null&gt;(GD0GameExternal188CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal189CreateInstance | null&gt;(GD0GameExternal189CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal190CreateInstance | null&gt;(GD0GameExternal190CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal191CreateInstance | null&gt;(GD0GameExternal191CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal192CreateInstance | null&gt;(GD0GameExternal192CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal193CreateInstance | null&gt;(GD0GameExternal193CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal194CreateInstance | null&gt;(GD0GameExternal194CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal195CreateInstance | null&gt;(GD0GameExternal195CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal196CreateInstance | null&gt;(GD0GameExternal196CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal197CreateInstance | null&gt;(GD0GameExternal197CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal198CreateInstance | null&gt;(GD0GameExternal198CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal199CreateInstance | null&gt;(GD0GameExternal199CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal200CreateInstance | null&gt;(GD0GameExternal200CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal201CreateInstance | null&gt;(GD0GameExternal201CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal202CreateInstance | null&gt;(GD0GameExternal202CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal203CreateInstance | null&gt;(GD0GameExternal203CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal204CreateInstance | null&gt;(GD0GameExternal204CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal205CreateInstance | null&gt;(GD0GameExternal205CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal206CreateInstance | null&gt;(GD0GameExternal206CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal207CreateInstance | null&gt;(GD0GameExternal207CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal208CreateInstance | null&gt;(GD0GameExternal208CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal209CreateInstance | null&gt;(GD0GameExternal209CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal210CreateInstance | null&gt;(GD0GameExternal210CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal211CreateInstance | null&gt;(GD0GameExternal211CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal212CreateInstance | null&gt;(GD0GameExternal212CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal213CreateInstance | null&gt;(GD0GameExternal213CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal214CreateInstance | null&gt;(GD0GameExternal214CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal215CreateInstance | null&gt;(GD0GameExternal215CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            return true;
        }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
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

//LayoutExternalEvent name=Phase1
@global export class GD0Game1ExternalLinkLayoutGDNode extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0Game1ExternalLinkLayoutGDNode";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0Game1ExternalLinkLayoutGDNode.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0Game1ExternalLinkLayoutGDNode.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0Game1ExternalLinkLayoutGDNode.jclinitDone = true;
        GD0Game1ExternalLinkLayoutGDNode.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: Object | null = null;
    static get instance(): Object | null {
        GD0Game1ExternalLinkLayoutGDNode.jclinit();
        return GD0Game1ExternalLinkLayoutGDNode.jv_instance;
    }
    static set instance(value: Object | null) {
        GD0Game1ExternalLinkLayoutGDNode.jclinit();
        GD0Game1ExternalLinkLayoutGDNode.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0Game1ExternalLinkLayoutGDNode.jv_instance = jnp(NullUtil.getInstance()).NULL_OBJECT;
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

    jfields_GD0Game1ExternalLinkLayoutGDNode(): void {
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
    

    static getInstance(): GD0Game1ExternalLinkLayoutGDNode | null {
        if (JThrowable.pending !== null) return null;
        if (GD0Game1ExternalLinkLayoutGDNode.instance == changetype&lt;Object | null&gt;(jnp(NullUtil.getInstance()).NULL_OBJECT)) { if (JThrowable.pending !== null) return null;
            { const jt = new GD0Game1ExternalLinkLayoutGDNode().jinit_GD0Game1ExternalLinkLayoutGDNode_0(); if (JThrowable.pending !== null) return null; GD0Game1ExternalLinkLayoutGDNode.instance = jt; }; if (JThrowable.pending !== null) return null;
        } if (JThrowable.pending !== null) return null;
        return changetype&lt;GD0Game1ExternalLinkLayoutGDNode | null&gt;(GD0Game1ExternalLinkLayoutGDNode.instance);
    }
    

    jinit_GD0Game1ExternalLinkLayoutGDNode_0(): GD0Game1ExternalLinkLayoutGDNode {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD0Game1ExternalLinkLayoutGDNode();
        return this;
    }
    

    init(imageResources: GD0SpecialAnimationImageResources | null, resources: GD0SpecialAnimationGDResources | null): void {
        if (JThrowable.pending !== null) return;
        do {
            jnn(this.logUtil).putF(jnn(this.commonStrings).START, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
            let scale: f32 = jnn(GD0LayoutUtil.getInstance()).scale; if (JThrowable.pending !== null) break;
            let scaleLayout: i32 = 1;
            let scaleTouchButtons: f32 = (&lt;f32&gt;1.0);
            if (JArrays.getn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_7074) != null) { if (JThrowable.pending !== null) break;
                { JThrowable.raise(new JRuntimeException().jinit_JRuntimeException_1("7074")); break; }
            } if (JThrowable.pending !== null) break;
            let NODE_7074: GDNode | null = new GD0Game1ExternalLinkLayoutGDNode_Anon_init_1().jinit_GD0Game1ExternalLinkLayoutGDNode_Anon_init_1_1(7074); if (JThrowable.pending !== null) break;
            JArrays.putn(jnn(this.gameGlobals).nodeArray, jnn(this.gameGlobals).NODE_7074, NODE_7074); if (JThrowable.pending !== null) break;
            jnn(this.globals).PortraitBasesGDNode = NODE_7074; if (JThrowable.pending !== null) break;
            jnn(this.logUtil).putF(jnn(this.commonStrings).END, this, jnn(this.commonStrings).CONSTRUCTOR); if (JThrowable.pending !== null) break;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.CONSTRUCTOR, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
}

@global export class GD0Game1ExternalLinkLayoutGDNode_Anon_init_1 extends GDNode {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0Game1ExternalLinkLayoutGDNode_Anon_init_1";
    }
    imageResources: GD0SpecialAnimationImageResources | null = null;
    resources: GD0SpecialAnimationGDResources | null = null;
    EVENT_AS_STRING_7074: string | null = null;

    jfields_GD0Game1ExternalLinkLayoutGDNode_Anon_init_1(): void {
        
        
        
    }
        

        jinit_GD0Game1ExternalLinkLayoutGDNode_Anon_init_1_1(jarg0: Object | null): GD0Game1ExternalLinkLayoutGDNode_Anon_init_1 {
            if (JThrowable.pending !== null) return this;
            super.jinit_GDNode_1(jarg0);
            this.jfields_GD0Game1ExternalLinkLayoutGDNode_Anon_init_1();
            { const jt = GD0SpecialAnimationImageResources.getInstance(); if (JThrowable.pending !== null) return this; this.imageResources = jt; }; if (JThrowable.pending !== null) return this;
            { const jt = GD0SpecialAnimationGDResources.getInstance(); if (JThrowable.pending !== null) return this; this.resources = jt; }; if (JThrowable.pending !== null) return this;
            this.EVENT_AS_STRING_7074 = "Event - nodeId=N72610 - 7074 position=2 totalRecursions=-1 type= disable=";
            return this;
        }
        

        process(): bool {
            if (JThrowable.pending !== null) return false;
            this.logUtil!.putF(jstr(this.EVENT_AS_STRING_7074) + jstr("PortraitBases"), this, this.commonStrings!.PROCESS); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal0CreateInstance | null&gt;(GD0GameExternal0CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal1CreateInstance | null&gt;(GD0GameExternal1CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal2CreateInstance | null&gt;(GD0GameExternal2CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal3CreateInstance | null&gt;(GD0GameExternal3CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal4CreateInstance | null&gt;(GD0GameExternal4CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal5CreateInstance | null&gt;(GD0GameExternal5CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal6CreateInstance | null&gt;(GD0GameExternal6CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal7CreateInstance | null&gt;(GD0GameExternal7CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal8CreateInstance | null&gt;(GD0GameExternal8CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal9CreateInstance | null&gt;(GD0GameExternal9CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal10CreateInstance | null&gt;(GD0GameExternal10CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal11CreateInstance | null&gt;(GD0GameExternal11CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal12CreateInstance | null&gt;(GD0GameExternal12CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal13CreateInstance | null&gt;(GD0GameExternal13CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal14CreateInstance | null&gt;(GD0GameExternal14CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>            jnp&lt;GD0GameExternal15CreateInstance | null&gt;(GD0GameExternal15CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal16CreateInstance | null&gt;(GD0GameExternal16CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal17CreateInstance | null&gt;(GD0GameExternal17CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal18CreateInstance | null&gt;(GD0GameExternal18CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal19CreateInstance | null&gt;(GD0GameExternal19CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal20CreateInstance | null&gt;(GD0GameExternal20CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal21CreateInstance | null&gt;(GD0GameExternal21CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal22CreateInstance | null&gt;(GD0GameExternal22CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal23CreateInstance | null&gt;(GD0GameExternal23CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal24CreateInstance | null&gt;(GD0GameExternal24CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal25CreateInstance | null&gt;(GD0GameExternal25CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal26CreateInstance | null&gt;(GD0GameExternal26CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal27CreateInstance | null&gt;(GD0GameExternal27CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal28CreateInstance | null&gt;(GD0GameExternal28CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal29CreateInstance | null&gt;(GD0GameExternal29CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal30CreateInstance | null&gt;(GD0GameExternal30CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal31CreateInstance | null&gt;(GD0GameExternal31CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal32CreateInstance | null&gt;(GD0GameExternal32CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal33CreateInstance | null&gt;(GD0GameExternal33CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal34CreateInstance | null&gt;(GD0GameExternal34CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal35CreateInstance | null&gt;(GD0GameExternal35CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal36CreateInstance | null&gt;(GD0GameExternal36CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal37CreateInstance | null&gt;(GD0GameExternal37CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal38CreateInstance | null&gt;(GD0GameExternal38CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal39CreateInstance | null&gt;(GD0GameExternal39CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal40CreateInstance | null&gt;(GD0GameExternal40CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal41CreateInstance | null&gt;(GD0GameExternal41CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal42CreateInstance | null&gt;(GD0GameExternal42CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal43CreateInstance | null&gt;(GD0GameExternal43CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal44CreateInstance | null&gt;(GD0GameExternal44CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal45CreateInstance | null&gt;(GD0GameExternal45CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal46CreateInstance | null&gt;(GD0GameExternal46CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal47CreateInstance | null&gt;(GD0GameExternal47CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal48CreateInstance | null&gt;(GD0GameExternal48CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal49CreateInstance | null&gt;(GD0GameExternal49CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal50CreateInstance | null&gt;(GD0GameExternal50CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal51CreateInstance | null&gt;(GD0GameExternal51CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal52CreateInstance | null&gt;(GD0GameExternal52CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal53CreateInstance | null&gt;(GD0GameExternal53CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal54CreateInstance | null&gt;(GD0GameExternal54CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal55CreateInstance | null&gt;(GD0GameExternal55CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal56CreateInstance | null&gt;(GD0GameExternal56CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal57CreateInstance | null&gt;(GD0GameExternal57CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal58CreateInstance | null&gt;(GD0GameExternal58CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal59CreateInstance | null&gt;(GD0GameExternal59CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal60CreateInstance | null&gt;(GD0GameExternal60CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal61CreateInstance | null&gt;(GD0GameExternal61CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal62CreateInstance | null&gt;(GD0GameExternal62CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal63CreateInstance | null&gt;(GD0GameExternal63CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal64CreateInstance | null&gt;(GD0GameExternal64CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal65CreateInstance | null&gt;(GD0GameExternal65CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal66CreateInstance | null&gt;(GD0GameExternal66CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal67CreateInstance | null&gt;(GD0GameExternal67CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal68CreateInstance | null&gt;(GD0GameExternal68CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal69CreateInstance | null&gt;(GD0GameExternal69CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal70CreateInstance | null&gt;(GD0GameExternal70CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>            jnp&lt;GD0GameExternal71CreateInstance | null&gt;(GD0GameExternal71CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal72CreateInstance | null&gt;(GD0GameExternal72CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal73CreateInstance | null&gt;(GD0GameExternal73CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal74CreateInstance | null&gt;(GD0GameExternal74CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal75CreateInstance | null&gt;(GD0GameExternal75CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal76CreateInstance | null&gt;(GD0GameExternal76CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal77CreateInstance | null&gt;(GD0GameExternal77CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal78CreateInstance | null&gt;(GD0GameExternal78CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal79CreateInstance | null&gt;(GD0GameExternal79CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal80CreateInstance | null&gt;(GD0GameExternal80CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal81CreateInstance | null&gt;(GD0GameExternal81CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal82CreateInstance | null&gt;(GD0GameExternal82CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal83CreateInstance | null&gt;(GD0GameExternal83CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal84CreateInstance | null&gt;(GD0GameExternal84CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal85CreateInstance | null&gt;(GD0GameExternal85CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal86CreateInstance | null&gt;(GD0GameExternal86CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal87CreateInstance | null&gt;(GD0GameExternal87CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal88CreateInstance | null&gt;(GD0GameExternal88CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal89CreateInstance | null&gt;(GD0GameExternal89CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal90CreateInstance | null&gt;(GD0GameExternal90CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal91CreateInstance | null&gt;(GD0GameExternal91CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal92CreateInstance | null&gt;(GD0GameExternal92CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal93CreateInstance | null&gt;(GD0GameExternal93CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal94CreateInstance | null&gt;(GD0GameExternal94CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal95CreateInstance | null&gt;(GD0GameExternal95CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal96CreateInstance | null&gt;(GD0GameExternal96CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal97CreateInstance | null&gt;(GD0GameExternal97CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal98CreateInstance | null&gt;(GD0GameExternal98CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal99CreateInstance | null&gt;(GD0GameExternal99CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal100CreateInstance | null&gt;(GD0GameExternal100CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal101CreateInstance | null&gt;(GD0GameExternal101CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal102CreateInstance | null&gt;(GD0GameExternal102CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal103CreateInstance | null&gt;(GD0GameExternal103CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal104CreateInstance | null&gt;(GD0GameExternal104CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal105CreateInstance | null&gt;(GD0GameExternal105CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal106CreateInstance | null&gt;(GD0GameExternal106CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal107CreateInstance | null&gt;(GD0GameExternal107CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal108CreateInstance | null&gt;(GD0GameExternal108CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal109CreateInstance | null&gt;(GD0GameExternal109CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal110CreateInstance | null&gt;(GD0GameExternal110CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal111CreateInstance | null&gt;(GD0GameExternal111CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal112CreateInstance | null&gt;(GD0GameExternal112CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal113CreateInstance | null&gt;(GD0GameExternal113CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal114CreateInstance | null&gt;(GD0GameExternal114CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal115CreateInstance | null&gt;(GD0GameExternal115CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal116CreateInstance | null&gt;(GD0GameExternal116CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal117CreateInstance | null&gt;(GD0GameExternal117CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal118CreateInstance | null&gt;(GD0GameExternal118CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal119CreateInstance | null&gt;(GD0GameExternal119CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal120CreateInstance | null&gt;(GD0GameExternal120CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal121CreateInstance | null&gt;(GD0GameExternal121CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal122CreateInstance | null&gt;(GD0GameExternal122CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal123CreateInstance | null&gt;(GD0GameExternal123CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal124CreateInstance | null&gt;(GD0GameExternal124CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal125CreateInstance | null&gt;(GD0GameExternal125CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal126CreateInstance | null&gt;(GD0GameExternal126CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>            jnp&lt;GD0GameExternal127CreateInstance | null&gt;(GD0GameExternal127CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal128CreateInstance | null&gt;(GD0GameExternal128CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal129CreateInstance | null&gt;(GD0GameExternal129CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal130CreateInstance | null&gt;(GD0GameExternal130CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal131CreateInstance | null&gt;(GD0GameExternal131CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal132CreateInstance | null&gt;(GD0GameExternal132CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal133CreateInstance | null&gt;(GD0GameExternal133CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal134CreateInstance | null&gt;(GD0GameExternal134CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal135CreateInstance | null&gt;(GD0GameExternal135CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal136CreateInstance | null&gt;(GD0GameExternal136CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal137CreateInstance | null&gt;(GD0GameExternal137CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal138CreateInstance | null&gt;(GD0GameExternal138CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal139CreateInstance | null&gt;(GD0GameExternal139CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal140CreateInstance | null&gt;(GD0GameExternal140CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal141CreateInstance | null&gt;(GD0GameExternal141CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal142CreateInstance | null&gt;(GD0GameExternal142CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal143CreateInstance | null&gt;(GD0GameExternal143CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal144CreateInstance | null&gt;(GD0GameExternal144CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal145CreateInstance | null&gt;(GD0GameExternal145CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal146CreateInstance | null&gt;(GD0GameExternal146CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal147CreateInstance | null&gt;(GD0GameExternal147CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal148CreateInstance | null&gt;(GD0GameExternal148CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal149CreateInstance | null&gt;(GD0GameExternal149CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal150CreateInstance | null&gt;(GD0GameExternal150CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal151CreateInstance | null&gt;(GD0GameExternal151CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal152CreateInstance | null&gt;(GD0GameExternal152CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal153CreateInstance | null&gt;(GD0GameExternal153CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal154CreateInstance | null&gt;(GD0GameExternal154CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal155CreateInstance | null&gt;(GD0GameExternal155CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal156CreateInstance | null&gt;(GD0GameExternal156CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal157CreateInstance | null&gt;(GD0GameExternal157CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal158CreateInstance | null&gt;(GD0GameExternal158CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal159CreateInstance | null&gt;(GD0GameExternal159CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal160CreateInstance | null&gt;(GD0GameExternal160CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal161CreateInstance | null&gt;(GD0GameExternal161CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal162CreateInstance | null&gt;(GD0GameExternal162CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal163CreateInstance | null&gt;(GD0GameExternal163CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal164CreateInstance | null&gt;(GD0GameExternal164CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal165CreateInstance | null&gt;(GD0GameExternal165CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal166CreateInstance | null&gt;(GD0GameExternal166CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal167CreateInstance | null&gt;(GD0GameExternal167CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal168CreateInstance | null&gt;(GD0GameExternal168CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal169CreateInstance | null&gt;(GD0GameExternal169CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal170CreateInstance | null&gt;(GD0GameExternal170CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal171CreateInstance | null&gt;(GD0GameExternal171CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal172CreateInstance | null&gt;(GD0GameExternal172CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal173CreateInstance | null&gt;(GD0GameExternal173CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal174CreateInstance | null&gt;(GD0GameExternal174CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal175CreateInstance | null&gt;(GD0GameExternal175CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal176CreateInstance | null&gt;(GD0GameExternal176CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal177CreateInstance | null&gt;(GD0GameExternal177CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal178CreateInstance | null&gt;(GD0GameExternal178CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal179CreateInstance | null&gt;(GD0GameExternal179CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal180CreateInstance | null&gt;(GD0GameExternal180CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal181CreateInstance | null&gt;(GD0GameExternal181CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>            jnp&lt;GD0GameExternal182CreateInstance | null&gt;(GD0GameExternal182CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal183CreateInstance | null&gt;(GD0GameExternal183CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal184CreateInstance | null&gt;(GD0GameExternal184CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal185CreateInstance | null&gt;(GD0GameExternal185CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal186CreateInstance | null&gt;(GD0GameExternal186CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal187CreateInstance | null&gt;(GD0GameExternal187CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal188CreateInstance | null&gt;(GD0GameExternal188CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal189CreateInstance | null&gt;(GD0GameExternal189CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal190CreateInstance | null&gt;(GD0GameExternal190CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal191CreateInstance | null&gt;(GD0GameExternal191CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal192CreateInstance | null&gt;(GD0GameExternal192CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal193CreateInstance | null&gt;(GD0GameExternal193CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal194CreateInstance | null&gt;(GD0GameExternal194CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal195CreateInstance | null&gt;(GD0GameExternal195CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal196CreateInstance | null&gt;(GD0GameExternal196CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal197CreateInstance | null&gt;(GD0GameExternal197CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal198CreateInstance | null&gt;(GD0GameExternal198CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal199CreateInstance | null&gt;(GD0GameExternal199CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal200CreateInstance | null&gt;(GD0GameExternal200CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal201CreateInstance | null&gt;(GD0GameExternal201CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal202CreateInstance | null&gt;(GD0GameExternal202CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal203CreateInstance | null&gt;(GD0GameExternal203CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal204CreateInstance | null&gt;(GD0GameExternal204CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal205CreateInstance | null&gt;(GD0GameExternal205CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal206CreateInstance | null&gt;(GD0GameExternal206CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal207CreateInstance | null&gt;(GD0GameExternal207CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal208CreateInstance | null&gt;(GD0GameExternal208CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal209CreateInstance | null&gt;(GD0GameExternal209CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal210CreateInstance | null&gt;(GD0GameExternal210CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal211CreateInstance | null&gt;(GD0GameExternal211CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal212CreateInstance | null&gt;(GD0GameExternal212CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal213CreateInstance | null&gt;(GD0GameExternal213CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal214CreateInstance | null&gt;(GD0GameExternal214CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            jnp&lt;GD0GameExternal215CreateInstance | null&gt;(GD0GameExternal215CreateInstance.getInstance()).init(this.imageResources, this.resources); if (JThrowable.pending !== null) return false;
            return true;
        }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
