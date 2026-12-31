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
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0LayoutUtil extends Object*)
TYPE
  GD0LayoutUtil* = POINTER TO GD0LayoutUtilDesc;
  GD0LayoutUtilDesc* = RECORD (ObjectDesc)
    f90scale*: REAL;
  END;
VAR
  GD0LayoutUtil9090sinit: BOOLEAN;
  GD0LayoutUtil9090sv90instance*: Object;
PROCEDURE GD0LayoutUtil9090sget90instance*(): Object; BEGIN GD0LayoutUtil9090clinit(); RETURN GD0LayoutUtil9090sv90instance END GD0LayoutUtil9090sget90instance;
PROCEDURE GD0LayoutUtil9090sset90instance*(v: Object): Object; BEGIN GD0LayoutUtil9090clinit(); GD0LayoutUtil9090sv90instance := v; RETURN v END GD0LayoutUtil9090sset90instance;
PROCEDURE GD0LayoutUtil9090clinit*();
BEGIN
    IF GD0LayoutUtil9090sinit THEN RETURN END;
    GD0LayoutUtil9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0LayoutUtil9090sv90instance := GD0LayoutUtil9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0LayoutUtil9090clinit;
PROCEDURE GD0LayoutUtil9090initFields*(this: GD0LayoutUtil);
BEGIN
    this.f90scale := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
    IF jr90exc # NIL THEN RETURN END;
END GD0LayoutUtil9090initFields;
PROCEDURE GD0LayoutUtil9090s90getInstance9009090p*(): Object;
BEGIN
    GD0LayoutUtil9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GD0LayoutUtil9090sget90instance();
    RETURN NIL;
END GD0LayoutUtil9090s90getInstance9009090p;
PROCEDURE GD0LayoutUtil9090init9009090p*(this: GD0LayoutUtil);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0LayoutUtil9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0LayoutUtil9090init9009090p;
PROCEDURE GD0LayoutUtil9090new9009090p*(): Object;
  VAR this: GD0LayoutUtil;
BEGIN
    GD0LayoutUtil9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0LayoutUtil9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0LayoutUtil9090new9009090p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1LayoutUtil extends Object*)
TYPE
  GD1LayoutUtil* = POINTER TO GD1LayoutUtilDesc;
  GD1LayoutUtilDesc* = RECORD (ObjectDesc)
    f90scale*: REAL;
  END;
VAR
  GD1LayoutUtil9090sinit: BOOLEAN;
  GD1LayoutUtil9090sv90instance*: Object;
PROCEDURE GD1LayoutUtil9090sget90instance*(): Object; BEGIN GD1LayoutUtil9090clinit(); RETURN GD1LayoutUtil9090sv90instance END GD1LayoutUtil9090sget90instance;
PROCEDURE GD1LayoutUtil9090sset90instance*(v: Object): Object; BEGIN GD1LayoutUtil9090clinit(); GD1LayoutUtil9090sv90instance := v; RETURN v END GD1LayoutUtil9090sset90instance;
PROCEDURE GD1LayoutUtil9090clinit*();
BEGIN
    IF GD1LayoutUtil9090sinit THEN RETURN END;
    GD1LayoutUtil9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1LayoutUtil9090sv90instance := GD1LayoutUtil9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1LayoutUtil9090clinit;
PROCEDURE GD1LayoutUtil9090initFields*(this: GD1LayoutUtil);
BEGIN
    this.f90scale := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
    IF jr90exc # NIL THEN RETURN END;
END GD1LayoutUtil9090initFields;
PROCEDURE GD1LayoutUtil9090s90getInstance9009090p*(): Object;
BEGIN
    GD1LayoutUtil9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GD1LayoutUtil9090sget90instance();
    RETURN NIL;
END GD1LayoutUtil9090s90getInstance9009090p;
PROCEDURE GD1LayoutUtil9090init9009090p*(this: GD1LayoutUtil);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD1LayoutUtil9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD1LayoutUtil9090init9009090p;
PROCEDURE GD1LayoutUtil9090new9009090p*(): Object;
  VAR this: GD1LayoutUtil;
BEGIN
    GD1LayoutUtil9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1LayoutUtil9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1LayoutUtil9090new9009090p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
