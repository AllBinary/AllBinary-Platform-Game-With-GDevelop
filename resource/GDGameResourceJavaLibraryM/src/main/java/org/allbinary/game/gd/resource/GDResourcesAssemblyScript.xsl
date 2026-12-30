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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>// Generated Code Do Not Modify
// package org.allbinary.game.gd.resource

@global export class GDResources extends JObject {

    jclassName(): string {
        return "org.allbinary.game.gd.resource.GDResources";
    }

    @lazy static jclinitDone: bool = false;

    static jclinit(): void {
        if (GDResources.jclinitDone) return;
        const jsaved = JThrowable.take(); GDResources.jclinitRun(); if (jsaved !== null) JThrowable.pending = jsaved;
    }
    static jclinitRun(): void {
        GDResources.jclinitDone = true;
        GDResources.jclinit_instance(); if (JThrowable.pending !== null) return;
    }
    @lazy static jv_instance: GDResources | null = null;
    static get instance(): GDResources | null {
        GDResources.jclinit();
        return GDResources.jv_instance;
    }
    static set instance(value: GDResources | null) {
        GDResources.jclinit();
        GDResources.jv_instance = value;
    }
    static jclinit_instance(): void {
        GDResources.jv_instance = new GDResources().jinit_GDResources_0();
    }
    currentLayoutRequiredTotal: i32 = 0;
    BLANK: string | null = null;
    BASE: string | null = null;
    LEFT: string | null = null;
    RIGHT: string | null = null;
    FIRE: string | null = null;
    BG_2: string | null = null;
    SPACESTATION_002: string | null = null;
    BALACTIC_BACKGROUND_H_01_VH: string | null = null;
    PLAYER_18_25_SPACE_SHIPS_46: string | null = null;
    LASER: string | null = null;
    BOMB: string | null = null;
    A18_25_SPACE_SHIPS_05: string | null = null;
    A18_25_SPACE_SHIPS_29: string | null = null;
    A18_25_SPACE_SHIPS_44: string | null = null;
    resourceStringArray: StaticArray&lt;string | null&gt; | null = null;

    jfields_GDResources(): void {
    this.currentLayoutRequiredTotal = 0;
    this.BLANK = "blank.png";
    this.BASE = "base.png";
    this.LEFT = "left.png";
    this.RIGHT = "right.png";
    this.FIRE = "fire.png";
    this.BG_2 = "bg_2.png";
    this.SPACESTATION_002 = "spacestation_002.png";
    this.BALACTIC_BACKGROUND_H_01_VH = "balactic_background_h_01_vh.png";
    this.PLAYER_18_25_SPACE_SHIPS_46 = "player_18_25_space_ships_46.png";
    this.LASER = "laser.png";
    this.BOMB = "bomb.png";
    this.A18_25_SPACE_SHIPS_05 = "a18_25_space_ships_05.png";
    this.A18_25_SPACE_SHIPS_29 = "a18_25_space_ships_29.png";
    this.A18_25_SPACE_SHIPS_44 = "a18_25_space_ships_44.png";
    this.resourceStringArray = StaticArray.fromArray&lt;string | null&gt;([this.BLANK, this.BASE, this.LEFT, this.RIGHT, this.FIRE, this.BG_2, this.SPACESTATION_002, this.BALACTIC_BACKGROUND_H_01_VH, this.PLAYER_18_25_SPACE_SHIPS_46, this.LASER, this.BOMB, this.A18_25_SPACE_SHIPS_05, this.A18_25_SPACE_SHIPS_29, this.A18_25_SPACE_SHIPS_44]);
    }

    jinit_GDResources_0(): GDResources {
        super.jinit_JObject_0();
        this.jfields_GDResources();
        return this;
    }
    

    static getInstance(): GDResources | null {
        return GDResources.instance;
    }
}

</xsl:text>
</xsl:template>
</xsl:stylesheet>
