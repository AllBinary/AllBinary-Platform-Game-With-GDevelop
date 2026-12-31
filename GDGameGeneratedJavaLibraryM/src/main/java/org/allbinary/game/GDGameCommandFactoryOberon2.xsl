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
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game*)

(*jclass GDGameCommandFactory extends Object*)
TYPE
  GDGameCommandFactory* = POINTER TO GDGameCommandFactoryDesc;
  GDGameCommandFactoryDesc* = RECORD (ObjectDesc)
    f90PHASE190GD90LAYOUT*: Object;
    f90TITLE90GD90LAYOUT*: Object;
  END;
VAR
  GDGameCommandFactory9090sinit: BOOLEAN;
  GDGameCommandFactory9090sv90instance*: Object;
PROCEDURE GDGameCommandFactory9090sget90instance*(): Object; BEGIN GDGameCommandFactory9090clinit(); RETURN GDGameCommandFactory9090sv90instance END GDGameCommandFactory9090sget90instance;
PROCEDURE GDGameCommandFactory9090sset90instance*(v: Object): Object; BEGIN GDGameCommandFactory9090clinit(); GDGameCommandFactory9090sv90instance := v; RETURN v END GDGameCommandFactory9090sset90instance;
PROCEDURE GDGameCommandFactory9090clinit*();
BEGIN
    IF GDGameCommandFactory9090sinit THEN RETURN END;
    GDGameCommandFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGameCommandFactory9090sv90instance := GDGameCommandFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGameCommandFactory9090clinit;
PROCEDURE GDGameCommandFactory9090initFields*(this: GDGameCommandFactory);
BEGIN
    this.f90PHASE190GD90LAYOUT := Command9090new9049090hTTII(jr90str("Phase1"), jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), Command9090sget90SCREEN(), 1);
    IF jr90exc # NIL THEN RETURN END;
    this.f90TITLE90GD90LAYOUT := Command9090new9049090hTTII(jr90str("Title"), jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), Command9090sget90SCREEN(), 1);
    IF jr90exc # NIL THEN RETURN END;
END GDGameCommandFactory9090initFields;
PROCEDURE GDGameCommandFactory9090init9009090p*(this: GDGameCommandFactory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameCommandFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGameCommandFactory9090init9009090p;
PROCEDURE GDGameCommandFactory9090new9009090p*(): Object;
  VAR this: GDGameCommandFactory;
BEGIN
    GDGameCommandFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameCommandFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameCommandFactory9090new9009090p;
PROCEDURE GDGameCommandFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDGameCommandFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDGameCommandFactory9090sget90instance();
    RETURN NIL;
END GDGameCommandFactory9090s90getInstance9009090p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
