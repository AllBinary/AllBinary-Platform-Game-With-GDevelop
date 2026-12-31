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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLazyResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.gd.resource*)

(*jclass GDLazyResources extends Object*)
TYPE
  GDLazyResources* = POINTER TO RECORD (Object)
    f_gdResources*: Object
    f_imageResourceWidthArray*: JIntArray
    f_imageResourceHeightArray*: JIntArray
    f_requiredResourcesBeforeLoadingArray*: JObjArray
  END
VAR
  GDLazyResources__sinit: BOOLEAN
  GDLazyResources__sv_instance*: Object
PROCEDURE GDLazyResources__sget_instance*(): Object; BEGIN GDLazyResources__clinit(); RETURN GDLazyResources__sv_instance END GDLazyResources__sget_instance;
PROCEDURE GDLazyResources__sset_instance*(v: Object): Object; BEGIN GDLazyResources__clinit(); GDLazyResources__sv_instance := v; RETURN v END GDLazyResources__sset_instance;
PROCEDURE GDLazyResources__clinit*();
BEGIN
    IF GDLazyResources__sinit THEN RETURN END
    GDLazyResources__sinit := TRUE
    Object__clinit()
    GDLazyResources__sv_instance := GDLazyResources__new_0__h()
END GDLazyResources__clinit;
PROCEDURE GDLazyResources__initFields*(this: GDLazyResources);
BEGIN
    this.f_gdResources := GDResources__s_getInstance_0__h()
    this.f_imageResourceWidthArray := jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_newIntArray(14), 0, 32), 1, 5), 2, 512), 3, 512), 4, 512), 5, 2048), 6, 64), 7, 2048), 8, 48), 9, 8), 10, 16), 11, 48), 12, 48), 13, 48)
    this.f_imageResourceHeightArray := jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_putInt(jr_newIntArray(14), 0, 32), 1, 8), 2, 512), 3, 512), 4, 512), 5, 1365), 6, 64), 7, 1583), 8, 48), 9, 8), 10, 16), 11, 48), 12, 48), 13, 48)
    this.f_requiredResourcesBeforeLoadingArray := jr_newObjArray(0)
END GDLazyResources__initFields;
PROCEDURE GDLazyResources__init_0__p*(this: GDLazyResources);
BEGIN
    Object__init_0__h(this)
    GDLazyResources__initFields(this)
END GDLazyResources__init_0__p;
PROCEDURE GDLazyResources__new_0__p*(): Object;
  VAR this: GDLazyResources
BEGIN
    GDLazyResources__clinit()
    NEW(this)
    GDLazyResources__init_0__p(this)
    RETURN this
END GDLazyResources__new_0__p;
PROCEDURE GDLazyResources__s_getInstance_0__p*(): Object;
BEGIN
    GDLazyResources__clinit()
        RETURN GDLazyResources__sget_instance()
    RETURN NIL
END GDLazyResources__s_getInstance_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
