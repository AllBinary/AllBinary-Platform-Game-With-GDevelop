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
<xsl:variable name="node19999" select="number(substring(generate-id($events[60]),2)) - 65536"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=0 and $GD_EXTERNAL_LAYOUT_INDEX=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/><xsl:call-template name="fragment9"/><xsl:call-template name="fragment10"/><xsl:call-template name="fragment11"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalLinkLayoutGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game0ExternalLinkLayoutGDNode extends Object*)
TYPE
  GD0Game0ExternalLinkLayoutGDNode* = POINTER TO GD0Game0ExternalLinkLayoutGDNodeDesc;
  GD0Game0ExternalLinkLayoutGDNodeDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90stringUtil*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90gdObjectsFactory*: Object;
  END;
VAR
  GD0Game0ExternalLinkLayoutGDNode9090sinit: BOOLEAN;
  GD0Game0ExternalLinkLayoutGDNode9090sv90instance*: Object;
PROCEDURE GD0Game0ExternalLinkLayoutGDNode9090sget90instance*(): Object; BEGIN GD0Game0ExternalLinkLayoutGDNode9090clinit(); RETURN GD0Game0ExternalLinkLayoutGDNode9090sv90instance END GD0Game0ExternalLinkLayoutGDNode9090sget90instance;
PROCEDURE GD0Game0ExternalLinkLayoutGDNode9090sset90instance*(v: Object): Object; BEGIN GD0Game0ExternalLinkLayoutGDNode9090clinit(); GD0Game0ExternalLinkLayoutGDNode9090sv90instance := v; RETURN v END GD0Game0ExternalLinkLayoutGDNode9090sset90instance;
PROCEDURE GD0Game0ExternalLinkLayoutGDNode9090clinit*();
BEGIN
    IF GD0Game0ExternalLinkLayoutGDNode9090sinit THEN RETURN END;
    GD0Game0ExternalLinkLayoutGDNode9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0Game0ExternalLinkLayoutGDNode9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0Game0ExternalLinkLayoutGDNode9090clinit;
PROCEDURE GD0Game0ExternalLinkLayoutGDNode9090initFields*(this: GD0Game0ExternalLinkLayoutGDNode);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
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
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdObjectsFactory := GD0GDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0Game0ExternalLinkLayoutGDNode9090initFields;
PROCEDURE GD0Game0ExternalLinkLayoutGDNode9090s90getInstance9009090p*(): Object;
BEGIN
    GD0Game0ExternalLinkLayoutGDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0Game0ExternalLinkLayoutGDNode9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0Game0ExternalLinkLayoutGDNode9090sget90instance(), GD0Game0ExternalLinkLayoutGDNode9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0Game0ExternalLinkLayoutGDNode(GD0Game0ExternalLinkLayoutGDNode9090sget90instance());
    RETURN NIL;
END GD0Game0ExternalLinkLayoutGDNode9090s90getInstance9009090p;
PROCEDURE GD0Game0ExternalLinkLayoutGDNode9090init9009090p*(this: GD0Game0ExternalLinkLayoutGDNode);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0Game0ExternalLinkLayoutGDNode9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0Game0ExternalLinkLayoutGDNode9090init9009090p;
PROCEDURE GD0Game0ExternalLinkLayoutGDNode9090new9009090p*(): Object;
  VAR this: GD0Game0ExternalLinkLayoutGDNode;
BEGIN
    GD0Game0ExternalLinkLayoutGDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0Game0ExternalLinkLayoutGDNode9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0Game0ExternalLinkLayoutGDNode9090new9009090p;
(*jparams GD0Game0ExternalLinkLayoutGDNode__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (VAR this: GD0Game0ExternalLinkLayoutGDNodeDesc) m90init9029090pOO90rV*(l90imageResources: Object; l90resources: Object);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90NODE90106: Object;
    l90e: Object;
    jres90N114701: Object;
    jexc90N114701: Object;
    jtbrk90N114701: BOOLEAN;
    jtcont90N114701: BOOLEAN;
  PROCEDURE jtry90N114701();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := 1.0E0;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901069090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("106")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90NODE90106 := GD0Game0ExternalLinkLayoutGDNode9019090anew(this.jself, 106);
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE901069090cGDGameGlobals(this.f90gameGlobals), l90NODE90106);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90LandscapeBasesGDNode9090cGD0SpecialAnimationGlobals(this.f90globals), l90NODE90106);
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N114701;
BEGIN
        jtbrk90N114701 := FALSE; jtcont90N114701 := FALSE; jres90N114701 := NIL;
        jtry90N114701(); jres90N114701 := jr90takeExc();
        IF jres90N114701 # NIL THEN
            jexc90N114701 := jr90excObj(jres90N114701);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N114701) THEN
                l90e := jexc90N114701;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N114701);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90init9029090pOO90rV;

(*jclass GD0Game0ExternalLinkLayoutGDNode_1 extends GDNode*)
(*jouter GD0Game0ExternalLinkLayoutGDNode_1 GD0Game0ExternalLinkLayoutGDNode inner*)
TYPE
  GD0Game0ExternalLinkLayoutGDNode901* = POINTER TO GD0Game0ExternalLinkLayoutGDNode901Desc;
  GD0Game0ExternalLinkLayoutGDNode901Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0Game0ExternalLinkLayoutGDNode901*: Object;
    f90imageResources*: Object;
    f90resources*: Object;
    f90EVENT90AS90STRING90106*: Object;
  END;
VAR
  GD0Game0ExternalLinkLayoutGDNode9019090sinit: BOOLEAN;
PROCEDURE GD0Game0ExternalLinkLayoutGDNode9019090clinit*(); BEGIN END GD0Game0ExternalLinkLayoutGDNode9019090clinit;
PROCEDURE GD0Game0ExternalLinkLayoutGDNode9019090initFields*(this: GD0Game0ExternalLinkLayoutGDNode901);
BEGIN
    this.f90imageResources := GD0SpecialAnimationImageResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90resources := GD0SpecialAnimationGDResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING90106 := jr90str("Event - nodeId=N65642 - 106 position=1 totalRecursions=-1 type= disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD0Game0ExternalLinkLayoutGDNode9019090initFields;
PROCEDURE GD0Game0ExternalLinkLayoutGDNode9019090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0Game0ExternalLinkLayoutGDNode901;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0Game0ExternalLinkLayoutGDNode901 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0Game0ExternalLinkLayoutGDNode9019090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0Game0ExternalLinkLayoutGDNode9019090anew;
PROCEDURE (VAR this: GD0Game0ExternalLinkLayoutGDNode901Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90EVENT90AS90STRING90106, jr90str("LandscapeBases")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal0CreateInstance(GD0GameExternal0CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1CreateInstance(GD0GameExternal1CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal2CreateInstance(GD0GameExternal2CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal3CreateInstance(GD0GameExternal3CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal4CreateInstance(GD0GameExternal4CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal5CreateInstance(GD0GameExternal5CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal6CreateInstance(GD0GameExternal6CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal7CreateInstance(GD0GameExternal7CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal8CreateInstance(GD0GameExternal8CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal99CreateInstance(GD0GameExternal99CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal10CreateInstance(GD0GameExternal10CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal11CreateInstance(GD0GameExternal11CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal12CreateInstance(GD0GameExternal12CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal13CreateInstance(GD0GameExternal13CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal14CreateInstance(GD0GameExternal14CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal15CreateInstance(GD0GameExternal15CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal16CreateInstance(GD0GameExternal16CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal17CreateInstance(GD0GameExternal17CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal18CreateInstance(GD0GameExternal18CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal199CreateInstance(GD0GameExternal199CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal20CreateInstance(GD0GameExternal20CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal21CreateInstance(GD0GameExternal21CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal22CreateInstance(GD0GameExternal22CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal23CreateInstance(GD0GameExternal23CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal24CreateInstance(GD0GameExternal24CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal25CreateInstance(GD0GameExternal25CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal26CreateInstance(GD0GameExternal26CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal27CreateInstance(GD0GameExternal27CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal28CreateInstance(GD0GameExternal28CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal299CreateInstance(GD0GameExternal299CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal30CreateInstance(GD0GameExternal30CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal31CreateInstance(GD0GameExternal31CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal32CreateInstance(GD0GameExternal32CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal33CreateInstance(GD0GameExternal33CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal34CreateInstance(GD0GameExternal34CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal35CreateInstance(GD0GameExternal35CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal36CreateInstance(GD0GameExternal36CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal37CreateInstance(GD0GameExternal37CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal38CreateInstance(GD0GameExternal38CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal399CreateInstance(GD0GameExternal399CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal40CreateInstance(GD0GameExternal40CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal41CreateInstance(GD0GameExternal41CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal42CreateInstance(GD0GameExternal42CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal43CreateInstance(GD0GameExternal43CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal44CreateInstance(GD0GameExternal44CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal45CreateInstance(GD0GameExternal45CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal46CreateInstance(GD0GameExternal46CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal47CreateInstance(GD0GameExternal47CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal48CreateInstance(GD0GameExternal48CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal499CreateInstance(GD0GameExternal499CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal50CreateInstance(GD0GameExternal50CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal51CreateInstance(GD0GameExternal51CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal52CreateInstance(GD0GameExternal52CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal53CreateInstance(GD0GameExternal53CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal54CreateInstance(GD0GameExternal54CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal55CreateInstance(GD0GameExternal55CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal56CreateInstance(GD0GameExternal56CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal57CreateInstance(GD0GameExternal57CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal58CreateInstance(GD0GameExternal58CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal599CreateInstance(GD0GameExternal599CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal60CreateInstance(GD0GameExternal60CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal61CreateInstance(GD0GameExternal61CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal62CreateInstance(GD0GameExternal62CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal63CreateInstance(GD0GameExternal63CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal64CreateInstance(GD0GameExternal64CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal65CreateInstance(GD0GameExternal65CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal66CreateInstance(GD0GameExternal66CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal67CreateInstance(GD0GameExternal67CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal68CreateInstance(GD0GameExternal68CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal699CreateInstance(GD0GameExternal699CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal70CreateInstance(GD0GameExternal70CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal71CreateInstance(GD0GameExternal71CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal72CreateInstance(GD0GameExternal72CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal73CreateInstance(GD0GameExternal73CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal74CreateInstance(GD0GameExternal74CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal75CreateInstance(GD0GameExternal75CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal76CreateInstance(GD0GameExternal76CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal77CreateInstance(GD0GameExternal77CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal78CreateInstance(GD0GameExternal78CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal799CreateInstance(GD0GameExternal799CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal80CreateInstance(GD0GameExternal80CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal81CreateInstance(GD0GameExternal81CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal82CreateInstance(GD0GameExternal82CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal83CreateInstance(GD0GameExternal83CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal84CreateInstance(GD0GameExternal84CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal85CreateInstance(GD0GameExternal85CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal86CreateInstance(GD0GameExternal86CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal87CreateInstance(GD0GameExternal87CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal88CreateInstance(GD0GameExternal88CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal899CreateInstance(GD0GameExternal899CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal990CreateInstance(GD0GameExternal990CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal991CreateInstance(GD0GameExternal991CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal992CreateInstance(GD0GameExternal992CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal993CreateInstance(GD0GameExternal993CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal994CreateInstance(GD0GameExternal994CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal995CreateInstance(GD0GameExternal995CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal996CreateInstance(GD0GameExternal996CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal997CreateInstance(GD0GameExternal997CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal998CreateInstance(GD0GameExternal998CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal9999CreateInstance(GD0GameExternal9999CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal100CreateInstance(GD0GameExternal100CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal101CreateInstance(GD0GameExternal101CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal102CreateInstance(GD0GameExternal102CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal103CreateInstance(GD0GameExternal103CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal104CreateInstance(GD0GameExternal104CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal105CreateInstance(GD0GameExternal105CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal106CreateInstance(GD0GameExternal106CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal107CreateInstance(GD0GameExternal107CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal108CreateInstance(GD0GameExternal108CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1099CreateInstance(GD0GameExternal1099CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal110CreateInstance(GD0GameExternal110CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal111CreateInstance(GD0GameExternal111CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal112CreateInstance(GD0GameExternal112CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal113CreateInstance(GD0GameExternal113CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal114CreateInstance(GD0GameExternal114CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal115CreateInstance(GD0GameExternal115CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal116CreateInstance(GD0GameExternal116CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal117CreateInstance(GD0GameExternal117CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal118CreateInstance(GD0GameExternal118CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1199CreateInstance(GD0GameExternal1199CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal120CreateInstance(GD0GameExternal120CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal121CreateInstance(GD0GameExternal121CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal122CreateInstance(GD0GameExternal122CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal123CreateInstance(GD0GameExternal123CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal124CreateInstance(GD0GameExternal124CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal125CreateInstance(GD0GameExternal125CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal126CreateInstance(GD0GameExternal126CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal127CreateInstance(GD0GameExternal127CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal128CreateInstance(GD0GameExternal128CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1299CreateInstance(GD0GameExternal1299CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal130CreateInstance(GD0GameExternal130CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal131CreateInstance(GD0GameExternal131CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal132CreateInstance(GD0GameExternal132CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal133CreateInstance(GD0GameExternal133CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal134CreateInstance(GD0GameExternal134CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal135CreateInstance(GD0GameExternal135CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal136CreateInstance(GD0GameExternal136CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal137CreateInstance(GD0GameExternal137CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal138CreateInstance(GD0GameExternal138CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1399CreateInstance(GD0GameExternal1399CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal140CreateInstance(GD0GameExternal140CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal141CreateInstance(GD0GameExternal141CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal142CreateInstance(GD0GameExternal142CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal143CreateInstance(GD0GameExternal143CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal144CreateInstance(GD0GameExternal144CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal145CreateInstance(GD0GameExternal145CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal146CreateInstance(GD0GameExternal146CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal147CreateInstance(GD0GameExternal147CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal148CreateInstance(GD0GameExternal148CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1499CreateInstance(GD0GameExternal1499CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal150CreateInstance(GD0GameExternal150CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal151CreateInstance(GD0GameExternal151CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal152CreateInstance(GD0GameExternal152CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal153CreateInstance(GD0GameExternal153CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal154CreateInstance(GD0GameExternal154CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal155CreateInstance(GD0GameExternal155CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal156CreateInstance(GD0GameExternal156CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal157CreateInstance(GD0GameExternal157CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal158CreateInstance(GD0GameExternal158CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1599CreateInstance(GD0GameExternal1599CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal160CreateInstance(GD0GameExternal160CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal161CreateInstance(GD0GameExternal161CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal162CreateInstance(GD0GameExternal162CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal163CreateInstance(GD0GameExternal163CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal164CreateInstance(GD0GameExternal164CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal165CreateInstance(GD0GameExternal165CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal166CreateInstance(GD0GameExternal166CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal167CreateInstance(GD0GameExternal167CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal168CreateInstance(GD0GameExternal168CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1699CreateInstance(GD0GameExternal1699CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal170CreateInstance(GD0GameExternal170CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal171CreateInstance(GD0GameExternal171CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal172CreateInstance(GD0GameExternal172CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal173CreateInstance(GD0GameExternal173CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal174CreateInstance(GD0GameExternal174CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal175CreateInstance(GD0GameExternal175CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal176CreateInstance(GD0GameExternal176CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal177CreateInstance(GD0GameExternal177CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal178CreateInstance(GD0GameExternal178CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1799CreateInstance(GD0GameExternal1799CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal180CreateInstance(GD0GameExternal180CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal181CreateInstance(GD0GameExternal181CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal182CreateInstance(GD0GameExternal182CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal183CreateInstance(GD0GameExternal183CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal184CreateInstance(GD0GameExternal184CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal185CreateInstance(GD0GameExternal185CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal186CreateInstance(GD0GameExternal186CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal187CreateInstance(GD0GameExternal187CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal188CreateInstance(GD0GameExternal188CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1899CreateInstance(GD0GameExternal1899CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1990CreateInstance(GD0GameExternal1990CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1991CreateInstance(GD0GameExternal1991CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1992CreateInstance(GD0GameExternal1992CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1993CreateInstance(GD0GameExternal1993CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1994CreateInstance(GD0GameExternal1994CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1995CreateInstance(GD0GameExternal1995CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1996CreateInstance(GD0GameExternal1996CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1997CreateInstance(GD0GameExternal1997CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1998CreateInstance(GD0GameExternal1998CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal</xsl:text><xsl:value-of select="$node19999"/><xsl:text>CreateInstance(GD0GameExternal</xsl:text><xsl:value-of select="$node19999"/><xsl:text>CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal200CreateInstance(GD0GameExternal200CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal201CreateInstance(GD0GameExternal201CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal202CreateInstance(GD0GameExternal202CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal203CreateInstance(GD0GameExternal203CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal204CreateInstance(GD0GameExternal204CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal205CreateInstance(GD0GameExternal205CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal206CreateInstance(GD0GameExternal206CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal207CreateInstance(GD0GameExternal207CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal208CreateInstance(GD0GameExternal208CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal2099CreateInstance(GD0GameExternal2099CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal210CreateInstance(GD0GameExternal210CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal211CreateInstance(GD0GameExternal211CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal212CreateInstance(GD0GameExternal212CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal213CreateInstance(GD0GameExternal213CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal214CreateInstance(GD0GameExternal214CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal215CreateInstance(GD0GameExternal215CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game1ExternalLinkLayoutGDNode extends Object*)
TYPE
  GD0Game1ExternalLinkLayoutGDNode* = POINTER TO GD0Game1ExternalLinkLayoutGDNodeDesc;
  GD0Game1ExternalLinkLayoutGDNodeDesc* = RECORD (ObjectDesc)
    f90logUtil*: Object;
    f90commonStrings*: Object;
    f90stringUtil*: Object;
    f90nullUtil*: Object;
    f90arrayUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90globals*: Object;
    f90gdObjectsFactory*: Object;
  END;
VAR
  GD0Game1ExternalLinkLayoutGDNode9090sinit: BOOLEAN;
  GD0Game1ExternalLinkLayoutGDNode9090sv90instance*: Object;
PROCEDURE GD0Game1ExternalLinkLayoutGDNode9090sget90instance*(): Object; BEGIN GD0Game1ExternalLinkLayoutGDNode9090clinit(); RETURN GD0Game1ExternalLinkLayoutGDNode9090sv90instance END GD0Game1ExternalLinkLayoutGDNode9090sget90instance;
PROCEDURE GD0Game1ExternalLinkLayoutGDNode9090sset90instance*(v: Object): Object; BEGIN GD0Game1ExternalLinkLayoutGDNode9090clinit(); GD0Game1ExternalLinkLayoutGDNode9090sv90instance := v; RETURN v END GD0Game1ExternalLinkLayoutGDNode9090sset90instance;
PROCEDURE GD0Game1ExternalLinkLayoutGDNode9090clinit*();
BEGIN
    IF GD0Game1ExternalLinkLayoutGDNode9090sinit THEN RETURN END;
    GD0Game1ExternalLinkLayoutGDNode9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0Game1ExternalLinkLayoutGDNode9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0Game1ExternalLinkLayoutGDNode9090clinit;
PROCEDURE GD0Game1ExternalLinkLayoutGDNode9090initFields*(this: GD0Game1ExternalLinkLayoutGDNode);
BEGIN
    this.f90logUtil := LogUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90commonStrings := CommonStrings9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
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
    this.f90globals := GD0SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdObjectsFactory := GD0GDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD0Game1ExternalLinkLayoutGDNode9090initFields;
PROCEDURE GD0Game1ExternalLinkLayoutGDNode9090s90getInstance9009090p*(): Object;
BEGIN
    GD0Game1ExternalLinkLayoutGDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0Game1ExternalLinkLayoutGDNode9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0Game1ExternalLinkLayoutGDNode9090sget90instance(), GD0Game1ExternalLinkLayoutGDNode9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0Game1ExternalLinkLayoutGDNode(GD0Game1ExternalLinkLayoutGDNode9090sget90instance());
    RETURN NIL;
END GD0Game1ExternalLinkLayoutGDNode9090s90getInstance9009090p;
PROCEDURE GD0Game1ExternalLinkLayoutGDNode9090init9009090p*(this: GD0Game1ExternalLinkLayoutGDNode);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0Game1ExternalLinkLayoutGDNode9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0Game1ExternalLinkLayoutGDNode9090init9009090p;
PROCEDURE GD0Game1ExternalLinkLayoutGDNode9090new9009090p*(): Object;
  VAR this: GD0Game1ExternalLinkLayoutGDNode;
BEGIN
    GD0Game1ExternalLinkLayoutGDNode9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0Game1ExternalLinkLayoutGDNode9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0Game1ExternalLinkLayoutGDNode9090new9009090p;
(*jparams GD0Game1ExternalLinkLayoutGDNode__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (VAR this: GD0Game1ExternalLinkLayoutGDNodeDesc) m90init9029090pOO90rV*(l90imageResources: Object; l90resources: Object);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90NODE907074: Object;
    l90e: Object;
    jres90N114701: Object;
    jexc90N114701: Object;
    jtbrk90N114701: BOOLEAN;
    jtcont90N114701: BOOLEAN;
  PROCEDURE jtry90N114701();
  BEGIN
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90START9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
            l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := 1.0E0;
            IF (jr90elemObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9070749090cGDGameGlobals(this.f90gameGlobals)) # NIL) THEN
                jr90throw(RuntimeException9090new9019090hT(jr90str("7074")));
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
            l90NODE907074 := GD0Game1ExternalLinkLayoutGDNode9019090anew(this.jself, 7074);
            IF jr90exc # NIL THEN RETURN END;
            jr90asetObjArray(jgetf90nodeArray9090cGDGameGlobals(this.f90gameGlobals), jgetf90NODE9070749090cGDGameGlobals(this.f90gameGlobals), l90NODE907074);
            IF jr90exc # NIL THEN RETURN END;
            jr90setget(jgetf90PortraitBasesGDNode9090cGD0SpecialAnimationGlobals(this.f90globals), l90NODE907074);
            IF jr90exc # NIL THEN RETURN END;
            jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jgetf90END9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings));
            IF jr90exc # NIL THEN RETURN END;
  END jtry90N114701;
BEGIN
        jtbrk90N114701 := FALSE; jtcont90N114701 := FALSE; jres90N114701 := NIL;
        jtry90N114701(); jres90N114701 := jr90takeExc();
        IF jres90N114701 # NIL THEN
            jexc90N114701 := jr90excObj(jres90N114701);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N114701) THEN
                l90e := jexc90N114701;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N114701);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90init9029090pOO90rV;

(*jclass GD0Game1ExternalLinkLayoutGDNode_1 extends GDNode*)
(*jouter GD0Game1ExternalLinkLayoutGDNode_1 GD0Game1ExternalLinkLayoutGDNode inner*)
TYPE
  GD0Game1ExternalLinkLayoutGDNode901* = POINTER TO GD0Game1ExternalLinkLayoutGDNode901Desc;
  GD0Game1ExternalLinkLayoutGDNode901Desc* = RECORD (GDNodeDesc)
    f90jouter90GD0Game1ExternalLinkLayoutGDNode901*: Object;
    f90imageResources*: Object;
    f90resources*: Object;
    f90EVENT90AS90STRING907074*: Object;
  END;
VAR
  GD0Game1ExternalLinkLayoutGDNode9019090sinit: BOOLEAN;
PROCEDURE GD0Game1ExternalLinkLayoutGDNode9019090clinit*(); BEGIN END GD0Game1ExternalLinkLayoutGDNode9019090clinit;
PROCEDURE GD0Game1ExternalLinkLayoutGDNode9019090initFields*(this: GD0Game1ExternalLinkLayoutGDNode901);
BEGIN
    this.f90imageResources := GD0SpecialAnimationImageResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90resources := GD0SpecialAnimationGDResources9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90EVENT90AS90STRING907074 := jr90str("Event - nodeId=N72610 - 7074 position=2 totalRecursions=-1 type= disable=");
    IF jr90exc # NIL THEN RETURN END;
END GD0Game1ExternalLinkLayoutGDNode9019090initFields;
PROCEDURE GD0Game1ExternalLinkLayoutGDNode9019090anew*(l90jouter: Object; a1: INTEGER): Object;
  VAR this: GD0Game1ExternalLinkLayoutGDNode901;
BEGIN
    NEW(this); this.jself := this;
    this.f90jouter90GD0Game1ExternalLinkLayoutGDNode901 := l90jouter;
    GDNode9090init9019090hI(this, a1);
    IF jr90exc # NIL THEN RETURN NIL END;
    GD0Game1ExternalLinkLayoutGDNode9019090initFields(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0Game1ExternalLinkLayoutGDNode9019090anew;
PROCEDURE (VAR this: GD0Game1ExternalLinkLayoutGDNode901Desc) m90process9009090p90rZ*(): BOOLEAN;
BEGIN
                    jm90putF9039090hTOT9090cLogUtil(this.f90logUtil, jr90concat(this.f90EVENT90AS90STRING907074, jr90str("PortraitBases")), this.jself, jgetf90PROCESS9090cCommonStrings(this.f90commonStrings));
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal0CreateInstance(GD0GameExternal0CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1CreateInstance(GD0GameExternal1CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal2CreateInstance(GD0GameExternal2CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal3CreateInstance(GD0GameExternal3CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal4CreateInstance(GD0GameExternal4CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal5CreateInstance(GD0GameExternal5CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal6CreateInstance(GD0GameExternal6CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal7CreateInstance(GD0GameExternal7CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal8CreateInstance(GD0GameExternal8CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal99CreateInstance(GD0GameExternal99CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal10CreateInstance(GD0GameExternal10CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal11CreateInstance(GD0GameExternal11CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal12CreateInstance(GD0GameExternal12CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal13CreateInstance(GD0GameExternal13CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal14CreateInstance(GD0GameExternal14CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal15CreateInstance(GD0GameExternal15CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal16CreateInstance(GD0GameExternal16CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal17CreateInstance(GD0GameExternal17CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal18CreateInstance(GD0GameExternal18CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal199CreateInstance(GD0GameExternal199CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal20CreateInstance(GD0GameExternal20CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal21CreateInstance(GD0GameExternal21CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal22CreateInstance(GD0GameExternal22CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal23CreateInstance(GD0GameExternal23CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal24CreateInstance(GD0GameExternal24CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal25CreateInstance(GD0GameExternal25CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal26CreateInstance(GD0GameExternal26CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal27CreateInstance(GD0GameExternal27CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal28CreateInstance(GD0GameExternal28CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal299CreateInstance(GD0GameExternal299CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal30CreateInstance(GD0GameExternal30CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal31CreateInstance(GD0GameExternal31CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal32CreateInstance(GD0GameExternal32CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal33CreateInstance(GD0GameExternal33CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal34CreateInstance(GD0GameExternal34CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal35CreateInstance(GD0GameExternal35CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal36CreateInstance(GD0GameExternal36CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal37CreateInstance(GD0GameExternal37CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal38CreateInstance(GD0GameExternal38CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal399CreateInstance(GD0GameExternal399CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal40CreateInstance(GD0GameExternal40CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal41CreateInstance(GD0GameExternal41CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal42CreateInstance(GD0GameExternal42CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal43CreateInstance(GD0GameExternal43CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal44CreateInstance(GD0GameExternal44CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal45CreateInstance(GD0GameExternal45CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal46CreateInstance(GD0GameExternal46CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal47CreateInstance(GD0GameExternal47CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal48CreateInstance(GD0GameExternal48CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal499CreateInstance(GD0GameExternal499CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal50CreateInstance(GD0GameExternal50CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal51CreateInstance(GD0GameExternal51CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal52CreateInstance(GD0GameExternal52CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal53CreateInstance(GD0GameExternal53CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal54CreateInstance(GD0GameExternal54CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal55CreateInstance(GD0GameExternal55CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal56CreateInstance(GD0GameExternal56CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal57CreateInstance(GD0GameExternal57CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal58CreateInstance(GD0GameExternal58CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal599CreateInstance(GD0GameExternal599CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal60CreateInstance(GD0GameExternal60CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal61CreateInstance(GD0GameExternal61CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal62CreateInstance(GD0GameExternal62CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal63CreateInstance(GD0GameExternal63CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal64CreateInstance(GD0GameExternal64CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal65CreateInstance(GD0GameExternal65CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal66CreateInstance(GD0GameExternal66CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal67CreateInstance(GD0GameExternal67CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal68CreateInstance(GD0GameExternal68CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal699CreateInstance(GD0GameExternal699CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal70CreateInstance(GD0GameExternal70CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal71CreateInstance(GD0GameExternal71CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal72CreateInstance(GD0GameExternal72CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal73CreateInstance(GD0GameExternal73CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal74CreateInstance(GD0GameExternal74CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal75CreateInstance(GD0GameExternal75CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal76CreateInstance(GD0GameExternal76CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal77CreateInstance(GD0GameExternal77CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal78CreateInstance(GD0GameExternal78CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal799CreateInstance(GD0GameExternal799CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal80CreateInstance(GD0GameExternal80CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal81CreateInstance(GD0GameExternal81CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal82CreateInstance(GD0GameExternal82CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal83CreateInstance(GD0GameExternal83CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal84CreateInstance(GD0GameExternal84CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal85CreateInstance(GD0GameExternal85CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal86CreateInstance(GD0GameExternal86CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal87CreateInstance(GD0GameExternal87CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal88CreateInstance(GD0GameExternal88CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal899CreateInstance(GD0GameExternal899CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal990CreateInstance(GD0GameExternal990CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal991CreateInstance(GD0GameExternal991CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal992CreateInstance(GD0GameExternal992CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal993CreateInstance(GD0GameExternal993CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal994CreateInstance(GD0GameExternal994CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal995CreateInstance(GD0GameExternal995CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal996CreateInstance(GD0GameExternal996CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal997CreateInstance(GD0GameExternal997CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal998CreateInstance(GD0GameExternal998CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal9999CreateInstance(GD0GameExternal9999CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal100CreateInstance(GD0GameExternal100CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal101CreateInstance(GD0GameExternal101CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal102CreateInstance(GD0GameExternal102CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal103CreateInstance(GD0GameExternal103CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal104CreateInstance(GD0GameExternal104CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal105CreateInstance(GD0GameExternal105CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal106CreateInstance(GD0GameExternal106CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal107CreateInstance(GD0GameExternal107CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal108CreateInstance(GD0GameExternal108CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1099CreateInstance(GD0GameExternal1099CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal110CreateInstance(GD0GameExternal110CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal111CreateInstance(GD0GameExternal111CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal112CreateInstance(GD0GameExternal112CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal113CreateInstance(GD0GameExternal113CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal114CreateInstance(GD0GameExternal114CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal115CreateInstance(GD0GameExternal115CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal116CreateInstance(GD0GameExternal116CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal117CreateInstance(GD0GameExternal117CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal118CreateInstance(GD0GameExternal118CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1199CreateInstance(GD0GameExternal1199CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal120CreateInstance(GD0GameExternal120CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal121CreateInstance(GD0GameExternal121CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal122CreateInstance(GD0GameExternal122CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal123CreateInstance(GD0GameExternal123CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal124CreateInstance(GD0GameExternal124CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal125CreateInstance(GD0GameExternal125CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal126CreateInstance(GD0GameExternal126CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal127CreateInstance(GD0GameExternal127CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal128CreateInstance(GD0GameExternal128CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1299CreateInstance(GD0GameExternal1299CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal130CreateInstance(GD0GameExternal130CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal131CreateInstance(GD0GameExternal131CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal132CreateInstance(GD0GameExternal132CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal133CreateInstance(GD0GameExternal133CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal134CreateInstance(GD0GameExternal134CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal135CreateInstance(GD0GameExternal135CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal136CreateInstance(GD0GameExternal136CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal137CreateInstance(GD0GameExternal137CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal138CreateInstance(GD0GameExternal138CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1399CreateInstance(GD0GameExternal1399CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal140CreateInstance(GD0GameExternal140CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal141CreateInstance(GD0GameExternal141CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal142CreateInstance(GD0GameExternal142CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal143CreateInstance(GD0GameExternal143CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal144CreateInstance(GD0GameExternal144CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal145CreateInstance(GD0GameExternal145CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal146CreateInstance(GD0GameExternal146CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal147CreateInstance(GD0GameExternal147CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal148CreateInstance(GD0GameExternal148CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1499CreateInstance(GD0GameExternal1499CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal150CreateInstance(GD0GameExternal150CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal151CreateInstance(GD0GameExternal151CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal152CreateInstance(GD0GameExternal152CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal153CreateInstance(GD0GameExternal153CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal154CreateInstance(GD0GameExternal154CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal155CreateInstance(GD0GameExternal155CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal156CreateInstance(GD0GameExternal156CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal157CreateInstance(GD0GameExternal157CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal158CreateInstance(GD0GameExternal158CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1599CreateInstance(GD0GameExternal1599CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal160CreateInstance(GD0GameExternal160CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal161CreateInstance(GD0GameExternal161CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal162CreateInstance(GD0GameExternal162CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal163CreateInstance(GD0GameExternal163CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal164CreateInstance(GD0GameExternal164CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal165CreateInstance(GD0GameExternal165CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal166CreateInstance(GD0GameExternal166CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal167CreateInstance(GD0GameExternal167CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal168CreateInstance(GD0GameExternal168CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1699CreateInstance(GD0GameExternal1699CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal170CreateInstance(GD0GameExternal170CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal171CreateInstance(GD0GameExternal171CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal172CreateInstance(GD0GameExternal172CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal173CreateInstance(GD0GameExternal173CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal174CreateInstance(GD0GameExternal174CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal175CreateInstance(GD0GameExternal175CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal176CreateInstance(GD0GameExternal176CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal177CreateInstance(GD0GameExternal177CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal178CreateInstance(GD0GameExternal178CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1799CreateInstance(GD0GameExternal1799CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal180CreateInstance(GD0GameExternal180CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal181CreateInstance(GD0GameExternal181CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal182CreateInstance(GD0GameExternal182CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal183CreateInstance(GD0GameExternal183CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal184CreateInstance(GD0GameExternal184CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal185CreateInstance(GD0GameExternal185CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal186CreateInstance(GD0GameExternal186CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal187CreateInstance(GD0GameExternal187CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal188CreateInstance(GD0GameExternal188CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1899CreateInstance(GD0GameExternal1899CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1990CreateInstance(GD0GameExternal1990CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1991CreateInstance(GD0GameExternal1991CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1992CreateInstance(GD0GameExternal1992CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1993CreateInstance(GD0GameExternal1993CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1994CreateInstance(GD0GameExternal1994CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1995CreateInstance(GD0GameExternal1995CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1996CreateInstance(GD0GameExternal1996CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1997CreateInstance(GD0GameExternal1997CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal1998CreateInstance(GD0GameExternal1998CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal</xsl:text><xsl:value-of select="$node19999"/><xsl:text>CreateInstance(GD0GameExternal</xsl:text><xsl:value-of select="$node19999"/><xsl:text>CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal200CreateInstance(GD0GameExternal200CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal201CreateInstance(GD0GameExternal201CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal202CreateInstance(GD0GameExternal202CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal203CreateInstance(GD0GameExternal203CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal204CreateInstance(GD0GameExternal204CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal205CreateInstance(GD0GameExternal205CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal206CreateInstance(GD0GameExternal206CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal207CreateInstance(GD0GameExternal207CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal208CreateInstance(GD0GameExternal208CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal2099CreateInstance(GD0GameExternal2099CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal210CreateInstance(GD0GameExternal210CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal211CreateInstance(GD0GameExternal211CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal212CreateInstance(GD0GameExternal212CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal213CreateInstance(GD0GameExternal213CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal214CreateInstance(GD0GameExternal214CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    jm90init9029090hUU9090cGD0GameExternal215CreateInstance(GD0GameExternal215CreateInstance9090s90getInstance9009090h(), this.f90imageResources, this.f90resources);
                    IF jr90exc # NIL THEN RETURN FALSE END;
                    RETURN TRUE;
    RETURN FALSE;
END m90process9009090p90rZ;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
