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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGlobalSpecialAnimationResources extends SpecialAnimation*)
TYPE
  GDGlobalSpecialAnimationResources* = POINTER TO RECORD (SpecialAnimation)
  END
VAR
  GDGlobalSpecialAnimationResources__sinit: BOOLEAN
  GDGlobalSpecialAnimationResources__sv_instance*: Object
PROCEDURE GDGlobalSpecialAnimationResources__sget_instance*(): Object; BEGIN GDGlobalSpecialAnimationResources__clinit(); RETURN GDGlobalSpecialAnimationResources__sv_instance END GDGlobalSpecialAnimationResources__sget_instance;
PROCEDURE GDGlobalSpecialAnimationResources__sset_instance*(v: Object): Object; BEGIN GDGlobalSpecialAnimationResources__clinit(); GDGlobalSpecialAnimationResources__sv_instance := v; RETURN v END GDGlobalSpecialAnimationResources__sset_instance;
PROCEDURE GDGlobalSpecialAnimationResources__clinit*();
BEGIN
    IF GDGlobalSpecialAnimationResources__sinit THEN RETURN END
    GDGlobalSpecialAnimationResources__sinit := TRUE
    SpecialAnimation__clinit()
    GDGlobalSpecialAnimationResources__sv_instance := GDGlobalSpecialAnimationResources__new_0__h()
END GDGlobalSpecialAnimationResources__clinit;
PROCEDURE GDGlobalSpecialAnimationResources__initFields*(this: GDGlobalSpecialAnimationResources);
BEGIN
END GDGlobalSpecialAnimationResources__initFields;
PROCEDURE GDGlobalSpecialAnimationResources__s_getInstance_0__p*(): Object;
BEGIN
    GDGlobalSpecialAnimationResources__clinit()
        RETURN GDGlobalSpecialAnimationResources__sget_instance()
    RETURN NIL
END GDGlobalSpecialAnimationResources__s_getInstance_0__p;
PROCEDURE GDGlobalSpecialAnimationResources__init_0__p*(this: GDGlobalSpecialAnimationResources);
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GDGlobalSpecialAnimationResources__initFields(this)
END GDGlobalSpecialAnimationResources__init_0__p;
PROCEDURE GDGlobalSpecialAnimationResources__new_0__p*(): Object;
  VAR this: GDGlobalSpecialAnimationResources
BEGIN
    GDGlobalSpecialAnimationResources__clinit()
    NEW(this)
    GDGlobalSpecialAnimationResources__init_0__p(this)
    RETURN this
END GDGlobalSpecialAnimationResources__new_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
