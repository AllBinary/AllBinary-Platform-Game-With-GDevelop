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
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.gd.resource*)

(*jclass GDResources extends Object*)
TYPE
  GDResources* = POINTER TO GDResourcesDesc;
  GDResourcesDesc* = RECORD (ObjectDesc)
    f90currentLayoutRequiredTotal*: INTEGER;
    f90BLANK*: Object;
    f90BASE*: Object;
    f90LEFT*: Object;
    f90RIGHT*: Object;
    f90FIRE*: Object;
    f90BG902*: Object;
    f90SPACESTATION90002*: Object;
    f90BALACTIC90BACKGROUND90H900190VH*: Object;
    f90PLAYER9018902590SPACE90SHIPS9046*: Object;
    f90LASER*: Object;
    f90BOMB*: Object;
    f90A18902590SPACE90SHIPS9005*: Object;
    f90A18902590SPACE90SHIPS90299*: Object;
    f90A18902590SPACE90SHIPS9044*: Object;
    f90resourceStringArray*: JObjArray;
  END;
VAR
  GDResources9090sinit: BOOLEAN;
  GDResources9090sv90instance*: Object;
PROCEDURE GDResources9090sget90instance*(): Object; BEGIN GDResources9090clinit(); RETURN GDResources9090sv90instance END GDResources9090sget90instance;
PROCEDURE GDResources9090sset90instance*(v: Object): Object; BEGIN GDResources9090clinit(); GDResources9090sv90instance := v; RETURN v END GDResources9090sset90instance;
PROCEDURE GDResources9090clinit*();
BEGIN
    IF GDResources9090sinit THEN RETURN END;
    GDResources9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDResources9090sv90instance := GDResources9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDResources9090clinit;
PROCEDURE GDResources9090initFields*(this: GDResources);
BEGIN
    this.f90BLANK := jr90str("blank.png");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BASE := jr90str("base.png");
    IF jr90exc # NIL THEN RETURN END;
    this.f90LEFT := jr90str("left.png");
    IF jr90exc # NIL THEN RETURN END;
    this.f90RIGHT := jr90str("right.png");
    IF jr90exc # NIL THEN RETURN END;
    this.f90FIRE := jr90str("fire.png");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BG902 := jr90str("bg_2.png");
    IF jr90exc # NIL THEN RETURN END;
    this.f90SPACESTATION90002 := jr90str("spacestation_002.png");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BALACTIC90BACKGROUND90H900190VH := jr90str("balactic_background_h_01_vh.png");
    IF jr90exc # NIL THEN RETURN END;
    this.f90PLAYER9018902590SPACE90SHIPS9046 := jr90str("player_18_25_space_ships_46.png");
    IF jr90exc # NIL THEN RETURN END;
    this.f90LASER := jr90str("laser.png");
    IF jr90exc # NIL THEN RETURN END;
    this.f90BOMB := jr90str("bomb.png");
    IF jr90exc # NIL THEN RETURN END;
    this.f90A18902590SPACE90SHIPS9005 := jr90str("a18_25_space_ships_05.png");
    IF jr90exc # NIL THEN RETURN END;
    this.f90A18902590SPACE90SHIPS90299 := jr90str("a18_25_space_ships_29.png");
    IF jr90exc # NIL THEN RETURN END;
    this.f90A18902590SPACE90SHIPS9044 := jr90str("a18_25_space_ships_44.png");
    IF jr90exc # NIL THEN RETURN END;
    this.f90resourceStringArray := jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90putObj(jr90newObjArray(14), 0, this.f90BLANK), 1, this.f90BASE), 2, this.f90LEFT), 3, this.f90RIGHT), 4, this.f90FIRE), 5, this.f90BG902), 6, this.f90SPACESTATION90002), 7, this.f90BALACTIC90BACKGROUND90H900190VH), 8, this.f90PLAYER9018902590SPACE90SHIPS9046), 9, this.f90LASER), 10, this.f90BOMB), 11, this.f90A18902590SPACE90SHIPS9005), 12, this.f90A18902590SPACE90SHIPS90299), 13, this.f90A18902590SPACE90SHIPS9044);
    IF jr90exc # NIL THEN RETURN END;
END GDResources9090initFields;
PROCEDURE GDResources9090init9009090p*(this: GDResources);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDResources9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDResources9090init9009090p;
PROCEDURE GDResources9090new9009090p*(): Object;
  VAR this: GDResources;
BEGIN
    GDResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDResources9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDResources9090new9009090p;
PROCEDURE GDResources9090s90getInstance9009090p*(): Object;
BEGIN
    GDResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDResources9090sget90instance();
    RETURN NIL;
END GDResources9090s90getInstance9009090p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
