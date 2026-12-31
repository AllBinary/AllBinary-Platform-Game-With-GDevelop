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
<xsl:variable name="item" select="$scene/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=5"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=6"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=7"><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=8"><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment10"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment11"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment12"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment13"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game0CreateInstance extends Object*)
TYPE
  GD0Game0CreateInstance* = POINTER TO GD0Game0CreateInstanceDesc;
  GD0Game0CreateInstanceDesc* = RECORD (ObjectDesc)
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
  GD0Game0CreateInstance9090sinit: BOOLEAN;
  GD0Game0CreateInstance9090sv90instance*: Object;
PROCEDURE GD0Game0CreateInstance9090sget90instance*(): Object; BEGIN GD0Game0CreateInstance9090clinit(); RETURN GD0Game0CreateInstance9090sv90instance END GD0Game0CreateInstance9090sget90instance;
PROCEDURE GD0Game0CreateInstance9090sset90instance*(v: Object): Object; BEGIN GD0Game0CreateInstance9090clinit(); GD0Game0CreateInstance9090sv90instance := v; RETURN v END GD0Game0CreateInstance9090sset90instance;
PROCEDURE GD0Game0CreateInstance9090clinit*();
BEGIN
    IF GD0Game0CreateInstance9090sinit THEN RETURN END;
    GD0Game0CreateInstance9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0Game0CreateInstance9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0Game0CreateInstance9090clinit;
PROCEDURE GD0Game0CreateInstance9090initFields*(this: GD0Game0CreateInstance);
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
END GD0Game0CreateInstance9090initFields;
PROCEDURE GD0Game0CreateInstance9090s90getInstance9009090p*(): Object;
BEGIN
    GD0Game0CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0Game0CreateInstance9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0Game0CreateInstance9090sget90instance(), GD0Game0CreateInstance9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0Game0CreateInstance(GD0Game0CreateInstance9090sget90instance());
    RETURN NIL;
END GD0Game0CreateInstance9090s90getInstance9009090p;
PROCEDURE GD0Game0CreateInstance9090init9009090p*(this: GD0Game0CreateInstance);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0Game0CreateInstance9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0Game0CreateInstance9090init9009090p;
PROCEDURE GD0Game0CreateInstance9090new9009090p*(): Object;
  VAR this: GD0Game0CreateInstance;
BEGIN
    GD0Game0CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0Game0CreateInstance9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0Game0CreateInstance9090new9009090p;
(*jparams GD0Game0CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (VAR this: GD0Game0CreateInstanceDesc) m90init9029090pOO90rV*(l90imageResources: Object; l90resources: Object);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90baseLayerScale: REAL;
    l90abToGBUtil: Object;
    l90allBinaryGameLayerManager: Object;
    l90width: INTEGER;
    l90height: INTEGER;
    l90customScale: REAL;
    l90tempX: REAL;
    l90tempY: REAL;
    l90ShipX: INTEGER;
    l90ShipY: INTEGER;
    l90Ship: Object;
    l90index: INTEGER;
    l90stringBuilder: Object;
    l90ShipGDGameLayer: Object;
    l90e: Object;
    jres90N99999945: Object;
    jexc90N99999945: Object;
    jtbrk90N99999945: BOOLEAN;
    jtcont90N99999945: BOOLEAN;
  PROCEDURE jtry90N99999945();
  BEGIN
            l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := 1.0E0;
            l90baseLayerScale := l90scale;
            l90abToGBUtil := ABToGBUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90allBinaryGameLayerManager := jgetf90allBinaryGameLayerManager9090cABToGBUtil(l90abToGBUtil);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
                l90width := jm90getWidth9009090h9090cRectangle(jgetf90ShipRectangle9090cGD0SpecialAnimationImageResources(l90imageResources));
                IF jr90exc # NIL THEN RETURN END;
                l90height := jm90getHeight9009090h9090cRectangle(jgetf90ShipRectangle9090cGD0SpecialAnimationImageResources(l90imageResources));
                IF jr90exc # NIL THEN RETURN END;
                l90customScale := 1.0E0;
                l90tempX := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90tempY := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90ShipX := jr90d2i(l90tempX);
                IF jr90exc # NIL THEN RETURN END;
                l90ShipY := jr90d2i(l90tempY);
                IF jr90exc # NIL THEN RETURN END;
                IF (jgetf90objectArray9090cBasicArrayList(jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) = jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                    jm90ensureCapacity9019090hI9090cBasicArrayList(jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), 1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90Ship := jcast90Ship(jm90get9039090hIIT9090cGDObjectFactory(jgetf90ShipGDObjectFactory9090cGD0GDObjectsFactory(this.f90gdObjectsFactory), l90width, l90height, jgetf90SHIP90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)));
                IF jr90exc # NIL THEN RETURN END;
                jm90set9049090hTIII9090cShip(l90Ship, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), l90ShipX, l90ShipY, 201);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90customScale9090cShip(l90Ship), l90customScale);
                IF jr90exc # NIL THEN RETURN END;
                l90index := jm90size9009090h9090cBasicArrayList(jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                l90stringBuilder := StringMaker9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90ShipGDGameLayer := jm90create9069090hITOFFO9090cGDGameLayerFactory(jgetf90ShipGDGameLayerFactory9090cGD0SpecialAnimationGDResources(l90resources), 0, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90SHIP90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)), jgetf90UNDERSCORE9090cCommonSeps(CommonSeps9090s90getInstance9009090h())), l90index)), l90Ship, l90scale, l90scale, GDConditionWithGroupActions9090sget90NULL90GD90CONDITION90WITH90GROUP90ACTIONS());
                IF jr90exc # NIL THEN RETURN END;
                jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90ShipGDGameLayer, l90allBinaryGameLayerManager);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90ShipGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90ShipGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90ShipGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90ShipGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hJ9090cGDGameLayer(l90ShipGDGameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                IF jr90exc # NIL THEN RETURN END;
                jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90ShipGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
            END;
  END jtry90N99999945;
BEGIN
        jtbrk90N99999945 := FALSE; jtcont90N99999945 := FALSE; jres90N99999945 := NIL;
        jtry90N99999945(); jres90N99999945 := jr90takeExc();
        IF jres90N99999945 # NIL THEN
            jexc90N99999945 := jr90excObj(jres90N99999945);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N99999945) THEN
                l90e := jexc90N99999945;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N99999945);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90init9029090pOO90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game1CreateInstance extends Object*)
TYPE
  GD0Game1CreateInstance* = POINTER TO GD0Game1CreateInstanceDesc;
  GD0Game1CreateInstanceDesc* = RECORD (ObjectDesc)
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
  GD0Game1CreateInstance9090sinit: BOOLEAN;
  GD0Game1CreateInstance9090sv90instance*: Object;
PROCEDURE GD0Game1CreateInstance9090sget90instance*(): Object; BEGIN GD0Game1CreateInstance9090clinit(); RETURN GD0Game1CreateInstance9090sv90instance END GD0Game1CreateInstance9090sget90instance;
PROCEDURE GD0Game1CreateInstance9090sset90instance*(v: Object): Object; BEGIN GD0Game1CreateInstance9090clinit(); GD0Game1CreateInstance9090sv90instance := v; RETURN v END GD0Game1CreateInstance9090sset90instance;
PROCEDURE GD0Game1CreateInstance9090clinit*();
BEGIN
    IF GD0Game1CreateInstance9090sinit THEN RETURN END;
    GD0Game1CreateInstance9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0Game1CreateInstance9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0Game1CreateInstance9090clinit;
PROCEDURE GD0Game1CreateInstance9090initFields*(this: GD0Game1CreateInstance);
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
END GD0Game1CreateInstance9090initFields;
PROCEDURE GD0Game1CreateInstance9090s90getInstance9009090p*(): Object;
BEGIN
    GD0Game1CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0Game1CreateInstance9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0Game1CreateInstance9090sget90instance(), GD0Game1CreateInstance9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0Game1CreateInstance(GD0Game1CreateInstance9090sget90instance());
    RETURN NIL;
END GD0Game1CreateInstance9090s90getInstance9009090p;
PROCEDURE GD0Game1CreateInstance9090init9009090p*(this: GD0Game1CreateInstance);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0Game1CreateInstance9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0Game1CreateInstance9090init9009090p;
PROCEDURE GD0Game1CreateInstance9090new9009090p*(): Object;
  VAR this: GD0Game1CreateInstance;
BEGIN
    GD0Game1CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0Game1CreateInstance9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0Game1CreateInstance9090new9009090p;
(*jparams GD0Game1CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (VAR this: GD0Game1CreateInstanceDesc) m90init9029090pOO90rV*(l90imageResources: Object; l90resources: Object);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90baseLayerScale: REAL;
    l90abToGBUtil: Object;
    l90allBinaryGameLayerManager: Object;
    l90width: INTEGER;
    l90height: INTEGER;
    l90customScale: REAL;
    l90tempX: REAL;
    l90tempY: REAL;
    l90LeftX: INTEGER;
    l90LeftY: INTEGER;
    l90Left: Object;
    l90index: INTEGER;
    l90stringBuilder: Object;
    l90LeftGDGameLayer: Object;
    l90e: Object;
    jres90N99999945: Object;
    jexc90N99999945: Object;
    jtbrk90N99999945: BOOLEAN;
    jtcont90N99999945: BOOLEAN;
  PROCEDURE jtry90N99999945();
  BEGIN
            l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := 1.0E0;
            l90baseLayerScale := l90scale;
            l90abToGBUtil := ABToGBUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90allBinaryGameLayerManager := jgetf90allBinaryGameLayerManager9090cABToGBUtil(l90abToGBUtil);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
                l90width := 128;
                l90height := 128;
                l90customScale := 1.0E0;
                l90tempX := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90tempY := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90LeftX := jr90d2i(l90tempX);
                IF jr90exc # NIL THEN RETURN END;
                l90LeftY := jr90d2i(l90tempY);
                IF jr90exc # NIL THEN RETURN END;
                IF (jgetf90objectArray9090cBasicArrayList(jgetf90LeftGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) = jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                    jm90ensureCapacity9019090hI9090cBasicArrayList(jgetf90LeftGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), 1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90Left := jcast90Left(jm90get9039090hIIT9090cGDObjectFactory(jgetf90LeftGDObjectFactory9090cGD0GDObjectsFactory(this.f90gdObjectsFactory), l90width, l90height, jgetf90LEFT90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)));
                IF jr90exc # NIL THEN RETURN END;
                jm90set9049090hTIII9090cLeft(l90Left, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), l90LeftX, l90LeftY, 604);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90customScale9090cLeft(l90Left), l90customScale);
                IF jr90exc # NIL THEN RETURN END;
                l90index := jm90size9009090h9090cBasicArrayList(jgetf90LeftGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                l90stringBuilder := StringMaker9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90LeftGDGameLayer := jm90create9069090hITOFFO9090cGDGameLayerFactory(jgetf90LeftGDGameLayerFactory9090cGD0SpecialAnimationGDResources(l90resources), 0, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90LEFT90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)), jgetf90UNDERSCORE9090cCommonSeps(CommonSeps9090s90getInstance9009090h())), l90index)), l90Left, l90scale, l90scale, GDConditionWithGroupActions9090sget90NULL90GD90CONDITION90WITH90GROUP90ACTIONS());
                IF jr90exc # NIL THEN RETURN END;
                jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90LeftGDGameLayer, l90allBinaryGameLayerManager);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90LeftGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90LeftGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90LeftGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90LeftGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hJ9090cGDGameLayer(l90LeftGDGameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                IF jr90exc # NIL THEN RETURN END;
                jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90LeftGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
            END;
  END jtry90N99999945;
BEGIN
        jtbrk90N99999945 := FALSE; jtcont90N99999945 := FALSE; jres90N99999945 := NIL;
        jtry90N99999945(); jres90N99999945 := jr90takeExc();
        IF jres90N99999945 # NIL THEN
            jexc90N99999945 := jr90excObj(jres90N99999945);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N99999945) THEN
                l90e := jexc90N99999945;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N99999945);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90init9029090pOO90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game2CreateInstance extends Object*)
TYPE
  GD0Game2CreateInstance* = POINTER TO GD0Game2CreateInstanceDesc;
  GD0Game2CreateInstanceDesc* = RECORD (ObjectDesc)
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
  GD0Game2CreateInstance9090sinit: BOOLEAN;
  GD0Game2CreateInstance9090sv90instance*: Object;
PROCEDURE GD0Game2CreateInstance9090sget90instance*(): Object; BEGIN GD0Game2CreateInstance9090clinit(); RETURN GD0Game2CreateInstance9090sv90instance END GD0Game2CreateInstance9090sget90instance;
PROCEDURE GD0Game2CreateInstance9090sset90instance*(v: Object): Object; BEGIN GD0Game2CreateInstance9090clinit(); GD0Game2CreateInstance9090sv90instance := v; RETURN v END GD0Game2CreateInstance9090sset90instance;
PROCEDURE GD0Game2CreateInstance9090clinit*();
BEGIN
    IF GD0Game2CreateInstance9090sinit THEN RETURN END;
    GD0Game2CreateInstance9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0Game2CreateInstance9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0Game2CreateInstance9090clinit;
PROCEDURE GD0Game2CreateInstance9090initFields*(this: GD0Game2CreateInstance);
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
END GD0Game2CreateInstance9090initFields;
PROCEDURE GD0Game2CreateInstance9090s90getInstance9009090p*(): Object;
BEGIN
    GD0Game2CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0Game2CreateInstance9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0Game2CreateInstance9090sget90instance(), GD0Game2CreateInstance9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0Game2CreateInstance(GD0Game2CreateInstance9090sget90instance());
    RETURN NIL;
END GD0Game2CreateInstance9090s90getInstance9009090p;
PROCEDURE GD0Game2CreateInstance9090init9009090p*(this: GD0Game2CreateInstance);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0Game2CreateInstance9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0Game2CreateInstance9090init9009090p;
PROCEDURE GD0Game2CreateInstance9090new9009090p*(): Object;
  VAR this: GD0Game2CreateInstance;
BEGIN
    GD0Game2CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0Game2CreateInstance9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0Game2CreateInstance9090new9009090p;
(*jparams GD0Game2CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (VAR this: GD0Game2CreateInstanceDesc) m90init9029090pOO90rV*(l90imageResources: Object; l90resources: Object);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90baseLayerScale: REAL;
    l90abToGBUtil: Object;
    l90allBinaryGameLayerManager: Object;
    l90width: INTEGER;
    l90height: INTEGER;
    l90customScale: REAL;
    l90tempX: REAL;
    l90tempY: REAL;
    l90RightX: INTEGER;
    l90RightY: INTEGER;
    l90Right: Object;
    l90index: INTEGER;
    l90stringBuilder: Object;
    l90RightGDGameLayer: Object;
    l90e: Object;
    jres90N99999945: Object;
    jexc90N99999945: Object;
    jtbrk90N99999945: BOOLEAN;
    jtcont90N99999945: BOOLEAN;
  PROCEDURE jtry90N99999945();
  BEGIN
            l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := 1.0E0;
            l90baseLayerScale := l90scale;
            l90abToGBUtil := ABToGBUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90allBinaryGameLayerManager := jgetf90allBinaryGameLayerManager9090cABToGBUtil(l90abToGBUtil);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
                l90width := 128;
                l90height := 128;
                l90customScale := 1.0E0;
                l90tempX := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90tempY := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90RightX := jr90d2i(l90tempX);
                IF jr90exc # NIL THEN RETURN END;
                l90RightY := jr90d2i(l90tempY);
                IF jr90exc # NIL THEN RETURN END;
                IF (jgetf90objectArray9090cBasicArrayList(jgetf90RightGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) = jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                    jm90ensureCapacity9019090hI9090cBasicArrayList(jgetf90RightGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), 1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90Right := jcast90Right(jm90get9039090hIIT9090cGDObjectFactory(jgetf90RightGDObjectFactory9090cGD0GDObjectsFactory(this.f90gdObjectsFactory), l90width, l90height, jgetf90RIGHT90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)));
                IF jr90exc # NIL THEN RETURN END;
                jm90set9049090hTIII9090cRight(l90Right, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), l90RightX, l90RightY, 604);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90customScale9090cRight(l90Right), l90customScale);
                IF jr90exc # NIL THEN RETURN END;
                l90index := jm90size9009090h9090cBasicArrayList(jgetf90RightGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                l90stringBuilder := StringMaker9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90RightGDGameLayer := jm90create9069090hITOFFO9090cGDGameLayerFactory(jgetf90RightGDGameLayerFactory9090cGD0SpecialAnimationGDResources(l90resources), 0, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90RIGHT90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)), jgetf90UNDERSCORE9090cCommonSeps(CommonSeps9090s90getInstance9009090h())), l90index)), l90Right, l90scale, l90scale, GDConditionWithGroupActions9090sget90NULL90GD90CONDITION90WITH90GROUP90ACTIONS());
                IF jr90exc # NIL THEN RETURN END;
                jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90RightGDGameLayer, l90allBinaryGameLayerManager);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90RightGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90RightGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90RightGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90RightGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hJ9090cGDGameLayer(l90RightGDGameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                IF jr90exc # NIL THEN RETURN END;
                jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90RightGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
            END;
  END jtry90N99999945;
BEGIN
        jtbrk90N99999945 := FALSE; jtcont90N99999945 := FALSE; jres90N99999945 := NIL;
        jtry90N99999945(); jres90N99999945 := jr90takeExc();
        IF jres90N99999945 # NIL THEN
            jexc90N99999945 := jr90excObj(jres90N99999945);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N99999945) THEN
                l90e := jexc90N99999945;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N99999945);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90init9029090pOO90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game3CreateInstance extends Object*)
TYPE
  GD0Game3CreateInstance* = POINTER TO GD0Game3CreateInstanceDesc;
  GD0Game3CreateInstanceDesc* = RECORD (ObjectDesc)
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
  GD0Game3CreateInstance9090sinit: BOOLEAN;
  GD0Game3CreateInstance9090sv90instance*: Object;
PROCEDURE GD0Game3CreateInstance9090sget90instance*(): Object; BEGIN GD0Game3CreateInstance9090clinit(); RETURN GD0Game3CreateInstance9090sv90instance END GD0Game3CreateInstance9090sget90instance;
PROCEDURE GD0Game3CreateInstance9090sset90instance*(v: Object): Object; BEGIN GD0Game3CreateInstance9090clinit(); GD0Game3CreateInstance9090sv90instance := v; RETURN v END GD0Game3CreateInstance9090sset90instance;
PROCEDURE GD0Game3CreateInstance9090clinit*();
BEGIN
    IF GD0Game3CreateInstance9090sinit THEN RETURN END;
    GD0Game3CreateInstance9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0Game3CreateInstance9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0Game3CreateInstance9090clinit;
PROCEDURE GD0Game3CreateInstance9090initFields*(this: GD0Game3CreateInstance);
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
END GD0Game3CreateInstance9090initFields;
PROCEDURE GD0Game3CreateInstance9090s90getInstance9009090p*(): Object;
BEGIN
    GD0Game3CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0Game3CreateInstance9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0Game3CreateInstance9090sget90instance(), GD0Game3CreateInstance9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0Game3CreateInstance(GD0Game3CreateInstance9090sget90instance());
    RETURN NIL;
END GD0Game3CreateInstance9090s90getInstance9009090p;
PROCEDURE GD0Game3CreateInstance9090init9009090p*(this: GD0Game3CreateInstance);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0Game3CreateInstance9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0Game3CreateInstance9090init9009090p;
PROCEDURE GD0Game3CreateInstance9090new9009090p*(): Object;
  VAR this: GD0Game3CreateInstance;
BEGIN
    GD0Game3CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0Game3CreateInstance9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0Game3CreateInstance9090new9009090p;
(*jparams GD0Game3CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (VAR this: GD0Game3CreateInstanceDesc) m90init9029090pOO90rV*(l90imageResources: Object; l90resources: Object);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90baseLayerScale: REAL;
    l90abToGBUtil: Object;
    l90allBinaryGameLayerManager: Object;
    l90width: INTEGER;
    l90height: INTEGER;
    l90customScale: REAL;
    l90tempX: REAL;
    l90tempY: REAL;
    l90FireX: INTEGER;
    l90FireY: INTEGER;
    l90Fire: Object;
    l90index: INTEGER;
    l90stringBuilder: Object;
    l90FireGDGameLayer: Object;
    l90e: Object;
    jres90N99999945: Object;
    jexc90N99999945: Object;
    jtbrk90N99999945: BOOLEAN;
    jtcont90N99999945: BOOLEAN;
  PROCEDURE jtry90N99999945();
  BEGIN
            l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := 1.0E0;
            l90baseLayerScale := l90scale;
            l90abToGBUtil := ABToGBUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90allBinaryGameLayerManager := jgetf90allBinaryGameLayerManager9090cABToGBUtil(l90abToGBUtil);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
                l90width := 128;
                l90height := 128;
                l90customScale := 1.0E0;
                l90tempX := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90tempY := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90FireX := jr90d2i(l90tempX);
                IF jr90exc # NIL THEN RETURN END;
                l90FireY := jr90d2i(l90tempY);
                IF jr90exc # NIL THEN RETURN END;
                IF (jgetf90objectArray9090cBasicArrayList(jgetf90FireGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) = jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                    jm90ensureCapacity9019090hI9090cBasicArrayList(jgetf90FireGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), 1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90Fire := jcast90Fire(jm90get9039090hIIT9090cGDObjectFactory(jgetf90FireGDObjectFactory9090cGD0GDObjectsFactory(this.f90gdObjectsFactory), l90width, l90height, jgetf90FIRE90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)));
                IF jr90exc # NIL THEN RETURN END;
                jm90set9049090hTIII9090cFire(l90Fire, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), l90FireX, l90FireY, 604);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90customScale9090cFire(l90Fire), l90customScale);
                IF jr90exc # NIL THEN RETURN END;
                l90index := jm90size9009090h9090cBasicArrayList(jgetf90FireGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                l90stringBuilder := StringMaker9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90FireGDGameLayer := jm90create9069090hITOFFO9090cGDGameLayerFactory(jgetf90FireGDGameLayerFactory9090cGD0SpecialAnimationGDResources(l90resources), 0, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90FIRE90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)), jgetf90UNDERSCORE9090cCommonSeps(CommonSeps9090s90getInstance9009090h())), l90index)), l90Fire, l90scale, l90scale, GDConditionWithGroupActions9090sget90NULL90GD90CONDITION90WITH90GROUP90ACTIONS());
                IF jr90exc # NIL THEN RETURN END;
                jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90FireGDGameLayer, l90allBinaryGameLayerManager);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90FireGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90FireGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90FireGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90FireGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hJ9090cGDGameLayer(l90FireGDGameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                IF jr90exc # NIL THEN RETURN END;
                jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90FireGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
            END;
  END jtry90N99999945;
BEGIN
        jtbrk90N99999945 := FALSE; jtcont90N99999945 := FALSE; jres90N99999945 := NIL;
        jtry90N99999945(); jres90N99999945 := jr90takeExc();
        IF jres90N99999945 # NIL THEN
            jexc90N99999945 := jr90excObj(jres90N99999945);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N99999945) THEN
                l90e := jexc90N99999945;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N99999945);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90init9029090pOO90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game4CreateInstance extends Object*)
TYPE
  GD0Game4CreateInstance* = POINTER TO GD0Game4CreateInstanceDesc;
  GD0Game4CreateInstanceDesc* = RECORD (ObjectDesc)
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
  GD0Game4CreateInstance9090sinit: BOOLEAN;
  GD0Game4CreateInstance9090sv90instance*: Object;
PROCEDURE GD0Game4CreateInstance9090sget90instance*(): Object; BEGIN GD0Game4CreateInstance9090clinit(); RETURN GD0Game4CreateInstance9090sv90instance END GD0Game4CreateInstance9090sget90instance;
PROCEDURE GD0Game4CreateInstance9090sset90instance*(v: Object): Object; BEGIN GD0Game4CreateInstance9090clinit(); GD0Game4CreateInstance9090sv90instance := v; RETURN v END GD0Game4CreateInstance9090sset90instance;
PROCEDURE GD0Game4CreateInstance9090clinit*();
BEGIN
    IF GD0Game4CreateInstance9090sinit THEN RETURN END;
    GD0Game4CreateInstance9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0Game4CreateInstance9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0Game4CreateInstance9090clinit;
PROCEDURE GD0Game4CreateInstance9090initFields*(this: GD0Game4CreateInstance);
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
END GD0Game4CreateInstance9090initFields;
PROCEDURE GD0Game4CreateInstance9090s90getInstance9009090p*(): Object;
BEGIN
    GD0Game4CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0Game4CreateInstance9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0Game4CreateInstance9090sget90instance(), GD0Game4CreateInstance9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0Game4CreateInstance(GD0Game4CreateInstance9090sget90instance());
    RETURN NIL;
END GD0Game4CreateInstance9090s90getInstance9009090p;
PROCEDURE GD0Game4CreateInstance9090init9009090p*(this: GD0Game4CreateInstance);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0Game4CreateInstance9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0Game4CreateInstance9090init9009090p;
PROCEDURE GD0Game4CreateInstance9090new9009090p*(): Object;
  VAR this: GD0Game4CreateInstance;
BEGIN
    GD0Game4CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0Game4CreateInstance9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0Game4CreateInstance9090new9009090p;
(*jparams GD0Game4CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (VAR this: GD0Game4CreateInstanceDesc) m90init9029090pOO90rV*(l90imageResources: Object; l90resources: Object);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90baseLayerScale: REAL;
    l90abToGBUtil: Object;
    l90allBinaryGameLayerManager: Object;
    l90width: INTEGER;
    l90height: INTEGER;
    l90customScale: REAL;
    l90tempX: REAL;
    l90tempY: REAL;
    l90CountX: INTEGER;
    l90CountY: INTEGER;
    l90Count: Object;
    l90index: INTEGER;
    l90stringBuilder: Object;
    l90CountGDGameLayer: Object;
    l90e: Object;
    jres90N99999922: Object;
    jexc90N99999922: Object;
    jtbrk90N99999922: BOOLEAN;
    jtcont90N99999922: BOOLEAN;
  PROCEDURE jtry90N99999922();
  BEGIN
            l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := 1.0E0;
            l90baseLayerScale := l90scale;
            l90abToGBUtil := ABToGBUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90allBinaryGameLayerManager := jgetf90allBinaryGameLayerManager9090cABToGBUtil(l90abToGBUtil);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
                l90width := jm90getWidth9009090h9090cRectangle(jgetf90CountRectangle9090cGD0SpecialAnimationImageResources(l90imageResources));
                IF jr90exc # NIL THEN RETURN END;
                l90height := jm90getHeight9009090h9090cRectangle(jgetf90CountRectangle9090cGD0SpecialAnimationImageResources(l90imageResources));
                IF jr90exc # NIL THEN RETURN END;
                l90customScale := 1.0E0;
                l90tempX := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90tempY := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90CountX := jr90d2i(l90tempX);
                IF jr90exc # NIL THEN RETURN END;
                l90CountY := jr90d2i(l90tempY);
                IF jr90exc # NIL THEN RETURN END;
                IF (jgetf90objectArray9090cBasicArrayList(jgetf90CountGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) = jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                    jm90ensureCapacity9019090hI9090cBasicArrayList(jgetf90CountGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), 1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90Count := jcast90Count(jm90get9039090hIIT9090cGDObjectFactory(jgetf90CountGDObjectFactory9090cGD0GDObjectsFactory(this.f90gdObjectsFactory), l90width, l90height, jgetf90COUNT90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)));
                IF jr90exc # NIL THEN RETURN END;
                jm90set9049090hTIII9090cCount(l90Count, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), l90CountX, l90CountY, 202);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90customScale9090cCount(l90Count), l90customScale);
                IF jr90exc # NIL THEN RETURN END;
                l90index := jm90size9009090h9090cBasicArrayList(jgetf90CountGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                l90stringBuilder := StringMaker9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90CountGDGameLayer := jm90create9069090hITOFFO9090cGDGameLayerFactory(jgetf90CountGDGameLayerFactory9090cGD0SpecialAnimationGDResources(l90resources), 0, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90COUNT90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)), jgetf90UNDERSCORE9090cCommonSeps(CommonSeps9090s90getInstance9009090h())), l90index)), l90Count, l90scale, l90scale, GDConditionWithGroupActions9090sget90NULL90GD90CONDITION90WITH90GROUP90ACTIONS());
                IF jr90exc # NIL THEN RETURN END;
                jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90CountGDGameLayer, l90allBinaryGameLayerManager);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90CountGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90CountGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90CountGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90CountGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hJ9090cGDGameLayer(l90CountGDGameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                IF jr90exc # NIL THEN RETURN END;
                jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90CountGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
            END;
  END jtry90N99999922;
BEGIN
        jtbrk90N99999922 := FALSE; jtcont90N99999922 := FALSE; jres90N99999922 := NIL;
        jtry90N99999922(); jres90N99999922 := jr90takeExc();
        IF jres90N99999922 # NIL THEN
            jexc90N99999922 := jr90excObj(jres90N99999922);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N99999922) THEN
                l90e := jexc90N99999922;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N99999922);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90init9029090pOO90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game5CreateInstance extends Object*)
TYPE
  GD0Game5CreateInstance* = POINTER TO GD0Game5CreateInstanceDesc;
  GD0Game5CreateInstanceDesc* = RECORD (ObjectDesc)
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
  GD0Game5CreateInstance9090sinit: BOOLEAN;
  GD0Game5CreateInstance9090sv90instance*: Object;
PROCEDURE GD0Game5CreateInstance9090sget90instance*(): Object; BEGIN GD0Game5CreateInstance9090clinit(); RETURN GD0Game5CreateInstance9090sv90instance END GD0Game5CreateInstance9090sget90instance;
PROCEDURE GD0Game5CreateInstance9090sset90instance*(v: Object): Object; BEGIN GD0Game5CreateInstance9090clinit(); GD0Game5CreateInstance9090sv90instance := v; RETURN v END GD0Game5CreateInstance9090sset90instance;
PROCEDURE GD0Game5CreateInstance9090clinit*();
BEGIN
    IF GD0Game5CreateInstance9090sinit THEN RETURN END;
    GD0Game5CreateInstance9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0Game5CreateInstance9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0Game5CreateInstance9090clinit;
PROCEDURE GD0Game5CreateInstance9090initFields*(this: GD0Game5CreateInstance);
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
END GD0Game5CreateInstance9090initFields;
PROCEDURE GD0Game5CreateInstance9090s90getInstance9009090p*(): Object;
BEGIN
    GD0Game5CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0Game5CreateInstance9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0Game5CreateInstance9090sget90instance(), GD0Game5CreateInstance9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0Game5CreateInstance(GD0Game5CreateInstance9090sget90instance());
    RETURN NIL;
END GD0Game5CreateInstance9090s90getInstance9009090p;
PROCEDURE GD0Game5CreateInstance9090init9009090p*(this: GD0Game5CreateInstance);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0Game5CreateInstance9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0Game5CreateInstance9090init9009090p;
PROCEDURE GD0Game5CreateInstance9090new9009090p*(): Object;
  VAR this: GD0Game5CreateInstance;
BEGIN
    GD0Game5CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0Game5CreateInstance9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0Game5CreateInstance9090new9009090p;
(*jparams GD0Game5CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (VAR this: GD0Game5CreateInstanceDesc) m90init9029090pOO90rV*(l90imageResources: Object; l90resources: Object);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90baseLayerScale: REAL;
    l90abToGBUtil: Object;
    l90allBinaryGameLayerManager: Object;
    l90width: INTEGER;
    l90height: INTEGER;
    l90customScale: REAL;
    l90tempX: REAL;
    l90tempY: REAL;
    l90ScoreNUMX: INTEGER;
    l90ScoreNUMY: INTEGER;
    l90ScoreNUM: Object;
    l90index: INTEGER;
    l90stringBuilder: Object;
    l90ScoreNUMGDGameLayer: Object;
    l90e: Object;
    jres90N99999922: Object;
    jexc90N99999922: Object;
    jtbrk90N99999922: BOOLEAN;
    jtcont90N99999922: BOOLEAN;
  PROCEDURE jtry90N99999922();
  BEGIN
            l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := 1.0E0;
            l90baseLayerScale := l90scale;
            l90abToGBUtil := ABToGBUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90allBinaryGameLayerManager := jgetf90allBinaryGameLayerManager9090cABToGBUtil(l90abToGBUtil);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
                l90width := 89;
                l90height := 20;
                l90customScale := 1.0E0;
                l90tempX := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90tempY := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90ScoreNUMX := jr90d2i(l90tempX);
                IF jr90exc # NIL THEN RETURN END;
                l90ScoreNUMY := jr90d2i(l90tempY);
                IF jr90exc # NIL THEN RETURN END;
                IF (jgetf90objectArray9090cBasicArrayList(jgetf90ScoreNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) = jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                    jm90ensureCapacity9019090hI9090cBasicArrayList(jgetf90ScoreNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), 1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90ScoreNUM := jcast90ScoreNUM(jm90get9039090hIIT9090cGDObjectFactory(jgetf90ScoreNUMGDObjectFactory9090cGD0GDObjectsFactory(this.f90gdObjectsFactory), l90width, l90height, jgetf90SCORENUM90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)));
                IF jr90exc # NIL THEN RETURN END;
                jm90set9049090hTIII9090cScoreNUM(l90ScoreNUM, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), l90ScoreNUMX, l90ScoreNUMY, 202);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90customScale9090cScoreNUM(l90ScoreNUM), l90customScale);
                IF jr90exc # NIL THEN RETURN END;
                l90index := jm90size9009090h9090cBasicArrayList(jgetf90ScoreNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                l90stringBuilder := StringMaker9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90ScoreNUMGDGameLayer := jm90create9069090hITOFFO9090cGDGameLayerFactory(jgetf90ScoreNUMGDGameLayerFactory9090cGD0SpecialAnimationGDResources(l90resources), 0, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90SCORENUM90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)), jgetf90UNDERSCORE9090cCommonSeps(CommonSeps9090s90getInstance9009090h())), l90index)), l90ScoreNUM, l90scale, l90scale, GDConditionWithGroupActions9090sget90NULL90GD90CONDITION90WITH90GROUP90ACTIONS());
                IF jr90exc # NIL THEN RETURN END;
                jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90ScoreNUMGDGameLayer, l90allBinaryGameLayerManager);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90ScoreNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90ScoreNUMGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90ScoreNUMGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90ScoreNUMGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hJ9090cGDGameLayer(l90ScoreNUMGDGameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                IF jr90exc # NIL THEN RETURN END;
                jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90ScoreNUMGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
            END;
  END jtry90N99999922;
BEGIN
        jtbrk90N99999922 := FALSE; jtcont90N99999922 := FALSE; jres90N99999922 := NIL;
        jtry90N99999922(); jres90N99999922 := jr90takeExc();
        IF jres90N99999922 # NIL THEN
            jexc90N99999922 := jr90excObj(jres90N99999922);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N99999922) THEN
                l90e := jexc90N99999922;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N99999922);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90init9029090pOO90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game6CreateInstance extends Object*)
TYPE
  GD0Game6CreateInstance* = POINTER TO GD0Game6CreateInstanceDesc;
  GD0Game6CreateInstanceDesc* = RECORD (ObjectDesc)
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
  GD0Game6CreateInstance9090sinit: BOOLEAN;
  GD0Game6CreateInstance9090sv90instance*: Object;
PROCEDURE GD0Game6CreateInstance9090sget90instance*(): Object; BEGIN GD0Game6CreateInstance9090clinit(); RETURN GD0Game6CreateInstance9090sv90instance END GD0Game6CreateInstance9090sget90instance;
PROCEDURE GD0Game6CreateInstance9090sset90instance*(v: Object): Object; BEGIN GD0Game6CreateInstance9090clinit(); GD0Game6CreateInstance9090sv90instance := v; RETURN v END GD0Game6CreateInstance9090sset90instance;
PROCEDURE GD0Game6CreateInstance9090clinit*();
BEGIN
    IF GD0Game6CreateInstance9090sinit THEN RETURN END;
    GD0Game6CreateInstance9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0Game6CreateInstance9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0Game6CreateInstance9090clinit;
PROCEDURE GD0Game6CreateInstance9090initFields*(this: GD0Game6CreateInstance);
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
END GD0Game6CreateInstance9090initFields;
PROCEDURE GD0Game6CreateInstance9090s90getInstance9009090p*(): Object;
BEGIN
    GD0Game6CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0Game6CreateInstance9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0Game6CreateInstance9090sget90instance(), GD0Game6CreateInstance9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0Game6CreateInstance(GD0Game6CreateInstance9090sget90instance());
    RETURN NIL;
END GD0Game6CreateInstance9090s90getInstance9009090p;
PROCEDURE GD0Game6CreateInstance9090init9009090p*(this: GD0Game6CreateInstance);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0Game6CreateInstance9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0Game6CreateInstance9090init9009090p;
PROCEDURE GD0Game6CreateInstance9090new9009090p*(): Object;
  VAR this: GD0Game6CreateInstance;
BEGIN
    GD0Game6CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0Game6CreateInstance9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0Game6CreateInstance9090new9009090p;
(*jparams GD0Game6CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (VAR this: GD0Game6CreateInstanceDesc) m90init9029090pOO90rV*(l90imageResources: Object; l90resources: Object);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90baseLayerScale: REAL;
    l90abToGBUtil: Object;
    l90allBinaryGameLayerManager: Object;
    l90width: INTEGER;
    l90height: INTEGER;
    l90customScale: REAL;
    l90tempX: REAL;
    l90tempY: REAL;
    l90ScoreTEXTX: INTEGER;
    l90ScoreTEXTY: INTEGER;
    l90ScoreTEXT: Object;
    l90index: INTEGER;
    l90stringBuilder: Object;
    l90ScoreTEXTGDGameLayer: Object;
    l90e: Object;
    jres90N99999922: Object;
    jexc90N99999922: Object;
    jtbrk90N99999922: BOOLEAN;
    jtcont90N99999922: BOOLEAN;
  PROCEDURE jtry90N99999922();
  BEGIN
            l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := 1.0E0;
            l90baseLayerScale := l90scale;
            l90abToGBUtil := ABToGBUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90allBinaryGameLayerManager := jgetf90allBinaryGameLayerManager9090cABToGBUtil(l90abToGBUtil);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
                l90width := jm90getWidth9009090h9090cRectangle(jgetf90ScoreTEXTRectangle9090cGD0SpecialAnimationImageResources(l90imageResources));
                IF jr90exc # NIL THEN RETURN END;
                l90height := jm90getHeight9009090h9090cRectangle(jgetf90ScoreTEXTRectangle9090cGD0SpecialAnimationImageResources(l90imageResources));
                IF jr90exc # NIL THEN RETURN END;
                l90customScale := 1.0E0;
                l90tempX := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90tempY := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90ScoreTEXTX := jr90d2i(l90tempX);
                IF jr90exc # NIL THEN RETURN END;
                l90ScoreTEXTY := jr90d2i(l90tempY);
                IF jr90exc # NIL THEN RETURN END;
                IF (jgetf90objectArray9090cBasicArrayList(jgetf90ScoreTEXTGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) = jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                    jm90ensureCapacity9019090hI9090cBasicArrayList(jgetf90ScoreTEXTGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), 1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90ScoreTEXT := jcast90ScoreTEXT(jm90get9039090hIIT9090cGDObjectFactory(jgetf90ScoreTEXTGDObjectFactory9090cGD0GDObjectsFactory(this.f90gdObjectsFactory), l90width, l90height, jgetf90SCORETEXT90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)));
                IF jr90exc # NIL THEN RETURN END;
                jm90set9049090hTIII9090cScoreTEXT(l90ScoreTEXT, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), l90ScoreTEXTX, l90ScoreTEXTY, 202);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90customScale9090cScoreTEXT(l90ScoreTEXT), l90customScale);
                IF jr90exc # NIL THEN RETURN END;
                l90index := jm90size9009090h9090cBasicArrayList(jgetf90ScoreTEXTGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                l90stringBuilder := StringMaker9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90ScoreTEXTGDGameLayer := jm90create9069090hITOFFO9090cGDGameLayerFactory(jgetf90ScoreTEXTGDGameLayerFactory9090cGD0SpecialAnimationGDResources(l90resources), 0, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90SCORETEXT90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)), jgetf90UNDERSCORE9090cCommonSeps(CommonSeps9090s90getInstance9009090h())), l90index)), l90ScoreTEXT, l90scale, l90scale, GDConditionWithGroupActions9090sget90NULL90GD90CONDITION90WITH90GROUP90ACTIONS());
                IF jr90exc # NIL THEN RETURN END;
                jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90ScoreTEXTGDGameLayer, l90allBinaryGameLayerManager);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90ScoreTEXTGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90ScoreTEXTGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90ScoreTEXTGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90ScoreTEXTGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hJ9090cGDGameLayer(l90ScoreTEXTGDGameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                IF jr90exc # NIL THEN RETURN END;
                jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90ScoreTEXTGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
            END;
  END jtry90N99999922;
BEGIN
        jtbrk90N99999922 := FALSE; jtcont90N99999922 := FALSE; jres90N99999922 := NIL;
        jtry90N99999922(); jres90N99999922 := jr90takeExc();
        IF jres90N99999922 # NIL THEN
            jexc90N99999922 := jr90excObj(jres90N99999922);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N99999922) THEN
                l90e := jexc90N99999922;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N99999922);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90init9029090pOO90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game7CreateInstance extends Object*)
TYPE
  GD0Game7CreateInstance* = POINTER TO GD0Game7CreateInstanceDesc;
  GD0Game7CreateInstanceDesc* = RECORD (ObjectDesc)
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
  GD0Game7CreateInstance9090sinit: BOOLEAN;
  GD0Game7CreateInstance9090sv90instance*: Object;
PROCEDURE GD0Game7CreateInstance9090sget90instance*(): Object; BEGIN GD0Game7CreateInstance9090clinit(); RETURN GD0Game7CreateInstance9090sv90instance END GD0Game7CreateInstance9090sget90instance;
PROCEDURE GD0Game7CreateInstance9090sset90instance*(v: Object): Object; BEGIN GD0Game7CreateInstance9090clinit(); GD0Game7CreateInstance9090sv90instance := v; RETURN v END GD0Game7CreateInstance9090sset90instance;
PROCEDURE GD0Game7CreateInstance9090clinit*();
BEGIN
    IF GD0Game7CreateInstance9090sinit THEN RETURN END;
    GD0Game7CreateInstance9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0Game7CreateInstance9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0Game7CreateInstance9090clinit;
PROCEDURE GD0Game7CreateInstance9090initFields*(this: GD0Game7CreateInstance);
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
END GD0Game7CreateInstance9090initFields;
PROCEDURE GD0Game7CreateInstance9090s90getInstance9009090p*(): Object;
BEGIN
    GD0Game7CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0Game7CreateInstance9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0Game7CreateInstance9090sget90instance(), GD0Game7CreateInstance9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0Game7CreateInstance(GD0Game7CreateInstance9090sget90instance());
    RETURN NIL;
END GD0Game7CreateInstance9090s90getInstance9009090p;
PROCEDURE GD0Game7CreateInstance9090init9009090p*(this: GD0Game7CreateInstance);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0Game7CreateInstance9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0Game7CreateInstance9090init9009090p;
PROCEDURE GD0Game7CreateInstance9090new9009090p*(): Object;
  VAR this: GD0Game7CreateInstance;
BEGIN
    GD0Game7CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0Game7CreateInstance9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0Game7CreateInstance9090new9009090p;
(*jparams GD0Game7CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (VAR this: GD0Game7CreateInstanceDesc) m90init9029090pOO90rV*(l90imageResources: Object; l90resources: Object);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90baseLayerScale: REAL;
    l90abToGBUtil: Object;
    l90allBinaryGameLayerManager: Object;
    l90width: INTEGER;
    l90height: INTEGER;
    l90customScale: REAL;
    l90tempX: REAL;
    l90tempY: REAL;
    l90BombTextNUMX: INTEGER;
    l90BombTextNUMY: INTEGER;
    l90BombTextNUM: Object;
    l90index: INTEGER;
    l90stringBuilder: Object;
    l90BombTextNUMGDGameLayer: Object;
    l90e: Object;
    jres90N99999922: Object;
    jexc90N99999922: Object;
    jtbrk90N99999922: BOOLEAN;
    jtcont90N99999922: BOOLEAN;
  PROCEDURE jtry90N99999922();
  BEGIN
            l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := 1.0E0;
            l90baseLayerScale := l90scale;
            l90abToGBUtil := ABToGBUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90allBinaryGameLayerManager := jgetf90allBinaryGameLayerManager9090cABToGBUtil(l90abToGBUtil);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
                l90width := jm90getWidth9009090h9090cRectangle(jgetf90BombTextNUMRectangle9090cGD0SpecialAnimationImageResources(l90imageResources));
                IF jr90exc # NIL THEN RETURN END;
                l90height := jm90getHeight9009090h9090cRectangle(jgetf90BombTextNUMRectangle9090cGD0SpecialAnimationImageResources(l90imageResources));
                IF jr90exc # NIL THEN RETURN END;
                l90customScale := 1.0E0;
                l90tempX := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90tempY := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90BombTextNUMX := jr90d2i(l90tempX);
                IF jr90exc # NIL THEN RETURN END;
                l90BombTextNUMY := jr90d2i(l90tempY);
                IF jr90exc # NIL THEN RETURN END;
                IF (jgetf90objectArray9090cBasicArrayList(jgetf90BombTextNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) = jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                    jm90ensureCapacity9019090hI9090cBasicArrayList(jgetf90BombTextNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), 1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90BombTextNUM := jcast90BombTextNUM(jm90get9039090hIIT9090cGDObjectFactory(jgetf90BombTextNUMGDObjectFactory9090cGD0GDObjectsFactory(this.f90gdObjectsFactory), l90width, l90height, jgetf90BOMBTEXTNUM90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)));
                IF jr90exc # NIL THEN RETURN END;
                jm90set9049090hTIII9090cBombTextNUM(l90BombTextNUM, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), l90BombTextNUMX, l90BombTextNUMY, 202);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90customScale9090cBombTextNUM(l90BombTextNUM), l90customScale);
                IF jr90exc # NIL THEN RETURN END;
                l90index := jm90size9009090h9090cBasicArrayList(jgetf90BombTextNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                l90stringBuilder := StringMaker9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90BombTextNUMGDGameLayer := jm90create9069090hITOFFO9090cGDGameLayerFactory(jgetf90BombTextNUMGDGameLayerFactory9090cGD0SpecialAnimationGDResources(l90resources), 0, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90BOMBTEXTNUM90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)), jgetf90UNDERSCORE9090cCommonSeps(CommonSeps9090s90getInstance9009090h())), l90index)), l90BombTextNUM, l90scale, l90scale, GDConditionWithGroupActions9090sget90NULL90GD90CONDITION90WITH90GROUP90ACTIONS());
                IF jr90exc # NIL THEN RETURN END;
                jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90BombTextNUMGDGameLayer, l90allBinaryGameLayerManager);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90BombTextNUMGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90BombTextNUMGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90BombTextNUMGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90BombTextNUMGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hJ9090cGDGameLayer(l90BombTextNUMGDGameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                IF jr90exc # NIL THEN RETURN END;
                jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90BombTextNUMGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
            END;
  END jtry90N99999922;
BEGIN
        jtbrk90N99999922 := FALSE; jtcont90N99999922 := FALSE; jres90N99999922 := NIL;
        jtry90N99999922(); jres90N99999922 := jr90takeExc();
        IF jres90N99999922 # NIL THEN
            jexc90N99999922 := jr90excObj(jres90N99999922);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N99999922) THEN
                l90e := jexc90N99999922;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N99999922);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90init9029090pOO90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game8CreateInstance extends Object*)
TYPE
  GD0Game8CreateInstance* = POINTER TO GD0Game8CreateInstanceDesc;
  GD0Game8CreateInstanceDesc* = RECORD (ObjectDesc)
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
  GD0Game8CreateInstance9090sinit: BOOLEAN;
  GD0Game8CreateInstance9090sv90instance*: Object;
PROCEDURE GD0Game8CreateInstance9090sget90instance*(): Object; BEGIN GD0Game8CreateInstance9090clinit(); RETURN GD0Game8CreateInstance9090sv90instance END GD0Game8CreateInstance9090sget90instance;
PROCEDURE GD0Game8CreateInstance9090sset90instance*(v: Object): Object; BEGIN GD0Game8CreateInstance9090clinit(); GD0Game8CreateInstance9090sv90instance := v; RETURN v END GD0Game8CreateInstance9090sset90instance;
PROCEDURE GD0Game8CreateInstance9090clinit*();
BEGIN
    IF GD0Game8CreateInstance9090sinit THEN RETURN END;
    GD0Game8CreateInstance9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0Game8CreateInstance9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0Game8CreateInstance9090clinit;
PROCEDURE GD0Game8CreateInstance9090initFields*(this: GD0Game8CreateInstance);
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
END GD0Game8CreateInstance9090initFields;
PROCEDURE GD0Game8CreateInstance9090s90getInstance9009090p*(): Object;
BEGIN
    GD0Game8CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0Game8CreateInstance9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0Game8CreateInstance9090sget90instance(), GD0Game8CreateInstance9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0Game8CreateInstance(GD0Game8CreateInstance9090sget90instance());
    RETURN NIL;
END GD0Game8CreateInstance9090s90getInstance9009090p;
PROCEDURE GD0Game8CreateInstance9090init9009090p*(this: GD0Game8CreateInstance);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0Game8CreateInstance9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0Game8CreateInstance9090init9009090p;
PROCEDURE GD0Game8CreateInstance9090new9009090p*(): Object;
  VAR this: GD0Game8CreateInstance;
BEGIN
    GD0Game8CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0Game8CreateInstance9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0Game8CreateInstance9090new9009090p;
(*jparams GD0Game8CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (VAR this: GD0Game8CreateInstanceDesc) m90init9029090pOO90rV*(l90imageResources: Object; l90resources: Object);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90baseLayerScale: REAL;
    l90abToGBUtil: Object;
    l90allBinaryGameLayerManager: Object;
    l90width: INTEGER;
    l90height: INTEGER;
    l90customScale: REAL;
    l90tempX: REAL;
    l90tempY: REAL;
    l90BackgroundX: INTEGER;
    l90BackgroundY: INTEGER;
    l90Background: Object;
    l90index: INTEGER;
    l90stringBuilder: Object;
    l90BackgroundGDGameLayer: Object;
    l90e: Object;
    jres90N99999945: Object;
    jexc90N99999945: Object;
    jtbrk90N99999945: BOOLEAN;
    jtcont90N99999945: BOOLEAN;
  PROCEDURE jtry90N99999945();
  BEGIN
            l90scale := jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := 1.0E0;
            l90baseLayerScale := l90scale;
            l90abToGBUtil := ABToGBUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90allBinaryGameLayerManager := jgetf90allBinaryGameLayerManager9090cABToGBUtil(l90abToGBUtil);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
                l90width := 1000;
                l90height := 600;
                l90customScale := 1.0E0;
                l90tempX := (jr90d2f(jr90d(jr90d2f((-35)))) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90tempY := (jr90d2f(jr90d(jr90d2f((-32)))) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90BackgroundX := jr90d2i(l90tempX);
                IF jr90exc # NIL THEN RETURN END;
                l90BackgroundY := jr90d2i(l90tempY);
                IF jr90exc # NIL THEN RETURN END;
                IF (jgetf90objectArray9090cBasicArrayList(jgetf90BackgroundGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) = jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                    jm90ensureCapacity9019090hI9090cBasicArrayList(jgetf90BackgroundGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), 1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90Background := jcast90GD0GDObjectsFactory90Background(jm90get9039090hIIT9090cGDObjectFactory(jgetf90BackgroundGDObjectFactory9090cGD0GDObjectsFactory(this.f90gdObjectsFactory), l90width, l90height, jgetf90BACKGROUND90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)));
                IF jr90exc # NIL THEN RETURN END;
                jm90set9049090hTIII9090cGD0GDObjectsFactory90Background(l90Background, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), l90BackgroundX, l90BackgroundY, 0);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90customScale9090cGD0GDObjectsFactory90Background(l90Background), l90customScale);
                IF jr90exc # NIL THEN RETURN END;
                l90index := jm90size9009090h9090cBasicArrayList(jgetf90BackgroundGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                l90stringBuilder := StringMaker9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90BackgroundGDGameLayer := jm90create9069090hITOFFO9090cGDGameLayerFactory(jgetf90BackgroundGDGameLayerFactory9090cGD0SpecialAnimationGDResources(l90resources), 0, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90BACKGROUND90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)), jgetf90UNDERSCORE9090cCommonSeps(CommonSeps9090s90getInstance9009090h())), l90index)), l90Background, l90scale, l90scale, GDConditionWithGroupActions9090sget90NULL90GD90CONDITION90WITH90GROUP90ACTIONS());
                IF jr90exc # NIL THEN RETURN END;
                jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90BackgroundGDGameLayer, l90allBinaryGameLayerManager);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90BackgroundGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90BackgroundGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90BackgroundGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90BackgroundGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hJ9090cGDGameLayer(l90BackgroundGDGameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                IF jr90exc # NIL THEN RETURN END;
                jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90BackgroundGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
            END;
  END jtry90N99999945;
BEGIN
        jtbrk90N99999945 := FALSE; jtcont90N99999945 := FALSE; jres90N99999945 := NIL;
        jtry90N99999945(); jres90N99999945 := jr90takeExc();
        IF jres90N99999945 # NIL THEN
            jexc90N99999945 := jr90excObj(jres90N99999945);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N99999945) THEN
                l90e := jexc90N99999945;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N99999945);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90init9029090pOO90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1Game0CreateInstance extends Object*)
TYPE
  GD1Game0CreateInstance* = POINTER TO GD1Game0CreateInstanceDesc;
  GD1Game0CreateInstanceDesc* = RECORD (ObjectDesc)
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
  GD1Game0CreateInstance9090sinit: BOOLEAN;
  GD1Game0CreateInstance9090sv90instance*: Object;
PROCEDURE GD1Game0CreateInstance9090sget90instance*(): Object; BEGIN GD1Game0CreateInstance9090clinit(); RETURN GD1Game0CreateInstance9090sv90instance END GD1Game0CreateInstance9090sget90instance;
PROCEDURE GD1Game0CreateInstance9090sset90instance*(v: Object): Object; BEGIN GD1Game0CreateInstance9090clinit(); GD1Game0CreateInstance9090sv90instance := v; RETURN v END GD1Game0CreateInstance9090sset90instance;
PROCEDURE GD1Game0CreateInstance9090clinit*();
BEGIN
    IF GD1Game0CreateInstance9090sinit THEN RETURN END;
    GD1Game0CreateInstance9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1Game0CreateInstance9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1Game0CreateInstance9090clinit;
PROCEDURE GD1Game0CreateInstance9090initFields*(this: GD1Game0CreateInstance);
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
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdObjectsFactory := GD1GDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1Game0CreateInstance9090initFields;
PROCEDURE GD1Game0CreateInstance9090s90getInstance9009090p*(): Object;
BEGIN
    GD1Game0CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1Game0CreateInstance9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1Game0CreateInstance9090sget90instance(), GD1Game0CreateInstance9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1Game0CreateInstance(GD1Game0CreateInstance9090sget90instance());
    RETURN NIL;
END GD1Game0CreateInstance9090s90getInstance9009090p;
PROCEDURE GD1Game0CreateInstance9090init9009090p*(this: GD1Game0CreateInstance);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD1Game0CreateInstance9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD1Game0CreateInstance9090init9009090p;
PROCEDURE GD1Game0CreateInstance9090new9009090p*(): Object;
  VAR this: GD1Game0CreateInstance;
BEGIN
    GD1Game0CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1Game0CreateInstance9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1Game0CreateInstance9090new9009090p;
(*jparams GD1Game0CreateInstance__m_init_2__pOO_rV GD1SpecialAnimationImageResources,GD1SpecialAnimationGDResources*)
PROCEDURE (VAR this: GD1Game0CreateInstanceDesc) m90init9029090pOO90rV*(l90imageResources: Object; l90resources: Object);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90baseLayerScale: REAL;
    l90abToGBUtil: Object;
    l90allBinaryGameLayerManager: Object;
    l90width: INTEGER;
    l90height: INTEGER;
    l90customScale: REAL;
    l90tempX: REAL;
    l90tempY: REAL;
    l90TitleX: INTEGER;
    l90TitleY: INTEGER;
    l90Title: Object;
    l90index: INTEGER;
    l90stringBuilder: Object;
    l90TitleGDGameLayer: Object;
    l90e: Object;
    jres90N998313: Object;
    jexc90N998313: Object;
    jtbrk90N998313: BOOLEAN;
    jtcont90N998313: BOOLEAN;
  PROCEDURE jtry90N998313();
  BEGIN
            l90scale := jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
            IF jr90exc # NIL THEN RETURN END;
            l90baseLayerScale := l90scale;
            l90abToGBUtil := ABToGBUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90allBinaryGameLayerManager := jgetf90allBinaryGameLayerManager9090cABToGBUtil(l90abToGBUtil);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
                l90width := 339;
                l90height := 40;
                l90customScale := 1.0E0;
                l90tempX := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90tempY := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90TitleX := jr90d2i(l90tempX);
                IF jr90exc # NIL THEN RETURN END;
                l90TitleY := jr90d2i(l90tempY);
                IF jr90exc # NIL THEN RETURN END;
                IF (jgetf90objectArray9090cBasicArrayList(jgetf90TitleGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals)) = jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                    jm90ensureCapacity9019090hI9090cBasicArrayList(jgetf90TitleGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), 1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90Title := jcast90Title(jm90get9039090hIIT9090cGDObjectFactory(jgetf90TitleGDObjectFactory9090cGD1GDObjectsFactory(this.f90gdObjectsFactory), l90width, l90height, jgetf90TITLE90OBJECT90NAME9090cGD1SpecialAnimationGlobals(this.f90globals)));
                IF jr90exc # NIL THEN RETURN END;
                jm90set9049090hTIII9090cTitle(l90Title, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), l90TitleX, l90TitleY, 201);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90customScale9090cTitle(l90Title), l90customScale);
                IF jr90exc # NIL THEN RETURN END;
                l90index := jm90size9009090h9090cBasicArrayList(jgetf90TitleGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                l90stringBuilder := StringMaker9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90TitleGDGameLayer := jm90create9069090hITOFFO9090cGDGameLayerFactory(jgetf90TitleGDGameLayerFactory9090cGD1SpecialAnimationGDResources(l90resources), 1, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90TITLE90OBJECT90NAME9090cGD1SpecialAnimationGlobals(this.f90globals)), jgetf90UNDERSCORE9090cCommonSeps(CommonSeps9090s90getInstance9009090h())), l90index)), l90Title, l90scale, l90scale, GDConditionWithGroupActions9090sget90NULL90GD90CONDITION90WITH90GROUP90ACTIONS());
                IF jr90exc # NIL THEN RETURN END;
                jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90TitleGDGameLayer, l90allBinaryGameLayerManager);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90TitleGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90TitleGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90TitleGDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90TitleGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hJ9090cGDGameLayer(l90TitleGDGameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                IF jr90exc # NIL THEN RETURN END;
                jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90TitleGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
            END;
  END jtry90N998313;
BEGIN
        jtbrk90N998313 := FALSE; jtcont90N998313 := FALSE; jres90N998313 := NIL;
        jtry90N998313(); jres90N998313 := jr90takeExc();
        IF jres90N998313 # NIL THEN
            jexc90N998313 := jr90excObj(jres90N998313);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N998313) THEN
                l90e := jexc90N998313;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N998313);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90init9029090pOO90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1Game1CreateInstance extends Object*)
TYPE
  GD1Game1CreateInstance* = POINTER TO GD1Game1CreateInstanceDesc;
  GD1Game1CreateInstanceDesc* = RECORD (ObjectDesc)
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
  GD1Game1CreateInstance9090sinit: BOOLEAN;
  GD1Game1CreateInstance9090sv90instance*: Object;
PROCEDURE GD1Game1CreateInstance9090sget90instance*(): Object; BEGIN GD1Game1CreateInstance9090clinit(); RETURN GD1Game1CreateInstance9090sv90instance END GD1Game1CreateInstance9090sget90instance;
PROCEDURE GD1Game1CreateInstance9090sset90instance*(v: Object): Object; BEGIN GD1Game1CreateInstance9090clinit(); GD1Game1CreateInstance9090sv90instance := v; RETURN v END GD1Game1CreateInstance9090sset90instance;
PROCEDURE GD1Game1CreateInstance9090clinit*();
BEGIN
    IF GD1Game1CreateInstance9090sinit THEN RETURN END;
    GD1Game1CreateInstance9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1Game1CreateInstance9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1Game1CreateInstance9090clinit;
PROCEDURE GD1Game1CreateInstance9090initFields*(this: GD1Game1CreateInstance);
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
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdObjectsFactory := GD1GDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1Game1CreateInstance9090initFields;
PROCEDURE GD1Game1CreateInstance9090s90getInstance9009090p*(): Object;
BEGIN
    GD1Game1CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1Game1CreateInstance9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1Game1CreateInstance9090sget90instance(), GD1Game1CreateInstance9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1Game1CreateInstance(GD1Game1CreateInstance9090sget90instance());
    RETURN NIL;
END GD1Game1CreateInstance9090s90getInstance9009090p;
PROCEDURE GD1Game1CreateInstance9090init9009090p*(this: GD1Game1CreateInstance);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD1Game1CreateInstance9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD1Game1CreateInstance9090init9009090p;
PROCEDURE GD1Game1CreateInstance9090new9009090p*(): Object;
  VAR this: GD1Game1CreateInstance;
BEGIN
    GD1Game1CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1Game1CreateInstance9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1Game1CreateInstance9090new9009090p;
(*jparams GD1Game1CreateInstance__m_init_2__pOO_rV GD1SpecialAnimationImageResources,GD1SpecialAnimationGDResources*)
PROCEDURE (VAR this: GD1Game1CreateInstanceDesc) m90init9029090pOO90rV*(l90imageResources: Object; l90resources: Object);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90baseLayerScale: REAL;
    l90abToGBUtil: Object;
    l90allBinaryGameLayerManager: Object;
    l90width: INTEGER;
    l90height: INTEGER;
    l90customScale: REAL;
    l90tempX: REAL;
    l90tempY: REAL;
    l90Instruction2X: INTEGER;
    l90Instruction2Y: INTEGER;
    l90Instruction2: Object;
    l90index: INTEGER;
    l90stringBuilder: Object;
    l90Instruction2GDGameLayer: Object;
    l90e: Object;
    jres90N998313: Object;
    jexc90N998313: Object;
    jtbrk90N998313: BOOLEAN;
    jtcont90N998313: BOOLEAN;
  PROCEDURE jtry90N998313();
  BEGIN
            l90scale := jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
            IF jr90exc # NIL THEN RETURN END;
            l90baseLayerScale := l90scale;
            l90abToGBUtil := ABToGBUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90allBinaryGameLayerManager := jgetf90allBinaryGameLayerManager9090cABToGBUtil(l90abToGBUtil);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
                l90width := jm90getWidth9009090h9090cRectangle(jgetf90Instruction2Rectangle9090cGD1SpecialAnimationImageResources(l90imageResources));
                IF jr90exc # NIL THEN RETURN END;
                l90height := jm90getHeight9009090h9090cRectangle(jgetf90Instruction2Rectangle9090cGD1SpecialAnimationImageResources(l90imageResources));
                IF jr90exc # NIL THEN RETURN END;
                l90customScale := 1.0E0;
                l90tempX := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90tempY := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90Instruction2X := jr90d2i(l90tempX);
                IF jr90exc # NIL THEN RETURN END;
                l90Instruction2Y := jr90d2i(l90tempY);
                IF jr90exc # NIL THEN RETURN END;
                IF (jgetf90objectArray9090cBasicArrayList(jgetf90Instruction2GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals)) = jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                    jm90ensureCapacity9019090hI9090cBasicArrayList(jgetf90Instruction2GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), 1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90Instruction2 := jcast90Instruction2(jm90get9039090hIIT9090cGDObjectFactory(jgetf90Instruction2GDObjectFactory9090cGD1GDObjectsFactory(this.f90gdObjectsFactory), l90width, l90height, jgetf90INSTRUCTION290OBJECT90NAME9090cGD1SpecialAnimationGlobals(this.f90globals)));
                IF jr90exc # NIL THEN RETURN END;
                jm90set9049090hTIII9090cInstruction2(l90Instruction2, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), l90Instruction2X, l90Instruction2Y, 202);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90customScale9090cInstruction2(l90Instruction2), l90customScale);
                IF jr90exc # NIL THEN RETURN END;
                l90index := jm90size9009090h9090cBasicArrayList(jgetf90Instruction2GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                l90stringBuilder := StringMaker9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90Instruction2GDGameLayer := jm90create9069090hITOFFO9090cGDGameLayerFactory(jgetf90Instruction2GDGameLayerFactory9090cGD1SpecialAnimationGDResources(l90resources), 1, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90INSTRUCTION290OBJECT90NAME9090cGD1SpecialAnimationGlobals(this.f90globals)), jgetf90UNDERSCORE9090cCommonSeps(CommonSeps9090s90getInstance9009090h())), l90index)), l90Instruction2, l90scale, l90scale, GDConditionWithGroupActions9090sget90NULL90GD90CONDITION90WITH90GROUP90ACTIONS());
                IF jr90exc # NIL THEN RETURN END;
                jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90Instruction2GDGameLayer, l90allBinaryGameLayerManager);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90Instruction2GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90Instruction2GDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90Instruction2GDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90Instruction2GDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hJ9090cGDGameLayer(l90Instruction2GDGameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                IF jr90exc # NIL THEN RETURN END;
                jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90Instruction2GDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
            END;
  END jtry90N998313;
BEGIN
        jtbrk90N998313 := FALSE; jtcont90N998313 := FALSE; jres90N998313 := NIL;
        jtry90N998313(); jres90N998313 := jr90takeExc();
        IF jres90N998313 # NIL THEN
            jexc90N998313 := jr90excObj(jres90N998313);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N998313) THEN
                l90e := jexc90N998313;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N998313);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90init9029090pOO90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1Game2CreateInstance extends Object*)
TYPE
  GD1Game2CreateInstance* = POINTER TO GD1Game2CreateInstanceDesc;
  GD1Game2CreateInstanceDesc* = RECORD (ObjectDesc)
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
  GD1Game2CreateInstance9090sinit: BOOLEAN;
  GD1Game2CreateInstance9090sv90instance*: Object;
PROCEDURE GD1Game2CreateInstance9090sget90instance*(): Object; BEGIN GD1Game2CreateInstance9090clinit(); RETURN GD1Game2CreateInstance9090sv90instance END GD1Game2CreateInstance9090sget90instance;
PROCEDURE GD1Game2CreateInstance9090sset90instance*(v: Object): Object; BEGIN GD1Game2CreateInstance9090clinit(); GD1Game2CreateInstance9090sv90instance := v; RETURN v END GD1Game2CreateInstance9090sset90instance;
PROCEDURE GD1Game2CreateInstance9090clinit*();
BEGIN
    IF GD1Game2CreateInstance9090sinit THEN RETURN END;
    GD1Game2CreateInstance9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1Game2CreateInstance9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1Game2CreateInstance9090clinit;
PROCEDURE GD1Game2CreateInstance9090initFields*(this: GD1Game2CreateInstance);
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
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdObjectsFactory := GD1GDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1Game2CreateInstance9090initFields;
PROCEDURE GD1Game2CreateInstance9090s90getInstance9009090p*(): Object;
BEGIN
    GD1Game2CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1Game2CreateInstance9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1Game2CreateInstance9090sget90instance(), GD1Game2CreateInstance9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1Game2CreateInstance(GD1Game2CreateInstance9090sget90instance());
    RETURN NIL;
END GD1Game2CreateInstance9090s90getInstance9009090p;
PROCEDURE GD1Game2CreateInstance9090init9009090p*(this: GD1Game2CreateInstance);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD1Game2CreateInstance9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD1Game2CreateInstance9090init9009090p;
PROCEDURE GD1Game2CreateInstance9090new9009090p*(): Object;
  VAR this: GD1Game2CreateInstance;
BEGIN
    GD1Game2CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1Game2CreateInstance9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1Game2CreateInstance9090new9009090p;
(*jparams GD1Game2CreateInstance__m_init_2__pOO_rV GD1SpecialAnimationImageResources,GD1SpecialAnimationGDResources*)
PROCEDURE (VAR this: GD1Game2CreateInstanceDesc) m90init9029090pOO90rV*(l90imageResources: Object; l90resources: Object);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90baseLayerScale: REAL;
    l90abToGBUtil: Object;
    l90allBinaryGameLayerManager: Object;
    l90width: INTEGER;
    l90height: INTEGER;
    l90customScale: REAL;
    l90tempX: REAL;
    l90tempY: REAL;
    l90BackgroundX: INTEGER;
    l90BackgroundY: INTEGER;
    l90Background: Object;
    l90index: INTEGER;
    l90stringBuilder: Object;
    l90BackgroundGDGameLayer: Object;
    l90e: Object;
    jres90N9999271: Object;
    jexc90N9999271: Object;
    jtbrk90N9999271: BOOLEAN;
    jtcont90N9999271: BOOLEAN;
  PROCEDURE jtry90N9999271();
  BEGIN
            l90scale := jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
            IF jr90exc # NIL THEN RETURN END;
            l90baseLayerScale := l90scale;
            l90abToGBUtil := ABToGBUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90allBinaryGameLayerManager := jgetf90allBinaryGameLayerManager9090cABToGBUtil(l90abToGBUtil);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
                l90width := 1077;
                l90height := 557;
                l90customScale := 1.0E0;
                l90tempX := (jr90d2f(jr90d(jr90d2f((-15)))) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90tempY := (jr90d2f(jr90d(jr90d2f((-14)))) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90BackgroundX := jr90d2i(l90tempX);
                IF jr90exc # NIL THEN RETURN END;
                l90BackgroundY := jr90d2i(l90tempY);
                IF jr90exc # NIL THEN RETURN END;
                IF (jgetf90objectArray9090cBasicArrayList(jgetf90BackgroundGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals)) = jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                    jm90ensureCapacity9019090hI9090cBasicArrayList(jgetf90BackgroundGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), 1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90Background := jcast90GD1GDObjectsFactory90Background(jm90get9039090hIIT9090cGDObjectFactory(jgetf90BackgroundGDObjectFactory9090cGD1GDObjectsFactory(this.f90gdObjectsFactory), l90width, l90height, jgetf90BACKGROUND90OBJECT90NAME9090cGD1SpecialAnimationGlobals(this.f90globals)));
                IF jr90exc # NIL THEN RETURN END;
                jm90set9049090hTIII9090cGD1GDObjectsFactory90Background(l90Background, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), l90BackgroundX, l90BackgroundY, 197);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90customScale9090cGD1GDObjectsFactory90Background(l90Background), l90customScale);
                IF jr90exc # NIL THEN RETURN END;
                l90index := jm90size9009090h9090cBasicArrayList(jgetf90BackgroundGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                l90stringBuilder := StringMaker9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90BackgroundGDGameLayer := jm90create9069090hITOFFO9090cGDGameLayerFactory(jgetf90BackgroundGDGameLayerFactory9090cGD1SpecialAnimationGDResources(l90resources), 1, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90BACKGROUND90OBJECT90NAME9090cGD1SpecialAnimationGlobals(this.f90globals)), jgetf90UNDERSCORE9090cCommonSeps(CommonSeps9090s90getInstance9009090h())), l90index)), l90Background, l90scale, l90scale, GDConditionWithGroupActions9090sget90NULL90GD90CONDITION90WITH90GROUP90ACTIONS());
                IF jr90exc # NIL THEN RETURN END;
                jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90BackgroundGDGameLayer, l90allBinaryGameLayerManager);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90BackgroundGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90BackgroundGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90BackgroundGDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90BackgroundGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hJ9090cGDGameLayer(l90BackgroundGDGameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                IF jr90exc # NIL THEN RETURN END;
                jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90BackgroundGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
            END;
  END jtry90N9999271;
BEGIN
        jtbrk90N9999271 := FALSE; jtcont90N9999271 := FALSE; jres90N9999271 := NIL;
        jtry90N9999271(); jres90N9999271 := jr90takeExc();
        IF jres90N9999271 # NIL THEN
            jexc90N9999271 := jr90excObj(jres90N9999271);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N9999271) THEN
                l90e := jexc90N9999271;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N9999271);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90init9029090pOO90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1Game3CreateInstance extends Object*)
TYPE
  GD1Game3CreateInstance* = POINTER TO GD1Game3CreateInstanceDesc;
  GD1Game3CreateInstanceDesc* = RECORD (ObjectDesc)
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
  GD1Game3CreateInstance9090sinit: BOOLEAN;
  GD1Game3CreateInstance9090sv90instance*: Object;
PROCEDURE GD1Game3CreateInstance9090sget90instance*(): Object; BEGIN GD1Game3CreateInstance9090clinit(); RETURN GD1Game3CreateInstance9090sv90instance END GD1Game3CreateInstance9090sget90instance;
PROCEDURE GD1Game3CreateInstance9090sset90instance*(v: Object): Object; BEGIN GD1Game3CreateInstance9090clinit(); GD1Game3CreateInstance9090sv90instance := v; RETURN v END GD1Game3CreateInstance9090sset90instance;
PROCEDURE GD1Game3CreateInstance9090clinit*();
BEGIN
    IF GD1Game3CreateInstance9090sinit THEN RETURN END;
    GD1Game3CreateInstance9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1Game3CreateInstance9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1Game3CreateInstance9090clinit;
PROCEDURE GD1Game3CreateInstance9090initFields*(this: GD1Game3CreateInstance);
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
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdObjectsFactory := GD1GDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1Game3CreateInstance9090initFields;
PROCEDURE GD1Game3CreateInstance9090s90getInstance9009090p*(): Object;
BEGIN
    GD1Game3CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1Game3CreateInstance9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1Game3CreateInstance9090sget90instance(), GD1Game3CreateInstance9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1Game3CreateInstance(GD1Game3CreateInstance9090sget90instance());
    RETURN NIL;
END GD1Game3CreateInstance9090s90getInstance9009090p;
PROCEDURE GD1Game3CreateInstance9090init9009090p*(this: GD1Game3CreateInstance);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD1Game3CreateInstance9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD1Game3CreateInstance9090init9009090p;
PROCEDURE GD1Game3CreateInstance9090new9009090p*(): Object;
  VAR this: GD1Game3CreateInstance;
BEGIN
    GD1Game3CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1Game3CreateInstance9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1Game3CreateInstance9090new9009090p;
(*jparams GD1Game3CreateInstance__m_init_2__pOO_rV GD1SpecialAnimationImageResources,GD1SpecialAnimationGDResources*)
PROCEDURE (VAR this: GD1Game3CreateInstanceDesc) m90init9029090pOO90rV*(l90imageResources: Object; l90resources: Object);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90baseLayerScale: REAL;
    l90abToGBUtil: Object;
    l90allBinaryGameLayerManager: Object;
    l90width: INTEGER;
    l90height: INTEGER;
    l90customScale: REAL;
    l90tempX: REAL;
    l90tempY: REAL;
    l90Instruction1X: INTEGER;
    l90Instruction1Y: INTEGER;
    l90Instruction1: Object;
    l90index: INTEGER;
    l90stringBuilder: Object;
    l90Instruction1GDGameLayer: Object;
    l90e: Object;
    jres90N998313: Object;
    jexc90N998313: Object;
    jtbrk90N998313: BOOLEAN;
    jtcont90N998313: BOOLEAN;
  PROCEDURE jtry90N998313();
  BEGIN
            l90scale := jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
            IF jr90exc # NIL THEN RETURN END;
            l90baseLayerScale := l90scale;
            l90abToGBUtil := ABToGBUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90allBinaryGameLayerManager := jgetf90allBinaryGameLayerManager9090cABToGBUtil(l90abToGBUtil);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
                l90width := jm90getWidth9009090h9090cRectangle(jgetf90Instruction1Rectangle9090cGD1SpecialAnimationImageResources(l90imageResources));
                IF jr90exc # NIL THEN RETURN END;
                l90height := jm90getHeight9009090h9090cRectangle(jgetf90Instruction1Rectangle9090cGD1SpecialAnimationImageResources(l90imageResources));
                IF jr90exc # NIL THEN RETURN END;
                l90customScale := 1.0E0;
                l90tempX := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90tempY := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90Instruction1X := jr90d2i(l90tempX);
                IF jr90exc # NIL THEN RETURN END;
                l90Instruction1Y := jr90d2i(l90tempY);
                IF jr90exc # NIL THEN RETURN END;
                IF (jgetf90objectArray9090cBasicArrayList(jgetf90Instruction1GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals)) = jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                    jm90ensureCapacity9019090hI9090cBasicArrayList(jgetf90Instruction1GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), 1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90Instruction1 := jcast90Instruction1(jm90get9039090hIIT9090cGDObjectFactory(jgetf90Instruction1GDObjectFactory9090cGD1GDObjectsFactory(this.f90gdObjectsFactory), l90width, l90height, jgetf90INSTRUCTION190OBJECT90NAME9090cGD1SpecialAnimationGlobals(this.f90globals)));
                IF jr90exc # NIL THEN RETURN END;
                jm90set9049090hTIII9090cInstruction1(l90Instruction1, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), l90Instruction1X, l90Instruction1Y, 204);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90customScale9090cInstruction1(l90Instruction1), l90customScale);
                IF jr90exc # NIL THEN RETURN END;
                l90index := jm90size9009090h9090cBasicArrayList(jgetf90Instruction1GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                l90stringBuilder := StringMaker9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90Instruction1GDGameLayer := jm90create9069090hITOFFO9090cGDGameLayerFactory(jgetf90Instruction1GDGameLayerFactory9090cGD1SpecialAnimationGDResources(l90resources), 1, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90INSTRUCTION190OBJECT90NAME9090cGD1SpecialAnimationGlobals(this.f90globals)), jgetf90UNDERSCORE9090cCommonSeps(CommonSeps9090s90getInstance9009090h())), l90index)), l90Instruction1, l90scale, l90scale, GDConditionWithGroupActions9090sget90NULL90GD90CONDITION90WITH90GROUP90ACTIONS());
                IF jr90exc # NIL THEN RETURN END;
                jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90Instruction1GDGameLayer, l90allBinaryGameLayerManager);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90Instruction1GDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90Instruction1GDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90Instruction1GDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90Instruction1GDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hJ9090cGDGameLayer(l90Instruction1GDGameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                IF jr90exc # NIL THEN RETURN END;
                jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90Instruction1GDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
            END;
  END jtry90N998313;
BEGIN
        jtbrk90N998313 := FALSE; jtcont90N998313 := FALSE; jres90N998313 := NIL;
        jtry90N998313(); jres90N998313 := jr90takeExc();
        IF jres90N998313 # NIL THEN
            jexc90N998313 := jr90excObj(jres90N998313);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N998313) THEN
                l90e := jexc90N998313;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N998313);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90init9029090pOO90rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1Game4CreateInstance extends Object*)
TYPE
  GD1Game4CreateInstance* = POINTER TO GD1Game4CreateInstanceDesc;
  GD1Game4CreateInstanceDesc* = RECORD (ObjectDesc)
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
  GD1Game4CreateInstance9090sinit: BOOLEAN;
  GD1Game4CreateInstance9090sv90instance*: Object;
PROCEDURE GD1Game4CreateInstance9090sget90instance*(): Object; BEGIN GD1Game4CreateInstance9090clinit(); RETURN GD1Game4CreateInstance9090sv90instance END GD1Game4CreateInstance9090sget90instance;
PROCEDURE GD1Game4CreateInstance9090sset90instance*(v: Object): Object; BEGIN GD1Game4CreateInstance9090clinit(); GD1Game4CreateInstance9090sv90instance := v; RETURN v END GD1Game4CreateInstance9090sset90instance;
PROCEDURE GD1Game4CreateInstance9090clinit*();
BEGIN
    IF GD1Game4CreateInstance9090sinit THEN RETURN END;
    GD1Game4CreateInstance9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD1Game4CreateInstance9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD1Game4CreateInstance9090clinit;
PROCEDURE GD1Game4CreateInstance9090initFields*(this: GD1Game4CreateInstance);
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
    this.f90globals := GD1SpecialAnimationGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdObjectsFactory := GD1GDObjectsFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GD1Game4CreateInstance9090initFields;
PROCEDURE GD1Game4CreateInstance9090s90getInstance9009090p*(): Object;
BEGIN
    GD1Game4CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD1Game4CreateInstance9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD1Game4CreateInstance9090sget90instance(), GD1Game4CreateInstance9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD1Game4CreateInstance(GD1Game4CreateInstance9090sget90instance());
    RETURN NIL;
END GD1Game4CreateInstance9090s90getInstance9009090p;
PROCEDURE GD1Game4CreateInstance9090init9009090p*(this: GD1Game4CreateInstance);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD1Game4CreateInstance9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD1Game4CreateInstance9090init9009090p;
PROCEDURE GD1Game4CreateInstance9090new9009090p*(): Object;
  VAR this: GD1Game4CreateInstance;
BEGIN
    GD1Game4CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD1Game4CreateInstance9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD1Game4CreateInstance9090new9009090p;
(*jparams GD1Game4CreateInstance__m_init_2__pOO_rV GD1SpecialAnimationImageResources,GD1SpecialAnimationGDResources*)
PROCEDURE (VAR this: GD1Game4CreateInstanceDesc) m90init9029090pOO90rV*(l90imageResources: Object; l90resources: Object);
  VAR
    l90scale: REAL;
    l90scaleLayout: INTEGER;
    l90scaleTouchButtons: REAL;
    l90baseLayerScale: REAL;
    l90abToGBUtil: Object;
    l90allBinaryGameLayerManager: Object;
    l90width: INTEGER;
    l90height: INTEGER;
    l90customScale: REAL;
    l90tempX: REAL;
    l90tempY: REAL;
    l90Instruction1bX: INTEGER;
    l90Instruction1bY: INTEGER;
    l90Instruction1b: Object;
    l90index: INTEGER;
    l90stringBuilder: Object;
    l90Instruction1bGDGameLayer: Object;
    l90e: Object;
    jres90N998313: Object;
    jexc90N998313: Object;
    jtbrk90N998313: BOOLEAN;
    jtcont90N998313: BOOLEAN;
  PROCEDURE jtry90N998313();
  BEGIN
            l90scale := jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h());
            IF jr90exc # NIL THEN RETURN END;
            l90scaleLayout := 1;
            l90scaleTouchButtons := jm90getGameScale9039090hFFF9090cGDConfig(GDConfig9090s90getInstance9009090h(), 1.0E0, 1.0E0, 1.0E0);
            IF jr90exc # NIL THEN RETURN END;
            l90baseLayerScale := l90scale;
            l90abToGBUtil := ABToGBUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN END;
            l90allBinaryGameLayerManager := jgetf90allBinaryGameLayerManager9090cABToGBUtil(l90abToGBUtil);
            IF jr90exc # NIL THEN RETURN END;
            IF TRUE THEN
                l90width := jm90getWidth9009090h9090cRectangle(jgetf90Instruction1bRectangle9090cGD1SpecialAnimationImageResources(l90imageResources));
                IF jr90exc # NIL THEN RETURN END;
                l90height := jm90getHeight9009090h9090cRectangle(jgetf90Instruction1bRectangle9090cGD1SpecialAnimationImageResources(l90imageResources));
                IF jr90exc # NIL THEN RETURN END;
                l90customScale := 1.0E0;
                l90tempX := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90tempY := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90Instruction1bX := jr90d2i(l90tempX);
                IF jr90exc # NIL THEN RETURN END;
                l90Instruction1bY := jr90d2i(l90tempY);
                IF jr90exc # NIL THEN RETURN END;
                IF (jgetf90objectArray9090cBasicArrayList(jgetf90Instruction1bGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals)) = jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                    jm90ensureCapacity9019090hI9090cBasicArrayList(jgetf90Instruction1bGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), 1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90Instruction1b := jcast90Instruction1b(jm90get9039090hIIT9090cGDObjectFactory(jgetf90Instruction1bGDObjectFactory9090cGD1GDObjectsFactory(this.f90gdObjectsFactory), l90width, l90height, jgetf90INSTRUCTION1B90OBJECT90NAME9090cGD1SpecialAnimationGlobals(this.f90globals)));
                IF jr90exc # NIL THEN RETURN END;
                jm90set9049090hTIII9090cInstruction1b(l90Instruction1b, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), l90Instruction1bX, l90Instruction1bY, 205);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90customScale9090cInstruction1b(l90Instruction1b), l90customScale);
                IF jr90exc # NIL THEN RETURN END;
                l90index := jm90size9009090h9090cBasicArrayList(jgetf90Instruction1bGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                l90stringBuilder := StringMaker9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90Instruction1bGDGameLayer := jm90create9069090hITOFFO9090cGDGameLayerFactory(jgetf90Instruction1bGDGameLayerFactory9090cGD1SpecialAnimationGDResources(l90resources), 1, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90INSTRUCTION1B90OBJECT90NAME9090cGD1SpecialAnimationGlobals(this.f90globals)), jgetf90UNDERSCORE9090cCommonSeps(CommonSeps9090s90getInstance9009090h())), l90index)), l90Instruction1b, l90scale, l90scale, GDConditionWithGroupActions9090sget90NULL90GD90CONDITION90WITH90GROUP90ACTIONS());
                IF jr90exc # NIL THEN RETURN END;
                jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90Instruction1bGDGameLayer, l90allBinaryGameLayerManager);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90Instruction1bGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90Instruction1bGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90Instruction1bGDInstanceGDGameLayerList9090cGD1SpecialAnimationGlobals(this.f90globals), l90Instruction1bGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hJ9090cGDGameLayer(l90Instruction1bGDGameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                IF jr90exc # NIL THEN RETURN END;
                jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90Instruction1bGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
            END;
  END jtry90N998313;
BEGIN
        jtbrk90N998313 := FALSE; jtcont90N998313 := FALSE; jres90N998313 := NIL;
        jtry90N998313(); jres90N998313 := jr90takeExc();
        IF jres90N998313 # NIL THEN
            jexc90N998313 := jr90excObj(jres90N998313);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N998313) THEN
                l90e := jexc90N998313;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N998313);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90init9029090pOO90rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
