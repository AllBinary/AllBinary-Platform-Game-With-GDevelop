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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExtensionGDNodes</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDExtensionGDNodes extends SpecialAnimation*)
TYPE
  GDExtensionGDNodes* = POINTER TO GDExtensionGDNodesDesc;
  GDExtensionGDNodesDesc* = RECORD (SpecialAnimationDesc)
    f90stringUtil*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdNodeStatsFactory*: Object;
  END;
VAR
  GDExtensionGDNodes9090sinit: BOOLEAN;
  GDExtensionGDNodes9090sv90instance*: Object;
PROCEDURE GDExtensionGDNodes9090sget90instance*(): Object; BEGIN GDExtensionGDNodes9090clinit(); RETURN GDExtensionGDNodes9090sv90instance END GDExtensionGDNodes9090sget90instance;
PROCEDURE GDExtensionGDNodes9090sset90instance*(v: Object): Object; BEGIN GDExtensionGDNodes9090clinit(); GDExtensionGDNodes9090sv90instance := v; RETURN v END GDExtensionGDNodes9090sset90instance;
PROCEDURE GDExtensionGDNodes9090clinit*();
BEGIN
    IF GDExtensionGDNodes9090sinit THEN RETURN END;
    GDExtensionGDNodes9090sinit := TRUE;
    SpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDExtensionGDNodes9090sv90instance := GDExtensionGDNodes9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDExtensionGDNodes9090clinit;
PROCEDURE GDExtensionGDNodes9090initFields*(this: GDExtensionGDNodes);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdNodeStatsFactory := GDNodeStatsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDExtensionGDNodes9090initFields;
PROCEDURE GDExtensionGDNodes9090s90getInstance9009090p*(): Object;
BEGIN
    GDExtensionGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDExtensionGDNodes9090sget90instance();
    RETURN NIL;
END GDExtensionGDNodes9090s90getInstance9009090p;
PROCEDURE GDExtensionGDNodes9090init9009090p*(this: GDExtensionGDNodes);
  VAR
    l90e: Object;
    jres90N9924995: Object;
    jexc90N9924995: Object;
    jtbrk90N9924995: BOOLEAN;
    jtcont90N9924995: BOOLEAN;
  PROCEDURE jtry90N9924995();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N9924995;
BEGIN
        SpecialAnimation9090init9019090hO(this, AnimationBehavior9090s90getInstance9009090h());
        IF jr90exc # NIL THEN RETURN END;
        GDExtensionGDNodes9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        jtbrk90N9924995 := FALSE; jtcont90N9924995 := FALSE; jres90N9924995 := NIL;
        jtry90N9924995(); jres90N9924995 := jr90takeExc();
        IF jres90N9924995 # NIL THEN
            jexc90N9924995 := jr90excObj(jres90N9924995);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N9924995) THEN
                l90e := jexc90N9924995;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N9924995);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GDExtensionGDNodes9090init9009090p;
PROCEDURE GDExtensionGDNodes9090new9009090p*(): Object;
  VAR this: GDExtensionGDNodes;
BEGIN
    GDExtensionGDNodes9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDExtensionGDNodes9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDExtensionGDNodes9090new9009090p;
PROCEDURE (VAR this: GDExtensionGDNodesDesc) m90mod9029090pII90rI*(l90value: INTEGER; l90mod: INTEGER): INTEGER;
BEGIN
        RETURN jr90irem(l90value, l90mod);
    RETURN 0;
END m90mod9029090pII90rI;
PROCEDURE (VAR this: GDExtensionGDNodesDesc) m90round9019090pI90rI*(l90value: INTEGER): INTEGER;
BEGIN
        RETURN l90value;
    RETURN 0;
END m90round9019090pI90rI;
PROCEDURE (VAR this: GDExtensionGDNodesDesc) m90round9019090pJ90rJ*(l90value90j1: LONGINT): LONGINT;
BEGIN
        RETURN l90value90j1;
    RETURN 0;
END m90round9019090pJ90rJ;
PROCEDURE (VAR this: GDExtensionGDNodesDesc) m90round9019090pF90rF*(l90value90j2: REAL): REAL;
BEGIN
        RETURN jr90d2f(Math9090s90round9019090hF(l90value90j2));
    RETURN 0.0E0;
END m90round9019090pF90rF;
PROCEDURE (VAR this: GDExtensionGDNodesDesc) m90GetArgumentAsNumber9019090pI90rI*(l90value: INTEGER): INTEGER;
BEGIN
        RETURN l90value;
    RETURN 0;
END m90GetArgumentAsNumber9019090pI90rI;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
