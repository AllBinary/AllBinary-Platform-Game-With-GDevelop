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
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGameSoftwareInfo extends Object*)
TYPE
  GDGameSoftwareInfo* = POINTER TO GDGameSoftwareInfoDesc;
  GDGameSoftwareInfoDesc* = RECORD (ObjectDesc)
  END;
VAR
  GDGameSoftwareInfo9090sinit: BOOLEAN;
  GDGameSoftwareInfo9090sv90USES90RIGHT90MOUSE90BUTTON*: BOOLEAN;
  GDGameSoftwareInfo9090sv90TEMP90HACK90CLIENT90INFORMATION*: Object;
  GDGameSoftwareInfo9090sv90SINGLETON*: Object;
PROCEDURE GDGameSoftwareInfo9090sget90USES90RIGHT90MOUSE90BUTTON*(): BOOLEAN; BEGIN GDGameSoftwareInfo9090clinit(); RETURN GDGameSoftwareInfo9090sv90USES90RIGHT90MOUSE90BUTTON END GDGameSoftwareInfo9090sget90USES90RIGHT90MOUSE90BUTTON;
PROCEDURE GDGameSoftwareInfo9090sset90USES90RIGHT90MOUSE90BUTTON*(v: BOOLEAN): BOOLEAN; BEGIN GDGameSoftwareInfo9090clinit(); GDGameSoftwareInfo9090sv90USES90RIGHT90MOUSE90BUTTON := v; RETURN v END GDGameSoftwareInfo9090sset90USES90RIGHT90MOUSE90BUTTON;
PROCEDURE GDGameSoftwareInfo9090sget90TEMP90HACK90CLIENT90INFORMATION*(): Object; BEGIN GDGameSoftwareInfo9090clinit(); RETURN GDGameSoftwareInfo9090sv90TEMP90HACK90CLIENT90INFORMATION END GDGameSoftwareInfo9090sget90TEMP90HACK90CLIENT90INFORMATION;
PROCEDURE GDGameSoftwareInfo9090sset90TEMP90HACK90CLIENT90INFORMATION*(v: Object): Object; BEGIN GDGameSoftwareInfo9090clinit(); GDGameSoftwareInfo9090sv90TEMP90HACK90CLIENT90INFORMATION := v; RETURN v END GDGameSoftwareInfo9090sset90TEMP90HACK90CLIENT90INFORMATION;
PROCEDURE GDGameSoftwareInfo9090sget90SINGLETON*(): Object; BEGIN GDGameSoftwareInfo9090clinit(); RETURN GDGameSoftwareInfo9090sv90SINGLETON END GDGameSoftwareInfo9090sget90SINGLETON;
PROCEDURE GDGameSoftwareInfo9090sset90SINGLETON*(v: Object): Object; BEGIN GDGameSoftwareInfo9090clinit(); GDGameSoftwareInfo9090sv90SINGLETON := v; RETURN v END GDGameSoftwareInfo9090sset90SINGLETON;
PROCEDURE GDGameSoftwareInfo9090clinit*();
BEGIN
    IF GDGameSoftwareInfo9090sinit THEN RETURN END;
    GDGameSoftwareInfo9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGameSoftwareInfo9090sv90USES90RIGHT90MOUSE90BUTTON := FALSE;
    GDGameSoftwareInfo9090sv90TEMP90HACK90CLIENT90INFORMATION := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
    GDGameSoftwareInfo9090sv90SINGLETON := SoftwareInformation9090new9039090hTTT(jr90str("</xsl:text><xsl:value-of select="/game/properties/packageName"/><xsl:text>.GDGame"), jr90str("1.2.0"), jr90str("invaders"));
    IF jr90exc # NIL THEN RETURN END;
END GDGameSoftwareInfo9090clinit;
PROCEDURE GDGameSoftwareInfo9090initFields*(this: GDGameSoftwareInfo);
BEGIN
END GDGameSoftwareInfo9090initFields;
PROCEDURE GDGameSoftwareInfo9090init9009090p*(this: GDGameSoftwareInfo);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGameSoftwareInfo9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGameSoftwareInfo9090init9009090p;
PROCEDURE GDGameSoftwareInfo9090new9009090p*(): Object;
  VAR this: GDGameSoftwareInfo;
BEGIN
    GDGameSoftwareInfo9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGameSoftwareInfo9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGameSoftwareInfo9090new9009090p;
(*jparams GDGameSoftwareInfo__s_setTempClientInformation_1__pO ClientInformation*)
PROCEDURE GDGameSoftwareInfo9090s90setTempClientInformation9019090pO*(l90clientInformation: Object);
BEGIN
    GDGameSoftwareInfo9090clinit();
    IF jr90exc # NIL THEN RETURN END;
        jr90setget(GDGameSoftwareInfo9090sget90TEMP90HACK90CLIENT90INFORMATION(), l90clientInformation);
        IF jr90exc # NIL THEN RETURN END;
END GDGameSoftwareInfo9090s90setTempClientInformation9019090pO;
PROCEDURE GDGameSoftwareInfo9090s90getInstance9009090p*(): Object;
BEGIN
    GDGameSoftwareInfo9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDGameSoftwareInfo9090sget90SINGLETON();
    RETURN NIL;
END GDGameSoftwareInfo9090s90getInstance9009090p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
