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
<xsl:template name="encodeIndex"><xsl:param name="digits"/><xsl:if test="string-length($digits)"><xsl:value-of select="substring($digits,1,1)"/><xsl:if test="starts-with($digits,'9')">9</xsl:if><xsl:call-template name="encodeIndex"><xsl:with-param name="digits" select="substring($digits,2)"/></xsl:call-template></xsl:if></xsl:template>
<xsl:variable name="oberonIndex"><xsl:call-template name="encodeIndex"><xsl:with-param name="digits" select="string($GD_CREATE_INSTANCE_INDEX)"/></xsl:call-template></xsl:variable>
<xsl:variable name="item" select="/game/externalLayouts[associatedLayout=$scene/name][last()]/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $item/name='Base'"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDExternalCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance extends Object*)
TYPE
  GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance* = POINTER TO GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstanceDesc;
  GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstanceDesc* = RECORD (ObjectDesc)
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
  GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090sinit: BOOLEAN;
  GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090sv90instance*: Object;
PROCEDURE GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090sget90instance*(): Object; BEGIN GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090clinit(); RETURN GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090sv90instance END GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090sget90instance;
PROCEDURE GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090sset90instance*(v: Object): Object; BEGIN GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090clinit(); GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090sv90instance := v; RETURN v END GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090sset90instance;
PROCEDURE GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090clinit*();
BEGIN
    IF GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090sinit THEN RETURN END;
    GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090sinit := TRUE;
    Object9090clinit();
    IF jr90exc # NIL THEN RETURN END;
    GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090sv90instance := jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h());
    IF jr90exc # NIL THEN RETURN END;
END GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090clinit;
PROCEDURE GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090initFields*(this: GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance);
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
END GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090initFields;
PROCEDURE GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090s90getInstance9009090p*(): Object;
BEGIN
    GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
        IF (GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090sget90instance() = jgetf90NULL90OBJECT9090cNullUtil(NullUtil9090s90getInstance9009090h())) THEN
            jr90setget(GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090sget90instance(), GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN jcast90GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance(GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090sget90instance());
    RETURN NIL;
END GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090s90getInstance9009090p;
PROCEDURE GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090init9009090p*(this: GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance);
BEGIN
    Object9090init9009090h(this);
    IF jr90exc # NIL THEN RETURN END;
    GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090initFields(this);
    IF jr90exc # NIL THEN RETURN END;
END GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090init9009090p;
PROCEDURE GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090new9009090p*(): Object;
  VAR this: GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance;
BEGIN
    GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090init9009090p(this);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstance9090new9009090p;
(*jparams GD0GameExternal</xsl:text><xsl:value-of select="$GD_CREATE_INSTANCE_INDEX"/><xsl:text>CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (VAR this: GD0GameExternal</xsl:text><xsl:value-of select="$oberonIndex"/><xsl:text>CreateInstanceDesc) m90init9029090pOO90rV*(l90imageResources: Object; l90resources: Object);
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
    l90BaseX: INTEGER;
    l90BaseY: INTEGER;
    l90Base: Object;
    l90index: INTEGER;
    l90stringBuilder: Object;
    l90BaseGDGameLayer: Object;
    l90e: Object;
    jres90N99999941: Object;
    jexc90N99999941: Object;
    jtbrk90N99999941: BOOLEAN;
    jtcont90N99999941: BOOLEAN;
  PROCEDURE jtry90N99999941();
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
                l90width := jm90getWidth9009090h9090cRectangle(jgetf90BaseRectangle9090cGD0SpecialAnimationImageResources(l90imageResources));
                IF jr90exc # NIL THEN RETURN END;
                l90height := jm90getHeight9009090h9090cRectangle(jgetf90BaseRectangle9090cGD0SpecialAnimationImageResources(l90imageResources));
                IF jr90exc # NIL THEN RETURN END;
                l90customScale := 1.0E0;
                l90tempX := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90tempY := (jr90d2f(jr90d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>E0)) * l90baseLayerScale);
                IF jr90exc # NIL THEN RETURN END;
                l90BaseX := jr90d2i(l90tempX);
                IF jr90exc # NIL THEN RETURN END;
                l90BaseY := jr90d2i(l90tempY);
                IF jr90exc # NIL THEN RETURN END;
                IF (jgetf90objectArray9090cBasicArrayList(jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals)) = jgetf90NULL90OBJECT90ARRAY9090cNullUtil(this.f90nullUtil)) THEN
                    jm90ensureCapacity9019090hI9090cBasicArrayList(jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), 1);
                    IF jr90exc # NIL THEN RETURN END;
                END;
                IF jr90exc # NIL THEN RETURN END;
                l90Base := jcast90Base(jm90get9039090hIIT9090cGDObjectFactory(jgetf90BaseGDObjectFactory9090cGD0GDObjectsFactory(this.f90gdObjectsFactory), l90width, l90height, jgetf90BASE90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)));
                IF jr90exc # NIL THEN RETURN END;
                jm90set9049090hTIII9090cBase(l90Base, jgetf90EMPTY90STRING9090cStringUtil(StringUtil9090s90getInstance9009090h()), l90BaseX, l90BaseY, 201);
                IF jr90exc # NIL THEN RETURN END;
                jr90setget(jgetf90customScale9090cBase(l90Base), l90customScale);
                IF jr90exc # NIL THEN RETURN END;
                l90index := jm90size9009090h9090cBasicArrayList(jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals));
                IF jr90exc # NIL THEN RETURN END;
                l90stringBuilder := StringMaker9090new9009090h();
                IF jr90exc # NIL THEN RETURN END;
                l90BaseGDGameLayer := jm90create9069090hITOFFO9090cGDGameLayerFactory(jgetf90BaseGDGameLayerFactory9090cGD0SpecialAnimationGDResources(l90resources), 0, jm90toString9009090h9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(l90stringBuilder, jgetf90BASE90OBJECT90NAME9090cGD0SpecialAnimationGlobals(this.f90globals)), jgetf90UNDERSCORE9090cCommonSeps(CommonSeps9090s90getInstance9009090h())), l90index)), l90Base, l90scale, l90scale, GDConditionWithGroupActions9090sget90NULL90GD90CONDITION90WITH90GROUP90ACTIONS());
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>                IF jr90exc # NIL THEN RETURN END;
                jm90setAllBinaryGameLayerManager9019090hO9090cGDGameLayer(l90BaseGDGameLayer, l90allBinaryGameLayerManager);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90BaseGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90BaseGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90add9019090hO9090cBasicArrayList(jgetf90BaseGDInstanceGDGameLayerList9090cGD0SpecialAnimationGlobals(this.f90globals), l90BaseGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
                jm90updateGDObject9019090hJ9090cGDGameLayer(l90BaseGDGameLayer, jgetf90timeDelta9090cGameTickTimeDelayHelper(jgetf90globalsGameTickTimeDelayHelper9090cGDUtil(this.f90gdUtil)));
                IF jr90exc # NIL THEN RETURN END;
                jm90insert9019090hO9090cAllBinaryGameLayerManager(l90allBinaryGameLayerManager, l90BaseGDGameLayer);
                IF jr90exc # NIL THEN RETURN END;
            END;
  END jtry90N99999941;
BEGIN
        jtbrk90N99999941 := FALSE; jtcont90N99999941 := FALSE; jres90N99999941 := NIL;
        jtry90N99999941(); jres90N99999941 := jr90takeExc();
        IF jres90N99999941 # NIL THEN
            jexc90N99999941 := jr90excObj(jres90N99999941);
            IF jr90exc # NIL THEN RETURN END;
            IF jisa90Exception(jexc90N99999941) THEN
                l90e := jexc90N99999941;
            jm90put9049090hTOTU9090cLogUtil(this.f90logUtil, jgetf90EXCEPTION9090cCommonStrings(this.f90commonStrings), this.jself, jgetf90CONSTRUCTOR9090cCommonStrings(this.f90commonStrings), l90e);
            IF jr90exc # NIL THEN RETURN END;
            ELSE
                jr90throw(jres90N99999941);
                IF jr90exc # NIL THEN RETURN END;
            END;
            IF jr90exc # NIL THEN RETURN END;
        END;
END m90init9029090pOO90rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
