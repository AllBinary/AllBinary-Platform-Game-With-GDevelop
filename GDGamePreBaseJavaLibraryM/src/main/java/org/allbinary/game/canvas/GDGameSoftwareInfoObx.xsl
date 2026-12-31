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
  GDGameSoftwareInfo* = POINTER TO RECORD (Object)
  END
VAR
  GDGameSoftwareInfo__sinit: BOOLEAN
  GDGameSoftwareInfo__sv_USES_RIGHT_MOUSE_BUTTON*: BOOLEAN
  GDGameSoftwareInfo__sv_TEMP_HACK_CLIENT_INFORMATION*: Object
  GDGameSoftwareInfo__sv_SINGLETON*: Object
PROCEDURE GDGameSoftwareInfo__sget_USES_RIGHT_MOUSE_BUTTON*(): BOOLEAN; BEGIN GDGameSoftwareInfo__clinit(); RETURN GDGameSoftwareInfo__sv_USES_RIGHT_MOUSE_BUTTON END GDGameSoftwareInfo__sget_USES_RIGHT_MOUSE_BUTTON;
PROCEDURE GDGameSoftwareInfo__sset_USES_RIGHT_MOUSE_BUTTON*(v: BOOLEAN): BOOLEAN; BEGIN GDGameSoftwareInfo__clinit(); GDGameSoftwareInfo__sv_USES_RIGHT_MOUSE_BUTTON := v; RETURN v END GDGameSoftwareInfo__sset_USES_RIGHT_MOUSE_BUTTON;
PROCEDURE GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION*(): Object; BEGIN GDGameSoftwareInfo__clinit(); RETURN GDGameSoftwareInfo__sv_TEMP_HACK_CLIENT_INFORMATION END GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION;
PROCEDURE GDGameSoftwareInfo__sset_TEMP_HACK_CLIENT_INFORMATION*(v: Object): Object; BEGIN GDGameSoftwareInfo__clinit(); GDGameSoftwareInfo__sv_TEMP_HACK_CLIENT_INFORMATION := v; RETURN v END GDGameSoftwareInfo__sset_TEMP_HACK_CLIENT_INFORMATION;
PROCEDURE GDGameSoftwareInfo__sget_SINGLETON*(): Object; BEGIN GDGameSoftwareInfo__clinit(); RETURN GDGameSoftwareInfo__sv_SINGLETON END GDGameSoftwareInfo__sget_SINGLETON;
PROCEDURE GDGameSoftwareInfo__sset_SINGLETON*(v: Object): Object; BEGIN GDGameSoftwareInfo__clinit(); GDGameSoftwareInfo__sv_SINGLETON := v; RETURN v END GDGameSoftwareInfo__sset_SINGLETON;
PROCEDURE GDGameSoftwareInfo__clinit*();
BEGIN
    IF GDGameSoftwareInfo__sinit THEN RETURN END
    GDGameSoftwareInfo__sinit := TRUE
    Object__clinit()
    GDGameSoftwareInfo__sv_USES_RIGHT_MOUSE_BUTTON := FALSE
    GDGameSoftwareInfo__sv_TEMP_HACK_CLIENT_INFORMATION := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
    GDGameSoftwareInfo__sv_SINGLETON := SoftwareInformation__new_3__hTTT(jr_str("</xsl:text><xsl:value-of select="/game/properties/packageName"/><xsl:text>.GDGame"), jr_str("1.2.0"), jr_str("invaders"))
END GDGameSoftwareInfo__clinit;
PROCEDURE GDGameSoftwareInfo__initFields*(this: GDGameSoftwareInfo);
BEGIN
END GDGameSoftwareInfo__initFields;
PROCEDURE GDGameSoftwareInfo__init_0__p*(this: GDGameSoftwareInfo);
BEGIN
    Object__init_0__h(this)
    GDGameSoftwareInfo__initFields(this)
END GDGameSoftwareInfo__init_0__p;
PROCEDURE GDGameSoftwareInfo__new_0__p*(): Object;
  VAR this: GDGameSoftwareInfo
BEGIN
    GDGameSoftwareInfo__clinit()
    NEW(this)
    GDGameSoftwareInfo__init_0__p(this)
    RETURN this
END GDGameSoftwareInfo__new_0__p;
(*jparams GDGameSoftwareInfo__s_setTempClientInformation_1__pO ClientInformation*)
PROCEDURE GDGameSoftwareInfo__s_setTempClientInformation_1__pO*(l_clientInformation: Object);
BEGIN
    GDGameSoftwareInfo__clinit()
        GDGameSoftwareInfo__sget_TEMP_HACK_CLIENT_INFORMATION() := l_clientInformation
END GDGameSoftwareInfo__s_setTempClientInformation_1__pO;
PROCEDURE GDGameSoftwareInfo__s_getInstance_0__p*(): Object;
BEGIN
    GDGameSoftwareInfo__clinit()
        RETURN GDGameSoftwareInfo__sget_SINGLETON()
    RETURN NIL
END GDGameSoftwareInfo__s_getInstance_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
