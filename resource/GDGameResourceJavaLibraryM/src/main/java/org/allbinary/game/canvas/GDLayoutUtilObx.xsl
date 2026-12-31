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
  GD0LayoutUtil* = POINTER TO RECORD (Object)
    f_scale*: REAL
  END
VAR
  GD0LayoutUtil__sinit: BOOLEAN
  GD0LayoutUtil__sv_instance*: Object
PROCEDURE GD0LayoutUtil__sget_instance*(): Object; BEGIN GD0LayoutUtil__clinit(); RETURN GD0LayoutUtil__sv_instance END GD0LayoutUtil__sget_instance;
PROCEDURE GD0LayoutUtil__sset_instance*(v: Object): Object; BEGIN GD0LayoutUtil__clinit(); GD0LayoutUtil__sv_instance := v; RETURN v END GD0LayoutUtil__sset_instance;
PROCEDURE GD0LayoutUtil__clinit*();
BEGIN
    IF GD0LayoutUtil__sinit THEN RETURN END
    GD0LayoutUtil__sinit := TRUE
    Object__clinit()
    GD0LayoutUtil__sv_instance := GD0LayoutUtil__new_0__h()
END GD0LayoutUtil__clinit;
PROCEDURE GD0LayoutUtil__initFields*(this: GD0LayoutUtil);
BEGIN
    this.f_scale := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
END GD0LayoutUtil__initFields;
PROCEDURE GD0LayoutUtil__s_getInstance_0__p*(): Object;
BEGIN
    GD0LayoutUtil__clinit()
        RETURN GD0LayoutUtil__sget_instance()
    RETURN NIL
END GD0LayoutUtil__s_getInstance_0__p;
PROCEDURE GD0LayoutUtil__init_0__p*(this: GD0LayoutUtil);
BEGIN
    Object__init_0__h(this)
    GD0LayoutUtil__initFields(this)
END GD0LayoutUtil__init_0__p;
PROCEDURE GD0LayoutUtil__new_0__p*(): Object;
  VAR this: GD0LayoutUtil
BEGIN
    GD0LayoutUtil__clinit()
    NEW(this)
    GD0LayoutUtil__init_0__p(this)
    RETURN this
END GD0LayoutUtil__new_0__p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1LayoutUtil extends Object*)
TYPE
  GD1LayoutUtil* = POINTER TO RECORD (Object)
    f_scale*: REAL
  END
VAR
  GD1LayoutUtil__sinit: BOOLEAN
  GD1LayoutUtil__sv_instance*: Object
PROCEDURE GD1LayoutUtil__sget_instance*(): Object; BEGIN GD1LayoutUtil__clinit(); RETURN GD1LayoutUtil__sv_instance END GD1LayoutUtil__sget_instance;
PROCEDURE GD1LayoutUtil__sset_instance*(v: Object): Object; BEGIN GD1LayoutUtil__clinit(); GD1LayoutUtil__sv_instance := v; RETURN v END GD1LayoutUtil__sset_instance;
PROCEDURE GD1LayoutUtil__clinit*();
BEGIN
    IF GD1LayoutUtil__sinit THEN RETURN END
    GD1LayoutUtil__sinit := TRUE
    Object__clinit()
    GD1LayoutUtil__sv_instance := GD1LayoutUtil__new_0__h()
END GD1LayoutUtil__clinit;
PROCEDURE GD1LayoutUtil__initFields*(this: GD1LayoutUtil);
BEGIN
    this.f_scale := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
END GD1LayoutUtil__initFields;
PROCEDURE GD1LayoutUtil__s_getInstance_0__p*(): Object;
BEGIN
    GD1LayoutUtil__clinit()
        RETURN GD1LayoutUtil__sget_instance()
    RETURN NIL
END GD1LayoutUtil__s_getInstance_0__p;
PROCEDURE GD1LayoutUtil__init_0__p*(this: GD1LayoutUtil);
BEGIN
    Object__init_0__h(this)
    GD1LayoutUtil__initFields(this)
END GD1LayoutUtil__init_0__p;
PROCEDURE GD1LayoutUtil__new_0__p*(): Object;
  VAR this: GD1LayoutUtil
BEGIN
    GD1LayoutUtil__clinit()
    NEW(this)
    GD1LayoutUtil__init_0__p(this)
    RETURN this
END GD1LayoutUtil__new_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
