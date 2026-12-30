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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLazyResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

@global export class GDLazyResources extends JObject {

    jclassName(): string {
        return "org.allbinary.game.gd.resource.GDLazyResources";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDLazyResources.jclinitDone) return;
        const jsaved = JThrowable.take(); GDLazyResources.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDLazyResources.jclinitDone = true;
        GDLazyResources.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDLazyResources | null = null;
    static get instance(): GDLazyResources | null {
        GDLazyResources.jclinit();
        return GDLazyResources.jv_instance;
    }
    static set instance(value: GDLazyResources | null) {
        GDLazyResources.jclinit();
        GDLazyResources.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDLazyResources.jv_instance = new GDLazyResources().jinit_GDLazyResources_0();
    }
    gdResources: GDResources | null = null;
    imageResourceWidthArray: StaticArray&lt;i32&gt; | null = null;
    imageResourceHeightArray: StaticArray&lt;i32&gt; | null = null;
    requiredResourcesBeforeLoadingArray: StaticArray&lt;string | null&gt; | null = null;

    jfields_GDLazyResources(): void {
    this.gdResources = GDResources.getInstance();
    this.imageResourceWidthArray = StaticArray.fromArray&lt;i32&gt;([32, 5, 512, 512, 512, 2048, 64, 2048, 48, 8, 16, 48, 48, 48]);
    this.imageResourceHeightArray = StaticArray.fromArray&lt;i32&gt;([32, 8, 512, 512, 512, 1365, 64, 1583, 48, 8, 16, 48, 48, 48]);
    this.requiredResourcesBeforeLoadingArray = StaticArray.fromArray&lt;string | null&gt;([]);
    }

    jinit_GDLazyResources_0(): GDLazyResources {
        super.jinit_JObject_0();
        this.jfields_GDLazyResources();
        return this;
    }
    

    static getInstance(): GDLazyResources | null {
        return GDLazyResources.instance;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
