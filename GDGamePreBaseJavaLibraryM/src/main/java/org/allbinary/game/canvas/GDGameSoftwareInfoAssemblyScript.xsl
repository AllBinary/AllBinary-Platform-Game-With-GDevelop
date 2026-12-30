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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameSoftwareInfo</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.canvas
// import org.allbinary.logic.NullUtil
// import org.allbinary.logic.system.SoftwareInformation
// import org.allbinary.logic.system.security.licensing.ClientInformation

@global export class GDGameSoftwareInfo extends JObject {

    jclassName(): string {
        return "org.allbinary.game.canvas.GDGameSoftwareInfo";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGameSoftwareInfo.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGameSoftwareInfo.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGameSoftwareInfo.jclinitDone = true;
        GDGameSoftwareInfo.jclinit_TEMP_HACK_CLIENT_INFORMATION(); if (JThrowable.pending !== null) return;
        GDGameSoftwareInfo.jclinit_SINGLETON(); if (JThrowable.pending !== null) return;
    }
    static readonly USES_RIGHT_MOUSE_BUTTON: bool = false;
    @lazy static jv_TEMP_HACK_CLIENT_INFORMATION: Object | null = null;
    static get TEMP_HACK_CLIENT_INFORMATION(): Object | null {
        GDGameSoftwareInfo.jclinit();
        return GDGameSoftwareInfo.jv_TEMP_HACK_CLIENT_INFORMATION;
    }
    static set TEMP_HACK_CLIENT_INFORMATION(value: Object | null) {
        GDGameSoftwareInfo.jclinit();
        GDGameSoftwareInfo.jv_TEMP_HACK_CLIENT_INFORMATION = value;
    }
    static jclinit_TEMP_HACK_CLIENT_INFORMATION(): void {
        GDGameSoftwareInfo.jv_TEMP_HACK_CLIENT_INFORMATION = jnp(NullUtil.getInstance()).NULL_OBJECT;
    }
    @lazy static jv_SINGLETON: SoftwareInformation | null = null;
    static get SINGLETON(): SoftwareInformation | null {
        GDGameSoftwareInfo.jclinit();
        return GDGameSoftwareInfo.jv_SINGLETON;
    }
    static set SINGLETON(value: SoftwareInformation | null) {
        GDGameSoftwareInfo.jclinit();
        GDGameSoftwareInfo.jv_SINGLETON = value;
    }
    static jclinit_SINGLETON(): void {
        GDGameSoftwareInfo.jv_SINGLETON = new SoftwareInformation().jinit_SoftwareInformation_3("</xsl:text><xsl:value-of select="/game/properties/packageName"/><xsl:text>.GDGame", "1.2.0", "invaders");
    }

    jinit_GDGameSoftwareInfo_0(): GDGameSoftwareInfo {
        super.jinit_JObject_0();
        return this;
    }
    

    static setTempClientInformation(clientInformation: ClientInformation | null): void {
        if (JThrowable.pending !== null) return;
        GDGameSoftwareInfo.TEMP_HACK_CLIENT_INFORMATION = clientInformation;
    }
    

    static getInstance(): SoftwareInformation | null {
        return GDGameSoftwareInfo.SINGLETON;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
