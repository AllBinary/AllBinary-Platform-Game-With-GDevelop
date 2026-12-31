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
  GDLazyResources* = POINTER TO GDLazyResourcesDesc;
  GDLazyResourcesDesc* = RECORD (ObjectDesc)
    f90gdResources*: Object;
    f90imageResourceWidthArray*: JIntArray;
    f90imageResourceHeightArray*: JIntArray;
    f90requiredResourcesBeforeLoadingArray*: JObjArray;
  END;
VAR
  GDLazyResources9090sinit: BOOLEAN;
  GDLazyResources9090sv90instance*: Object;
PROCEDURE GDLazyResources9090sget90instance*(): Object; BEGIN GDLazyResources9090clinit(); RETURN GDLazyResources9090sv90instance END GDLazyResources9090sget90instance;
PROCEDURE GDLazyResources9090sset90instance*(v: Object): Object; BEGIN GDLazyResources9090clinit(); GDLazyResources9090sv90instance := v; RETURN v END GDLazyResources9090sset90instance;
PROCEDURE GDLazyResources9090clinit*();
BEGIN
    IF GDLazyResources9090sinit THEN RETURN END;
    GDLazyResources9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDLazyResources9090sv90instance := GDLazyResources9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDLazyResources9090clinit;
PROCEDURE GDLazyResources9090initFields*(this: GDLazyResources);
BEGIN
    this.f90gdResources := GDResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageResourceWidthArray := jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90newIntArray(14), 0, 32), 1, 5), 2, 512), 3, 512), 4, 512), 5, 2048), 6, 64), 7, 2048), 8, 48), 9, 8), 10, 16), 11, 48), 12, 48), 13, 48);
    IF jr90exc # NIL THEN RETURN END;
    this.f90imageResourceHeightArray := jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90putInt(jr90newIntArray(14), 0, 32), 1, 8), 2, 512), 3, 512), 4, 512), 5, 1365), 6, 64), 7, 1583), 8, 48), 9, 8), 10, 16), 11, 48), 12, 48), 13, 48);
    IF jr90exc # NIL THEN RETURN END;
    this.f90requiredResourcesBeforeLoadingArray := jr90newObjArray(0);
    IF jr90exc # NIL THEN RETURN END;
END GDLazyResources9090initFields;
PROCEDURE GDLazyResources9090init9009090p*(this: GDLazyResources);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDLazyResources9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDLazyResources9090init9009090p;
PROCEDURE GDLazyResources9090new9009090p*(): Object;
  VAR this: GDLazyResources;
BEGIN
    GDLazyResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDLazyResources9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDLazyResources9090new9009090p;
PROCEDURE GDLazyResources9090s90getInstance9009090p*(): Object;
BEGIN
    GDLazyResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDLazyResources9090sget90instance();
    RETURN NIL;
END GDLazyResources9090s90getInstance9009090p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
