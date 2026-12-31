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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GameSoundsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.media.audio*)

(*jclass GD0GameSoundsFactory extends Object*)
TYPE
  GD0GameSoundsFactory* = POINTER TO GD0GameSoundsFactoryDesc;
  GD0GameSoundsFactoryDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90soundList*: Object;
  END;
VAR
  GD0GameSoundsFactory9090sinit: BOOLEAN;
  GD0GameSoundsFactory9090sv90instance*: Object;
PROCEDURE GD0GameSoundsFactory9090sget90instance*(): Object; BEGIN GD0GameSoundsFactory9090clinit(); RETURN GD0GameSoundsFactory9090sv90instance END GD0GameSoundsFactory9090sget90instance;
PROCEDURE GD0GameSoundsFactory9090sset90instance*(v: Object): Object; BEGIN GD0GameSoundsFactory9090clinit(); GD0GameSoundsFactory9090sv90instance := v; RETURN v END GD0GameSoundsFactory9090sset90instance;
PROCEDURE GD0GameSoundsFactory9090clinit*();
BEGIN
    IF GD0GameSoundsFactory9090sinit THEN RETURN END;
    GD0GameSoundsFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0GameSoundsFactory9090sv90instance := GD0GameSoundsFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0GameSoundsFactory9090clinit;
PROCEDURE GD0GameSoundsFactory9090initFields*(this: GD0GameSoundsFactory);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90soundList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0GameSoundsFactory9090initFields;
PROCEDURE GD0GameSoundsFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GD0GameSoundsFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GD0GameSoundsFactory9090sget90instance();
    RETURN NIL;
END GD0GameSoundsFactory9090s90getInstance9009090p;
PROCEDURE GD0GameSoundsFactory9090init9009090p*(this: GD0GameSoundsFactory);
  VAR
    l90e: Object;
    jres90N68162: Object;
    jexc90N68162: Object;
    jtbrk90N68162: BOOLEAN;
    jtcont90N68162: BOOLEAN;
  PROCEDURE jtry90N68162();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90soundList, GDLowrandomSound9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90soundList, GDLaserretro004Sound9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90soundList, GDBombLaserretro003Sound9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90soundList, GDTwotone2Sound9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90soundList, GDRetroExplosionShort07Sound9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90soundList, GDRetroExplosionShort08Sound9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            jm90add9019090hO9090cBasicArrayList(this.f90soundList, GDRetroExplosionShort10Sound9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N68162;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0GameSoundsFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        jtbrk90N68162 := FALSE; jtcont90N68162 := FALSE; jres90N68162 := NIL;
        jtry90N68162(); jres90N68162 := jr90takeExc();
        IF jres90N68162 # NIL THEN
            jexc90N68162 := jr90excObj(jres90N68162);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N68162) THEN
                l90e := jexc90N68162;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N68162);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD0GameSoundsFactory9090init9009090p;
PROCEDURE GD0GameSoundsFactory9090new9009090p*(): Object;
  VAR this: GD0GameSoundsFactory;
BEGIN
    GD0GameSoundsFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0GameSoundsFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0GameSoundsFactory9090new9009090p;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.media.audio*)

(*jclass GD1GameSoundsFactory extends Object*)
TYPE
  GD1GameSoundsFactory* = POINTER TO GD1GameSoundsFactoryDesc;
  GD1GameSoundsFactoryDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90soundList*: Object;
  END;
VAR
  GD1GameSoundsFactory9090sinit: BOOLEAN;
  GD1GameSoundsFactory9090sv90instance*: Object;
PROCEDURE GD1GameSoundsFactory9090sget90instance*(): Object; BEGIN GD1GameSoundsFactory9090clinit(); RETURN GD1GameSoundsFactory9090sv90instance END GD1GameSoundsFactory9090sget90instance;
PROCEDURE GD1GameSoundsFactory9090sset90instance*(v: Object): Object; BEGIN GD1GameSoundsFactory9090clinit(); GD1GameSoundsFactory9090sv90instance := v; RETURN v END GD1GameSoundsFactory9090sset90instance;
PROCEDURE GD1GameSoundsFactory9090clinit*();
BEGIN
    IF GD1GameSoundsFactory9090sinit THEN RETURN END;
    GD1GameSoundsFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1GameSoundsFactory9090sv90instance := GD1GameSoundsFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1GameSoundsFactory9090clinit;
PROCEDURE GD1GameSoundsFactory9090initFields*(this: GD1GameSoundsFactory);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90soundList := BasicArrayListD9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1GameSoundsFactory9090initFields;
PROCEDURE GD1GameSoundsFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GD1GameSoundsFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GD1GameSoundsFactory9090sget90instance();
    RETURN NIL;
END GD1GameSoundsFactory9090s90getInstance9009090p;
PROCEDURE GD1GameSoundsFactory9090init9009090p*(this: GD1GameSoundsFactory);
  VAR
    l90e: Object;
    jres90N67437: Object;
    jexc90N67437: Object;
    jtbrk90N67437: BOOLEAN;
    jtcont90N67437: BOOLEAN;
  PROCEDURE jtry90N67437();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N67437;
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD1GameSoundsFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
        jtbrk90N67437 := FALSE; jtcont90N67437 := FALSE; jres90N67437 := NIL;
        jtry90N67437(); jres90N67437 := jr90takeExc();
        IF jres90N67437 # NIL THEN
            jexc90N67437 := jr90excObj(jres90N67437);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N67437) THEN
                l90e := jexc90N67437;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N67437);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END GD1GameSoundsFactory9090init9009090p;
PROCEDURE GD1GameSoundsFactory9090new9009090p*(): Object;
  VAR this: GD1GameSoundsFactory;
BEGIN
    GD1GameSoundsFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1GameSoundsFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1GameSoundsFactory9090new9009090p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
