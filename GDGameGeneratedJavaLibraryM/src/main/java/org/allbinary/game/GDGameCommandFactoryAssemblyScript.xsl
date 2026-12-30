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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameCommandFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 *
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 *
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 *
 * Created By: Travis Berthelot
 * 
 */
// Generated Code Do Not Modify
// package org.allbinary.game
// import javax.microedition.lcdui.Command
// import org.allbinary.logic.string.StringUtil

@global export class GDGameCommandFactory extends JObject {

    jclassName(): string {
        return "org.allbinary.game.GDGameCommandFactory";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDGameCommandFactory.jclinitDone) return;
        const jsaved = JThrowable.take(); GDGameCommandFactory.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDGameCommandFactory.jclinitDone = true;
        GDGameCommandFactory.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDGameCommandFactory | null = null;
    static get instance(): GDGameCommandFactory | null {
        GDGameCommandFactory.jclinit();
        return GDGameCommandFactory.jv_instance;
    }
    static set instance(value: GDGameCommandFactory | null) {
        GDGameCommandFactory.jclinit();
        GDGameCommandFactory.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDGameCommandFactory.jv_instance = new GDGameCommandFactory().jinit_GDGameCommandFactory_0();
    }
    PHASE1_GD_LAYOUT: Command | null = null;
    TITLE_GD_LAYOUT: Command | null = null;

    jfields_GDGameCommandFactory(): void {
    this.PHASE1_GD_LAYOUT = new Command().jinit_Command_4("Phase1", jnp(StringUtil.getInstance()).EMPTY_STRING, Command.SCREEN, 1);
    this.TITLE_GD_LAYOUT = new Command().jinit_Command_4("Title", jnp(StringUtil.getInstance()).EMPTY_STRING, Command.SCREEN, 1);
    }

    jinit_GDGameCommandFactory_0(): GDGameCommandFactory {
        super.jinit_JObject_0();
        this.jfields_GDGameCommandFactory();
        return this;
    }
    

    static getInstance(): GDGameCommandFactory | null {
        return GDGameCommandFactory.instance;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
