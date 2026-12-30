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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *instancesAsString=,
 */
// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import org.allbinary.animation.AnimationBehavior
// import org.allbinary.animation.special.SpecialAnimation
// import org.allbinary.AndroidUtil
// import org.allbinary.J2MEUtil
// import org.allbinary.game.layout.GDConfig

//Game name=</xsl:text><xsl:value-of select="/game/properties/name"/><xsl:text>
@global export class GDGlobalSpecialAnimationResources extends SpecialAnimation {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGlobalSpecialAnimationResources";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGlobalSpecialAnimationResources.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGlobalSpecialAnimationResources.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGlobalSpecialAnimationResources.jclinitDone = true;
        GDGlobalSpecialAnimationResources.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDGlobalSpecialAnimationResources | null = null;
    static get instance(): GDGlobalSpecialAnimationResources | null {
        GDGlobalSpecialAnimationResources.jclinit();
        return GDGlobalSpecialAnimationResources.jv_instance;
    }
    static set instance(value: GDGlobalSpecialAnimationResources | null) {
        GDGlobalSpecialAnimationResources.jclinit();
        GDGlobalSpecialAnimationResources.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDGlobalSpecialAnimationResources.jv_instance = new GDGlobalSpecialAnimationResources().jinit_GDGlobalSpecialAnimationResources_0();
    }
    

    static getInstance(): GDGlobalSpecialAnimationResources | null {
        return GDGlobalSpecialAnimationResources.instance;
    }
    

    jinit_GDGlobalSpecialAnimationResources_0(): GDGlobalSpecialAnimationResources {
        if (JThrowable.pending !== null) return this;
        super.jinit_SpecialAnimation_1(AnimationBehavior.getInstance()); if (JThrowable.pending !== null) return this;
        return this;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
