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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutUtil</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig

@global export class GD0LayoutUtil extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD0LayoutUtil";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD0LayoutUtil.jclinitDone) return;
        const jsaved = JThrowable.take(); GD0LayoutUtil.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD0LayoutUtil.jclinitDone = true;
        GD0LayoutUtil.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GD0LayoutUtil | null = null;
    static get instance(): GD0LayoutUtil | null {
        GD0LayoutUtil.jclinit();
        return GD0LayoutUtil.jv_instance;
    }
    static set instance(value: GD0LayoutUtil | null) {
        GD0LayoutUtil.jclinit();
        GD0LayoutUtil.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD0LayoutUtil.jv_instance = new GD0LayoutUtil().jinit_GD0LayoutUtil_0();
    }
    scale: f32 = 0.0;

    jfields_GD0LayoutUtil(): void {
    this.scale = jnp&lt;GDConfig | null&gt;(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0));
    }
    

    static getInstance(): GD0LayoutUtil | null {
        return GD0LayoutUtil.instance;
    }
    

    jinit_GD0LayoutUtil_0(): GD0LayoutUtil {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD0LayoutUtil();
        return this;
    }
}

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig

@global export class GD1LayoutUtil extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GD1LayoutUtil";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GD1LayoutUtil.jclinitDone) return;
        const jsaved = JThrowable.take(); GD1LayoutUtil.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GD1LayoutUtil.jclinitDone = true;
        GD1LayoutUtil.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GD1LayoutUtil | null = null;
    static get instance(): GD1LayoutUtil | null {
        GD1LayoutUtil.jclinit();
        return GD1LayoutUtil.jv_instance;
    }
    static set instance(value: GD1LayoutUtil | null) {
        GD1LayoutUtil.jclinit();
        GD1LayoutUtil.jv_instance = value;
    }
    static jclinit_instance(): void {
        GD1LayoutUtil.jv_instance = new GD1LayoutUtil().jinit_GD1LayoutUtil_0();
    }
    scale: f32 = 0.0;

    jfields_GD1LayoutUtil(): void {
    this.scale = jnp&lt;GDConfig | null&gt;(GDConfig.getInstance()).getGameScale((&lt;f32&gt;1.0), (&lt;f32&gt;1.0), (&lt;f32&gt;1.0));
    }
    

    static getInstance(): GD1LayoutUtil | null {
        return GD1LayoutUtil.instance;
    }
    

    jinit_GD1LayoutUtil_0(): GD1LayoutUtil {
        if (JThrowable.pending !== null) return this;
        super.jinit_JObject_0();
        this.jfields_GD1LayoutUtil();
        return this;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
