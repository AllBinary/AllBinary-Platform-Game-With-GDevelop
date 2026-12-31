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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDObjectsFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGlobalsGDObjectsFactory extends Object*)
TYPE
  GDGlobalsGDObjectsFactory* = POINTER TO GDGlobalsGDObjectsFactoryDesc;
  GDGlobalsGDObjectsFactoryDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90stringUtil*: Object;
    f90gdBehaviorUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90gdExtensionGDNodes*: Object;
  END;
VAR
  GDGlobalsGDObjectsFactory9090sinit: BOOLEAN;
  GDGlobalsGDObjectsFactory9090sv90instance*: Object;
PROCEDURE GDGlobalsGDObjectsFactory9090sget90instance*(): Object; BEGIN GDGlobalsGDObjectsFactory9090clinit(); RETURN GDGlobalsGDObjectsFactory9090sv90instance END GDGlobalsGDObjectsFactory9090sget90instance;
PROCEDURE GDGlobalsGDObjectsFactory9090sset90instance*(v: Object): Object; BEGIN GDGlobalsGDObjectsFactory9090clinit(); GDGlobalsGDObjectsFactory9090sv90instance := v; RETURN v END GDGlobalsGDObjectsFactory9090sset90instance;
PROCEDURE GDGlobalsGDObjectsFactory9090clinit*();
BEGIN
    IF GDGlobalsGDObjectsFactory9090sinit THEN RETURN END;
    GDGlobalsGDObjectsFactory9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GDGlobalsGDObjectsFactory9090sv90instance := GDGlobalsGDObjectsFactory9090new9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGlobalsGDObjectsFactory9090clinit;
PROCEDURE GDGlobalsGDObjectsFactory9090initFields*(this: GDGlobalsGDObjectsFactory);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdBehaviorUtil := GDBehaviorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdExtensionGDNodes := GDExtensionGDNodes9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGlobalsGDObjectsFactory9090initFields;
PROCEDURE GDGlobalsGDObjectsFactory9090s90getInstanceOrCreate9009090p*(): Object;
BEGIN
    GDGlobalsGDObjectsFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDGlobalsGDObjectsFactory9090sget90instance();
    RETURN NIL;
END GDGlobalsGDObjectsFactory9090s90getInstanceOrCreate9009090p;
PROCEDURE GDGlobalsGDObjectsFactory9090s90getInstance9009090p*(): Object;
BEGIN
    GDGlobalsGDObjectsFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        RETURN GDGlobalsGDObjectsFactory9090sget90instance();
    RETURN NIL;
END GDGlobalsGDObjectsFactory9090s90getInstance9009090p;
PROCEDURE GDGlobalsGDObjectsFactory9090init9009090p*(this: GDGlobalsGDObjectsFactory);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GDGlobalsGDObjectsFactory9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GDGlobalsGDObjectsFactory9090init9009090p;
PROCEDURE GDGlobalsGDObjectsFactory9090new9009090p*(): Object;
  VAR this: GDGlobalsGDObjectsFactory;
BEGIN
    GDGlobalsGDObjectsFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGlobalsGDObjectsFactory9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGlobalsGDObjectsFactory9090new9009090p;

(*jclass GDGlobalsGDObjectsFactory_Enemy extends GDObject*)
(*jouter GDGlobalsGDObjectsFactory_Enemy GDGlobalsGDObjectsFactory inner*)
TYPE
  GDGlobalsGDObjectsFactory90Enemy* = POINTER TO GDGlobalsGDObjectsFactory90EnemyDesc;
  GDGlobalsGDObjectsFactory90EnemyDesc* = RECORD (GDObjectDesc)
    f90jouter90GDGlobalsGDObjectsFactory90Enemy*: Object;
    f90stringUtil*: Object;
    f90tsUtil*: Object;
  END;
VAR
  GDGlobalsGDObjectsFactory90Enemy9090sinit: BOOLEAN;
PROCEDURE GDGlobalsGDObjectsFactory90Enemy9090clinit*();
BEGIN
    IF GDGlobalsGDObjectsFactory90Enemy9090sinit THEN RETURN END;
    GDGlobalsGDObjectsFactory90Enemy9090sinit := TRUE;
    GDObject9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDGlobalsGDObjectsFactory90Enemy9090clinit;
PROCEDURE GDGlobalsGDObjectsFactory90Enemy9090initFields*(this: GDGlobalsGDObjectsFactory90Enemy);
BEGIN
    this.f90stringUtil := StringUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90tsUtil := TsUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDGlobalsGDObjectsFactory90Enemy9090initFields;
PROCEDURE GDGlobalsGDObjectsFactory90Enemy9090init9059090pOIITT*(this: GDGlobalsGDObjectsFactory90Enemy; l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object; l90type: Object);
BEGIN
    this.f90jouter90GDGlobalsGDObjectsFactory90Enemy := l90jouter;
            GDObject9090init9049090hIITT(this, l90width, l90height, l90name, l90type);
            IF jr90exc # NIL THEN RETURN END;
            GDGlobalsGDObjectsFactory90Enemy9090initFields(this);
            IF jr90exc # NIL THEN RETURN END;
END GDGlobalsGDObjectsFactory90Enemy9090init9059090pOIITT;
PROCEDURE GDGlobalsGDObjectsFactory90Enemy9090new9059090pOIITT*(l90jouter: Object; l90width: INTEGER; l90height: INTEGER; l90name: Object; l90type: Object): Object;
  VAR this: GDGlobalsGDObjectsFactory90Enemy;
BEGIN
    GDGlobalsGDObjectsFactory90Enemy9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDGlobalsGDObjectsFactory90Enemy9090init9059090pOIITT(this, l90jouter, l90width, l90height, l90name, l90type);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDGlobalsGDObjectsFactory90Enemy9090new9059090pOIITT;
PROCEDURE (VAR this: GDGlobalsGDObjectsFactory90EnemyDesc) m90reset9009090p90rV*();
BEGIN
            jm90reset9009090h9090cGDInitialVariables(this.f90initialVariables);
            IF jr90exc # NIL THEN RETURN END;
END m90reset9009090p90rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
