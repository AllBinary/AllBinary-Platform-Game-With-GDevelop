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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsAnimation</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGlobalsSpecialAnimation extends GDSpecialAnimation*)
TYPE
  GDGlobalsSpecialAnimation* = POINTER TO GDGlobalsSpecialAnimationDesc;
  GDGlobalsSpecialAnimationDesc* = RECORD (GDSpecialAnimationDesc)
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90pointFactory*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
  END;
VAR
  GDGlobalsSpecialAnimation9090sinit: BOOLEAN;
  GDGlobalsSpecialAnimation9090sv90instance*: Object;
PROCEDURE GDGlobalsSpecialAnimation9090sget90instance*(): Object; BEGIN GDGlobalsSpecialAnimation9090clinit(); RETURN GDGlobalsSpecialAnimation9090sv90instance END GDGlobalsSpecialAnimation9090sget90instance;
PROCEDURE GDGlobalsSpecialAnimation9090sset90instance*(v: Object): Object; BEGIN GDGlobalsSpecialAnimation9090clinit(); GDGlobalsSpecialAnimation9090sv90instance := v; RETURN v END GDGlobalsSpecialAnimation9090sset90instance;
PROCEDURE GDGlobalsSpecialAnimation9090clinit*();
BEGIN
    IF GDGlobalsSpecialAnimation9090sinit THEN RETURN END;
    GDGlobalsSpecialAnimation9090sinit := TRUE;
    GDSpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGlobalsSpecialAnimation9090sv90instance := GDGlobalsSpecialAnimation9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGlobalsSpecialAnimation9090clinit;
PROCEDURE GDGlobalsSpecialAnimation9090initFields*(this: GDGlobalsSpecialAnimation);
BEGIN
    this.f90nullUtil := NullUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90arrayUtil := ArrayUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90pointFactory := PointFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGlobalsSpecialAnimation9090initFields;
PROCEDURE GDGlobalsSpecialAnimation9090s90getInstance9009090p*(): Object;
BEGIN
    GDGlobalsSpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDGlobalsSpecialAnimation9090sget90instance();
    RETURN NIL;
END GDGlobalsSpecialAnimation9090s90getInstance9009090p;
PROCEDURE GDGlobalsSpecialAnimation9090init9009090p*(this: GDGlobalsSpecialAnimation);
BEGIN
    GDSpecialAnimation9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGlobalsSpecialAnimation9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
        IF jr90exc # NIL THEN RETURN END;
END GDGlobalsSpecialAnimation9090init9009090p;
PROCEDURE GDGlobalsSpecialAnimation9090new9009090p*(): Object;
  VAR this: GDGlobalsSpecialAnimation;
BEGIN
    GDGlobalsSpecialAnimation9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGlobalsSpecialAnimation9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGlobalsSpecialAnimation9090new9009090p;
PROCEDURE (VAR this: GDGlobalsSpecialAnimationDesc) m90process9019090pJ90rV*(l90timeDelta: LONGINT);
  VAR
    l90size: INTEGER;
    l90e: Object;
    jres90N88787: Object;
    jexc90N88787: Object;
    jtbrk90N88787: BOOLEAN;
    jtcont90N88787: BOOLEAN;
  PROCEDURE jtry90N88787();
  BEGIN
            
  END jtry90N88787;
BEGIN
        jtbrk90N88787 := FALSE; jtcont90N88787 := FALSE; jres90N88787 := NIL;
        jtry90N88787(); jres90N88787 := jr90takeExc();
        IF jres90N88787 # NIL THEN
            jexc90N88787 := jr90excObj(jres90N88787);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N88787) THEN
                l90e := jexc90N88787;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N88787);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90process9019090pJ90rV;
(*jparams GDGlobalsSpecialAnimation__m_paint_3__pOII_rV Graphics,_,_*)
PROCEDURE (VAR this: GDGlobalsSpecialAnimationDesc) m90paint9039090pOII90rV*(l90graphics: Object; l90x: INTEGER; l90y: INTEGER);
  VAR
    l90basicColorUtil: Object;
BEGIN
        l90basicColorUtil := BasicColorSetUtil9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        jm90setBasicColorP39039090hOOI9090cBasicColorSetUtil(l90basicColorUtil, l90graphics, jgetf90RED9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h()), jm90intValue9009090h9090cBasicColor(jgetf90RED9090cBasicColorFactory(BasicColorFactory9090s90getInstance9009090h())));
        IF jr90exc # NIL THEN RETURN END;
END m90paint9039090pOII90rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
