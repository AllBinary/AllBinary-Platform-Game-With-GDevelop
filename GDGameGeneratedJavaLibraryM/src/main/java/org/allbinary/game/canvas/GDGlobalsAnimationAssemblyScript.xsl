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
<xsl:when test="true()"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsAnimation</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *objectsGroupsAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import javax.microedition.lcdui.Graphics
// import org.json.me.JSONArray
// import org.json.me.JSONObject
// import org.allbinary.game.canvas.GDExtensionGDNodes
// import org.allbinary.game.layer.GDGameLayer
// import org.allbinary.game.layout.GDUtil
// import org.allbinary.graphics.PointFactory
// import org.allbinary.graphics.color.BasicColorFactory
// import org.allbinary.graphics.color.BasicColorSetUtil
// import org.allbinary.logic.communication.log.LogUtil
// import org.allbinary.logic.io.file.FileSystem
// import org.allbinary.string.CommonStrings
// import org.allbinary.logic.NullUtil
// import org.allbinary.util.ArrayUtil
// import org.allbinary.util.BasicArrayList
// import org.allbinary.util.BasicArrayListD
// import org.allbinary.TsUtil

//Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
@global export class GDGlobalsSpecialAnimation extends GDSpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGlobalsSpecialAnimation";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGlobalsSpecialAnimation.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGlobalsSpecialAnimation.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGlobalsSpecialAnimation.jclinitDone = true;
        GDGlobalsSpecialAnimation.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDGlobalsSpecialAnimation | null = null;
    static get instance(): GDGlobalsSpecialAnimation | null {
        GDGlobalsSpecialAnimation.jclinit();
        return GDGlobalsSpecialAnimation.jv_instance;
    }
    static set instance(value: GDGlobalsSpecialAnimation | null) {
        GDGlobalsSpecialAnimation.jclinit();
        GDGlobalsSpecialAnimation.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDGlobalsSpecialAnimation.jv_instance = new GDGlobalsSpecialAnimation().jinit_GDGlobalsSpecialAnimation_0();
    }
    nullUtil: NullUtil | null = null;
    arrayUtil: ArrayUtil | null = null;
    pointFactory: PointFactory | null = null;
    gdUtil: GDUtil | null = null;
    gameGlobals: GDGameGlobals | null = null;
    gdExtensionGDNodes: GDExtensionGDNodes | null = null;

    jfields_GDGlobalsSpecialAnimation(): void {
    this.nullUtil = NullUtil.getInstance();
    this.arrayUtil = ArrayUtil.getInstance();
    this.pointFactory = PointFactory.getInstance();
    this.gdUtil = GDUtil.getInstance();
    this.gameGlobals = GDGameGlobals.getInstance();
    this.gdExtensionGDNodes = GDExtensionGDNodes.getInstance();
    }
    

    static getInstance(): GDGlobalsSpecialAnimation | null {
        return GDGlobalsSpecialAnimation.instance;
    }
    

    jinit_GDGlobalsSpecialAnimation_0(): GDGlobalsSpecialAnimation {
        if (JThrowable.pending !== null) return this;
        super.jinit_GDSpecialAnimation_0();
        this.jfields_GDGlobalsSpecialAnimation();
        this.logUtil!.putF(this.commonStrings!.CONSTRUCTOR, this, this.commonStrings!.CONSTRUCTOR); if (JThrowable.pending !== null) return this;
        return this;
    }
    

    process_1_long(timeDelta: i64): void {
        if (JThrowable.pending !== null) return;
        do {
            let size: i32 = 0;
        } while (false); if (JThrowable.pending != null &amp;&amp; JThrowable.pending !== JThrowable.RETURN_SIGNAL) {
            let e: JException | null = changetype&lt;JException | null&gt;(JThrowable.take());
            this.logUtil!.put(this.commonStrings!.EXCEPTION, this, this.commonStrings!.PROCESS, e); if (JThrowable.pending !== null) return;
        } if (JThrowable.pending !== null) return;
    }
    

    paint(graphics: Graphics | null, x: i32, y: i32): void {
        if (JThrowable.pending !== null) return;
        let basicColorUtil: BasicColorSetUtil | null = BasicColorSetUtil.getInstance(); if (JThrowable.pending !== null) return;
        basicColorUtil!.setBasicColorP3(graphics, jnp(BasicColorFactory.getInstance()).RED, jnp(BasicColorFactory.getInstance()).RED!.intValue()); if (JThrowable.pending !== null) return;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
