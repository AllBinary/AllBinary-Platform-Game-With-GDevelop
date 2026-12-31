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
  GDGameCommandFactory* = POINTER TO RECORD (Object)
    f_PHASE1_GD_LAYOUT*: Object
    f_TITLE_GD_LAYOUT*: Object
  END
VAR
  GDGameCommandFactory__sinit: BOOLEAN
  GDGameCommandFactory__sv_instance*: Object
PROCEDURE GDGameCommandFactory__sget_instance*(): Object; BEGIN GDGameCommandFactory__clinit(); RETURN GDGameCommandFactory__sv_instance END GDGameCommandFactory__sget_instance;
PROCEDURE GDGameCommandFactory__sset_instance*(v: Object): Object; BEGIN GDGameCommandFactory__clinit(); GDGameCommandFactory__sv_instance := v; RETURN v END GDGameCommandFactory__sset_instance;
PROCEDURE GDGameCommandFactory__clinit*();
BEGIN
    IF GDGameCommandFactory__sinit THEN RETURN END
    GDGameCommandFactory__sinit := TRUE
    Object__clinit()
    GDGameCommandFactory__sv_instance := GDGameCommandFactory__new_0__h()
END GDGameCommandFactory__clinit;
PROCEDURE GDGameCommandFactory__initFields*(this: GDGameCommandFactory);
BEGIN
    this.f_PHASE1_GD_LAYOUT := Command__new_4__hTTII(jr_str("Phase1"), jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()), Command__sget_SCREEN(), 1)
    this.f_TITLE_GD_LAYOUT := Command__new_4__hTTII(jr_str("Title"), jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()), Command__sget_SCREEN(), 1)
END GDGameCommandFactory__initFields;
PROCEDURE GDGameCommandFactory__init_0__p*(this: GDGameCommandFactory);
BEGIN
    Object__init_0__h(this)
    GDGameCommandFactory__initFields(this)
END GDGameCommandFactory__init_0__p;
PROCEDURE GDGameCommandFactory__new_0__p*(): Object;
  VAR this: GDGameCommandFactory
BEGIN
    GDGameCommandFactory__clinit()
    NEW(this)
    GDGameCommandFactory__init_0__p(this)
    RETURN this
END GDGameCommandFactory__new_0__p;
PROCEDURE GDGameCommandFactory__s_getInstance_0__p*(): Object;
BEGIN
    GDGameCommandFactory__clinit()
        RETURN GDGameCommandFactory__sget_instance()
    RETURN NIL
END GDGameCommandFactory__s_getInstance_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
