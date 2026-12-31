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
  GDGlobalSpecialAnimationResources* = POINTER TO GDGlobalSpecialAnimationResourcesDesc;
  GDGlobalSpecialAnimationResourcesDesc* = RECORD (SpecialAnimationDesc)
  END;
VAR
  GDGlobalSpecialAnimationResources9090sinit: BOOLEAN;
  GDGlobalSpecialAnimationResources9090sv90instance*: Object;
PROCEDURE GDGlobalSpecialAnimationResources9090sget90instance*(): Object; BEGIN GDGlobalSpecialAnimationResources9090clinit(); RETURN GDGlobalSpecialAnimationResources9090sv90instance END GDGlobalSpecialAnimationResources9090sget90instance;
PROCEDURE GDGlobalSpecialAnimationResources9090sset90instance*(v: Object): Object; BEGIN GDGlobalSpecialAnimationResources9090clinit(); GDGlobalSpecialAnimationResources9090sv90instance := v; RETURN v END GDGlobalSpecialAnimationResources9090sset90instance;
PROCEDURE GDGlobalSpecialAnimationResources9090clinit*();
BEGIN
    IF GDGlobalSpecialAnimationResources9090sinit THEN RETURN END;
    GDGlobalSpecialAnimationResources9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGlobalSpecialAnimationResources9090sv90instance := GDGlobalSpecialAnimationResources9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGlobalSpecialAnimationResources9090clinit;
PROCEDURE GDGlobalSpecialAnimationResources9090initFields*(this: GDGlobalSpecialAnimationResources);
BEGIN
END GDGlobalSpecialAnimationResources9090initFields;
PROCEDURE GDGlobalSpecialAnimationResources9090s90getInstance9009090p*(): Object;
BEGIN
    GDGlobalSpecialAnimationResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDGlobalSpecialAnimationResources9090sget90instance();
    RETURN NIL;
END GDGlobalSpecialAnimationResources9090s90getInstance9009090p;
PROCEDURE GDGlobalSpecialAnimationResources9090init9009090p*(this: GDGlobalSpecialAnimationResources);
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GDGlobalSpecialAnimationResources9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
END GDGlobalSpecialAnimationResources9090init9009090p;
PROCEDURE GDGlobalSpecialAnimationResources9090new9009090p*(): Object;
  VAR this: GDGlobalSpecialAnimationResources;
BEGIN
    GDGlobalSpecialAnimationResources9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGlobalSpecialAnimationResources9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGlobalSpecialAnimationResources9090new9009090p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
