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
<xsl:when test="$GDNAME='BombLaserretro003'"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$GDNAME='Laserretro004'"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$GDNAME='Lowrandom'"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort07'"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort08'"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$GDNAME='RetroExplosionShort10'"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$GDNAME='Twotone2'"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDSound</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.gd.resource*)

(*jclass GDBombLaserretro003Sound extends CompositeSound*)
TYPE
  GDBombLaserretro003Sound* = POINTER TO GDBombLaserretro003SoundDesc;
  GDBombLaserretro003SoundDesc* = RECORD (CompositeSoundDesc)
  END;
VAR
  GDBombLaserretro003Sound9090sinit: BOOLEAN;
  GDBombLaserretro003Sound9090sv90soundInterface*: Object;
PROCEDURE GDBombLaserretro003Sound9090sget90soundInterface*(): Object; BEGIN GDBombLaserretro003Sound9090clinit(); RETURN GDBombLaserretro003Sound9090sv90soundInterface END GDBombLaserretro003Sound9090sget90soundInterface;
PROCEDURE GDBombLaserretro003Sound9090sset90soundInterface*(v: Object): Object; BEGIN GDBombLaserretro003Sound9090clinit(); GDBombLaserretro003Sound9090sv90soundInterface := v; RETURN v END GDBombLaserretro003Sound9090sset90soundInterface;
PROCEDURE GDBombLaserretro003Sound9090clinit*();
BEGIN
    IF GDBombLaserretro003Sound9090sinit THEN RETURN END;
    GDBombLaserretro003Sound9090sinit := TRUE;
    CompositeSound9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDBombLaserretro003Sound9090sv90soundInterface := GDBombLaserretro003Sound9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDBombLaserretro003Sound9090clinit;
PROCEDURE GDBombLaserretro003Sound9090initFields*(this: GDBombLaserretro003Sound);
BEGIN
END GDBombLaserretro003Sound9090initFields;
PROCEDURE GDBombLaserretro003Sound9090init9009090p*(this: GDBombLaserretro003Sound);
BEGIN
        CompositeSound9090init9019090hT(this, jr90str("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav"));
        IF jr90exc # NIL THEN RETURN END;
        GDBombLaserretro003Sound9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDBombLaserretro003Sound9090init9009090p;
PROCEDURE GDBombLaserretro003Sound9090new9009090p*(): Object;
  VAR this: GDBombLaserretro003Sound;
BEGIN
    GDBombLaserretro003Sound9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDBombLaserretro003Sound9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDBombLaserretro003Sound9090new9009090p;
PROCEDURE GDBombLaserretro003Sound9090s90getInstance9009090p*(): Object;
BEGIN
    GDBombLaserretro003Sound9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDBombLaserretro003Sound9090sget90soundInterface();
    RETURN NIL;
END GDBombLaserretro003Sound9090s90getInstance9009090p;
PROCEDURE (VAR this: GDBombLaserretro003SoundDesc) m90getDuration9009090p90rI*(): INTEGER;
BEGIN
        RETURN 0;
    RETURN 0;
END m90getDuration9009090p90rI;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.gd.resource*)

(*jclass GDLaserretro004Sound extends CompositeSound*)
TYPE
  GDLaserretro004Sound* = POINTER TO GDLaserretro004SoundDesc;
  GDLaserretro004SoundDesc* = RECORD (CompositeSoundDesc)
  END;
VAR
  GDLaserretro004Sound9090sinit: BOOLEAN;
  GDLaserretro004Sound9090sv90soundInterface*: Object;
PROCEDURE GDLaserretro004Sound9090sget90soundInterface*(): Object; BEGIN GDLaserretro004Sound9090clinit(); RETURN GDLaserretro004Sound9090sv90soundInterface END GDLaserretro004Sound9090sget90soundInterface;
PROCEDURE GDLaserretro004Sound9090sset90soundInterface*(v: Object): Object; BEGIN GDLaserretro004Sound9090clinit(); GDLaserretro004Sound9090sv90soundInterface := v; RETURN v END GDLaserretro004Sound9090sset90soundInterface;
PROCEDURE GDLaserretro004Sound9090clinit*();
BEGIN
    IF GDLaserretro004Sound9090sinit THEN RETURN END;
    GDLaserretro004Sound9090sinit := TRUE;
    CompositeSound9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDLaserretro004Sound9090sv90soundInterface := GDLaserretro004Sound9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDLaserretro004Sound9090clinit;
PROCEDURE GDLaserretro004Sound9090initFields*(this: GDLaserretro004Sound);
BEGIN
END GDLaserretro004Sound9090initFields;
PROCEDURE GDLaserretro004Sound9090init9009090p*(this: GDLaserretro004Sound);
BEGIN
        CompositeSound9090init9019090hT(this, jr90str("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav"));
        IF jr90exc # NIL THEN RETURN END;
        GDLaserretro004Sound9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDLaserretro004Sound9090init9009090p;
PROCEDURE GDLaserretro004Sound9090new9009090p*(): Object;
  VAR this: GDLaserretro004Sound;
BEGIN
    GDLaserretro004Sound9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDLaserretro004Sound9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDLaserretro004Sound9090new9009090p;
PROCEDURE GDLaserretro004Sound9090s90getInstance9009090p*(): Object;
BEGIN
    GDLaserretro004Sound9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDLaserretro004Sound9090sget90soundInterface();
    RETURN NIL;
END GDLaserretro004Sound9090s90getInstance9009090p;
PROCEDURE (VAR this: GDLaserretro004SoundDesc) m90getDuration9009090p90rI*(): INTEGER;
BEGIN
        RETURN 0;
    RETURN 0;
END m90getDuration9009090p90rI;

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.gd.resource*)

(*jclass GDLowrandomSound extends CompositeSound*)
TYPE
  GDLowrandomSound* = POINTER TO GDLowrandomSoundDesc;
  GDLowrandomSoundDesc* = RECORD (CompositeSoundDesc)
  END;
VAR
  GDLowrandomSound9090sinit: BOOLEAN;
  GDLowrandomSound9090sv90soundInterface*: Object;
PROCEDURE GDLowrandomSound9090sget90soundInterface*(): Object; BEGIN GDLowrandomSound9090clinit(); RETURN GDLowrandomSound9090sv90soundInterface END GDLowrandomSound9090sget90soundInterface;
PROCEDURE GDLowrandomSound9090sset90soundInterface*(v: Object): Object; BEGIN GDLowrandomSound9090clinit(); GDLowrandomSound9090sv90soundInterface := v; RETURN v END GDLowrandomSound9090sset90soundInterface;
PROCEDURE GDLowrandomSound9090clinit*();
BEGIN
    IF GDLowrandomSound9090sinit THEN RETURN END;
    GDLowrandomSound9090sinit := TRUE;
    CompositeSound9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDLowrandomSound9090sv90soundInterface := GDLowrandomSound9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDLowrandomSound9090clinit;
PROCEDURE GDLowrandomSound9090initFields*(this: GDLowrandomSound);
BEGIN
END GDLowrandomSound9090initFields;
PROCEDURE GDLowrandomSound9090init9009090p*(this: GDLowrandomSound);
BEGIN
        CompositeSound9090init9019090hT(this, jr90str("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav"));
        IF jr90exc # NIL THEN RETURN END;
        GDLowrandomSound9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDLowrandomSound9090init9009090p;
PROCEDURE GDLowrandomSound9090new9009090p*(): Object;
  VAR this: GDLowrandomSound;
BEGIN
    GDLowrandomSound9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDLowrandomSound9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDLowrandomSound9090new9009090p;
PROCEDURE GDLowrandomSound9090s90getInstance9009090p*(): Object;
BEGIN
    GDLowrandomSound9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDLowrandomSound9090sget90soundInterface();
    RETURN NIL;
END GDLowrandomSound9090s90getInstance9009090p;
PROCEDURE (VAR this: GDLowrandomSoundDesc) m90getDuration9009090p90rI*(): INTEGER;
BEGIN
        RETURN 0;
    RETURN 0;
END m90getDuration9009090p90rI;

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.gd.resource*)

(*jclass GDRetroExplosionShort07Sound extends CompositeSound*)
TYPE
  GDRetroExplosionShort07Sound* = POINTER TO GDRetroExplosionShort07SoundDesc;
  GDRetroExplosionShort07SoundDesc* = RECORD (CompositeSoundDesc)
  END;
VAR
  GDRetroExplosionShort07Sound9090sinit: BOOLEAN;
  GDRetroExplosionShort07Sound9090sv90soundInterface*: Object;
PROCEDURE GDRetroExplosionShort07Sound9090sget90soundInterface*(): Object; BEGIN GDRetroExplosionShort07Sound9090clinit(); RETURN GDRetroExplosionShort07Sound9090sv90soundInterface END GDRetroExplosionShort07Sound9090sget90soundInterface;
PROCEDURE GDRetroExplosionShort07Sound9090sset90soundInterface*(v: Object): Object; BEGIN GDRetroExplosionShort07Sound9090clinit(); GDRetroExplosionShort07Sound9090sv90soundInterface := v; RETURN v END GDRetroExplosionShort07Sound9090sset90soundInterface;
PROCEDURE GDRetroExplosionShort07Sound9090clinit*();
BEGIN
    IF GDRetroExplosionShort07Sound9090sinit THEN RETURN END;
    GDRetroExplosionShort07Sound9090sinit := TRUE;
    CompositeSound9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDRetroExplosionShort07Sound9090sv90soundInterface := GDRetroExplosionShort07Sound9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDRetroExplosionShort07Sound9090clinit;
PROCEDURE GDRetroExplosionShort07Sound9090initFields*(this: GDRetroExplosionShort07Sound);
BEGIN
END GDRetroExplosionShort07Sound9090initFields;
PROCEDURE GDRetroExplosionShort07Sound9090init9009090p*(this: GDRetroExplosionShort07Sound);
BEGIN
        CompositeSound9090init9019090hT(this, jr90str("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav"));
        IF jr90exc # NIL THEN RETURN END;
        GDRetroExplosionShort07Sound9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDRetroExplosionShort07Sound9090init9009090p;
PROCEDURE GDRetroExplosionShort07Sound9090new9009090p*(): Object;
  VAR this: GDRetroExplosionShort07Sound;
BEGIN
    GDRetroExplosionShort07Sound9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDRetroExplosionShort07Sound9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDRetroExplosionShort07Sound9090new9009090p;
PROCEDURE GDRetroExplosionShort07Sound9090s90getInstance9009090p*(): Object;
BEGIN
    GDRetroExplosionShort07Sound9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDRetroExplosionShort07Sound9090sget90soundInterface();
    RETURN NIL;
END GDRetroExplosionShort07Sound9090s90getInstance9009090p;
PROCEDURE (VAR this: GDRetroExplosionShort07SoundDesc) m90getDuration9009090p90rI*(): INTEGER;
BEGIN
        RETURN 0;
    RETURN 0;
END m90getDuration9009090p90rI;

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.gd.resource*)

(*jclass GDRetroExplosionShort08Sound extends CompositeSound*)
TYPE
  GDRetroExplosionShort08Sound* = POINTER TO GDRetroExplosionShort08SoundDesc;
  GDRetroExplosionShort08SoundDesc* = RECORD (CompositeSoundDesc)
  END;
VAR
  GDRetroExplosionShort08Sound9090sinit: BOOLEAN;
  GDRetroExplosionShort08Sound9090sv90soundInterface*: Object;
PROCEDURE GDRetroExplosionShort08Sound9090sget90soundInterface*(): Object; BEGIN GDRetroExplosionShort08Sound9090clinit(); RETURN GDRetroExplosionShort08Sound9090sv90soundInterface END GDRetroExplosionShort08Sound9090sget90soundInterface;
PROCEDURE GDRetroExplosionShort08Sound9090sset90soundInterface*(v: Object): Object; BEGIN GDRetroExplosionShort08Sound9090clinit(); GDRetroExplosionShort08Sound9090sv90soundInterface := v; RETURN v END GDRetroExplosionShort08Sound9090sset90soundInterface;
PROCEDURE GDRetroExplosionShort08Sound9090clinit*();
BEGIN
    IF GDRetroExplosionShort08Sound9090sinit THEN RETURN END;
    GDRetroExplosionShort08Sound9090sinit := TRUE;
    CompositeSound9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDRetroExplosionShort08Sound9090sv90soundInterface := GDRetroExplosionShort08Sound9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDRetroExplosionShort08Sound9090clinit;
PROCEDURE GDRetroExplosionShort08Sound9090initFields*(this: GDRetroExplosionShort08Sound);
BEGIN
END GDRetroExplosionShort08Sound9090initFields;
PROCEDURE GDRetroExplosionShort08Sound9090init9009090p*(this: GDRetroExplosionShort08Sound);
BEGIN
        CompositeSound9090init9019090hT(this, jr90str("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav"));
        IF jr90exc # NIL THEN RETURN END;
        GDRetroExplosionShort08Sound9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDRetroExplosionShort08Sound9090init9009090p;
PROCEDURE GDRetroExplosionShort08Sound9090new9009090p*(): Object;
  VAR this: GDRetroExplosionShort08Sound;
BEGIN
    GDRetroExplosionShort08Sound9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDRetroExplosionShort08Sound9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDRetroExplosionShort08Sound9090new9009090p;
PROCEDURE GDRetroExplosionShort08Sound9090s90getInstance9009090p*(): Object;
BEGIN
    GDRetroExplosionShort08Sound9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDRetroExplosionShort08Sound9090sget90soundInterface();
    RETURN NIL;
END GDRetroExplosionShort08Sound9090s90getInstance9009090p;
PROCEDURE (VAR this: GDRetroExplosionShort08SoundDesc) m90getDuration9009090p90rI*(): INTEGER;
BEGIN
        RETURN 0;
    RETURN 0;
END m90getDuration9009090p90rI;

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.gd.resource*)

(*jclass GDRetroExplosionShort10Sound extends CompositeSound*)
TYPE
  GDRetroExplosionShort10Sound* = POINTER TO GDRetroExplosionShort10SoundDesc;
  GDRetroExplosionShort10SoundDesc* = RECORD (CompositeSoundDesc)
  END;
VAR
  GDRetroExplosionShort10Sound9090sinit: BOOLEAN;
  GDRetroExplosionShort10Sound9090sv90soundInterface*: Object;
PROCEDURE GDRetroExplosionShort10Sound9090sget90soundInterface*(): Object; BEGIN GDRetroExplosionShort10Sound9090clinit(); RETURN GDRetroExplosionShort10Sound9090sv90soundInterface END GDRetroExplosionShort10Sound9090sget90soundInterface;
PROCEDURE GDRetroExplosionShort10Sound9090sset90soundInterface*(v: Object): Object; BEGIN GDRetroExplosionShort10Sound9090clinit(); GDRetroExplosionShort10Sound9090sv90soundInterface := v; RETURN v END GDRetroExplosionShort10Sound9090sset90soundInterface;
PROCEDURE GDRetroExplosionShort10Sound9090clinit*();
BEGIN
    IF GDRetroExplosionShort10Sound9090sinit THEN RETURN END;
    GDRetroExplosionShort10Sound9090sinit := TRUE;
    CompositeSound9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDRetroExplosionShort10Sound9090sv90soundInterface := GDRetroExplosionShort10Sound9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDRetroExplosionShort10Sound9090clinit;
PROCEDURE GDRetroExplosionShort10Sound9090initFields*(this: GDRetroExplosionShort10Sound);
BEGIN
END GDRetroExplosionShort10Sound9090initFields;
PROCEDURE GDRetroExplosionShort10Sound9090init9009090p*(this: GDRetroExplosionShort10Sound);
BEGIN
        CompositeSound9090init9019090hT(this, jr90str("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav"));
        IF jr90exc # NIL THEN RETURN END;
        GDRetroExplosionShort10Sound9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDRetroExplosionShort10Sound9090init9009090p;
PROCEDURE GDRetroExplosionShort10Sound9090new9009090p*(): Object;
  VAR this: GDRetroExplosionShort10Sound;
BEGIN
    GDRetroExplosionShort10Sound9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDRetroExplosionShort10Sound9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDRetroExplosionShort10Sound9090new9009090p;
PROCEDURE GDRetroExplosionShort10Sound9090s90getInstance9009090p*(): Object;
BEGIN
    GDRetroExplosionShort10Sound9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDRetroExplosionShort10Sound9090sget90soundInterface();
    RETURN NIL;
END GDRetroExplosionShort10Sound9090s90getInstance9009090p;
PROCEDURE (VAR this: GDRetroExplosionShort10SoundDesc) m90getDuration9009090p90rI*(): INTEGER;
BEGIN
        RETURN 0;
    RETURN 0;
END m90getDuration9009090p90rI;

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.gd.resource*)

(*jclass GDTwotone2Sound extends CompositeSound*)
TYPE
  GDTwotone2Sound* = POINTER TO GDTwotone2SoundDesc;
  GDTwotone2SoundDesc* = RECORD (CompositeSoundDesc)
  END;
VAR
  GDTwotone2Sound9090sinit: BOOLEAN;
  GDTwotone2Sound9090sv90soundInterface*: Object;
PROCEDURE GDTwotone2Sound9090sget90soundInterface*(): Object; BEGIN GDTwotone2Sound9090clinit(); RETURN GDTwotone2Sound9090sv90soundInterface END GDTwotone2Sound9090sget90soundInterface;
PROCEDURE GDTwotone2Sound9090sset90soundInterface*(v: Object): Object; BEGIN GDTwotone2Sound9090clinit(); GDTwotone2Sound9090sv90soundInterface := v; RETURN v END GDTwotone2Sound9090sset90soundInterface;
PROCEDURE GDTwotone2Sound9090clinit*();
BEGIN
    IF GDTwotone2Sound9090sinit THEN RETURN END;
    GDTwotone2Sound9090sinit := TRUE;
    CompositeSound9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDTwotone2Sound9090sv90soundInterface := GDTwotone2Sound9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDTwotone2Sound9090clinit;
PROCEDURE GDTwotone2Sound9090initFields*(this: GDTwotone2Sound);
BEGIN
END GDTwotone2Sound9090initFields;
PROCEDURE GDTwotone2Sound9090init9009090p*(this: GDTwotone2Sound);
BEGIN
        CompositeSound9090init9019090hT(this, jr90str("resource:/wav/</xsl:text><xsl:value-of select="$GD_FILE_NAME"/><xsl:text>.wav"));
        IF jr90exc # NIL THEN RETURN END;
        GDTwotone2Sound9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDTwotone2Sound9090init9009090p;
PROCEDURE GDTwotone2Sound9090new9009090p*(): Object;
  VAR this: GDTwotone2Sound;
BEGIN
    GDTwotone2Sound9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDTwotone2Sound9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDTwotone2Sound9090new9009090p;
PROCEDURE GDTwotone2Sound9090s90getInstance9009090p*(): Object;
BEGIN
    GDTwotone2Sound9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDTwotone2Sound9090sget90soundInterface();
    RETURN NIL;
END GDTwotone2Sound9090s90getInstance9009090p;
PROCEDURE (VAR this: GDTwotone2SoundDesc) m90getDuration9009090p90rI*(): INTEGER;
BEGIN
        RETURN 0;
    RETURN 0;
END m90getDuration9009090p90rI;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
