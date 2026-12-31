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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayer</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDCustomGameLayer extends GDGameLayer implements TopViewCharacterInterface*)
TYPE
  GDCustomGameLayer* = POINTER TO GDCustomGameLayerDesc;
  GDCustomGameLayerDesc* = RECORD (GDGameLayerDesc)
    f90basicGeographicMapUtil*: Object;
    f90gdBehaviorUtil*: Object;
    f90gdUtil*: Object;
    f90gameGlobals*: Object;
    f90groupCommonFactory*: Object;
    f90scale*: REAL;
  END;
VAR
  GDCustomGameLayer9090sinit: BOOLEAN;
PROCEDURE GDCustomGameLayer9090clinit*();
BEGIN
    IF GDCustomGameLayer9090sinit THEN RETURN END;
    GDCustomGameLayer9090sinit := TRUE;
    GDGameLayer9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDCustomGameLayer9090clinit;
PROCEDURE GDCustomGameLayer9090initFields*(this: GDCustomGameLayer);
BEGIN
    this.f90basicGeographicMapUtil := BasicGeographicMapUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdBehaviorUtil := GDBehaviorUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gdUtil := GDUtil9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90gameGlobals := GDGameGlobals9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
    this.f90groupCommonFactory := GroupCommonFactory9090s90getInstance9009090h();
    IF jr90exc # NIL THEN RETURN END;
END GDCustomGameLayer9090initFields;
PROCEDURE GDCustomGameLayer9090init90159090pIOOOOOAOTAOAOOAO2OOZ*(this: GDCustomGameLayer; l90layoutIndex: INTEGER; l90primitiveDrawing: Object; l90gameLayerList: Object; l90gameLayerDestroyedList: Object; l90behaviorList: Object; l90remoteInfo: Object; l90groupInterface: JObjArray; l90gdName: Object; l90animationInterfaceFactoryInterfaceArray: JObjArray; l90proceduralAnimationInterfaceFactoryInterfaceArray: JObjArray; l90layerInfo: Object; l90rectangleArrayOfArrays: JObjArray; l90gdObject: Object; l90animationBehavior: Object; l90resetAnimationBehavior: BOOLEAN);
  VAR
    l90features: Object;
    l90openGLFeatureFactory: Object;
    l90isThreed: BOOLEAN;
BEGIN
        GDGameLayer9090init90169090hOOOOOOAOTAOAOOAO2OOOZ(this, l90primitiveDrawing, l90gameLayerList, l90gameLayerDestroyedList, l90behaviorList, VelocityProperties9090new9029090hII(9600, 9600), l90remoteInfo, l90groupInterface, l90gdName, l90animationInterfaceFactoryInterfaceArray, l90proceduralAnimationInterfaceFactoryInterfaceArray, l90layerInfo, l90rectangleArrayOfArrays, ViewPosition9090s90getInstanceD9009090h(), l90gdObject, l90animationBehavior, l90resetAnimationBehavior);
        IF jr90exc # NIL THEN RETURN END;
        GDCustomGameLayer9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        l90features := Features9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90openGLFeatureFactory := OpenGLFeatureFactory9090s90getInstance9009090h();
        IF jr90exc # NIL THEN RETURN END;
        l90isThreed := FALSE;
        IF (jm90isFeature9019090hO9090cFeatures(l90features, jgetf90OPENGL902D90AND903D9090cOpenGLFeatureFactory(l90openGLFeatureFactory)) OR jm90isFeature9019090hO9090cFeatures(l90features, jgetf90OPENGL903D9090cOpenGLFeatureFactory(l90openGLFeatureFactory))) THEN
            l90isThreed := TRUE;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (l90layoutIndex = 0) THEN
            GDCustomGameLayer9090u90handleLayout09009090h(this);
            IF jr90exc # NIL THEN RETURN END;
            this.f90scale := jm90getScaleThreed9019090hF9090cGDConfig(GDConfig9090s90getInstance9009090h(), jgetf90scale9090cGD0LayoutUtil(GD0LayoutUtil9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
        IF (l90layoutIndex = 1) THEN
            GDCustomGameLayer9090u90handleLayout19009090h(this);
            IF jr90exc # NIL THEN RETURN END;
            this.f90scale := jm90getScaleThreed9019090hF9090cGDConfig(GDConfig9090s90getInstance9009090h(), jgetf90scale9090cGD1LayoutUtil(GD1LayoutUtil9090s90getInstance9009090h()));
            IF jr90exc # NIL THEN RETURN END;
        END;
        IF jr90exc # NIL THEN RETURN END;
END GDCustomGameLayer9090init90159090pIOOOOOAOTAOAOOAO2OOZ;
PROCEDURE GDCustomGameLayer9090new90159090pIOOOOOAOTAOAOOAO2OOZ*(l90layoutIndex: INTEGER; l90primitiveDrawing: Object; l90gameLayerList: Object; l90gameLayerDestroyedList: Object; l90behaviorList: Object; l90remoteInfo: Object; l90groupInterface: JObjArray; l90gdName: Object; l90animationInterfaceFactoryInterfaceArray: JObjArray; l90proceduralAnimationInterfaceFactoryInterfaceArray: JObjArray; l90layerInfo: Object; l90rectangleArrayOfArrays: JObjArray; l90gdObject: Object; l90animationBehavior: Object; l90resetAnimationBehavior: BOOLEAN): Object;
  VAR this: GDCustomGameLayer;
BEGIN
    GDCustomGameLayer9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDCustomGameLayer9090init90159090pIOOOOOAOTAOAOOAO2OOZ(this, l90layoutIndex, l90primitiveDrawing, l90gameLayerList, l90gameLayerDestroyedList, l90behaviorList, l90remoteInfo, l90groupInterface, l90gdName, l90animationInterfaceFactoryInterfaceArray, l90proceduralAnimationInterfaceFactoryInterfaceArray, l90layerInfo, l90rectangleArrayOfArrays, l90gdObject, l90animationBehavior, l90resetAnimationBehavior);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDCustomGameLayer9090new90159090pIOOOOOAOTAOAOOAO2OOZ;
PROCEDURE (VAR this: GDCustomGameLayerDesc) m90onMeasure9009090p90rV*();
  VAR
    l90textInterface: Object;
BEGIN
        l90textInterface := (jcast90TextInterface(this.f90initIndexedAnimationInterfaceArrayP.a[0]));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90width9090cGDObject(this.f90gdObject), jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cTextInterface(l90textInterface)))) / this.f90scale))));
        IF jr90exc # NIL THEN RETURN END;
        jr90setget(jgetf90height9090cGDObject(this.f90gdObject), jm90getFontHeight9009090h9090cTextInterface(l90textInterface));
        IF jr90exc # NIL THEN RETURN END;
        GDCustomGameLayer9090u90setWidth9019090hI(this.jself, jgetf90width9090cGDObject(this.f90gdObject));
        IF jr90exc # NIL THEN RETURN END;
        GDCustomGameLayer9090u90setHeight9019090hI(this.jself, jgetf90height9090cGDObject(this.f90gdObject));
        IF jr90exc # NIL THEN RETURN END;
END m90onMeasure9009090p90rV;
PROCEDURE (VAR this: GDCustomGameLayerDesc) m90upp9009090p90rV*();
BEGIN
END m90upp9009090p90rV;
PROCEDURE (VAR this: GDCustomGameLayerDesc) m90leftp9009090p90rV*();
BEGIN
END m90leftp9009090p90rV;
PROCEDURE (VAR this: GDCustomGameLayerDesc) m90rightp9009090p90rV*();
BEGIN
END m90rightp9009090p90rV;
PROCEDURE (VAR this: GDCustomGameLayerDesc) m90reset9009090p90rV*();
BEGIN
END m90reset9009090p90rV;
PROCEDURE (VAR this: GDCustomGameLayerDesc) m90terrainMove9049090pAOAOII90rV*(l90geographicMapInterfaceArray: JObjArray; l90geographicMapCellTypeArray: JObjArray; l90dx: INTEGER; l90dy: INTEGER);
BEGIN
END m90terrainMove9049090pAOAOII90rV;
(*jparams GDCustomGameLayer__m_terrainEvent_5__pIIAOAOO_rV _,_,_,_,GeographicMapCellPosition*)
PROCEDURE (VAR this: GDCustomGameLayerDesc) m90terrainEvent9059090pIIAOAOO90rV*(l90dx: INTEGER; l90dy: INTEGER; l90geographicMapInterfaceArray: JObjArray; l90geographicMapCellTypeArray: JObjArray; l90geographicMapCellPosition: Object);
BEGIN
END m90terrainEvent9059090pIIAOAOO90rV;
PROCEDURE (VAR this: GDCustomGameLayerDesc) m90setValue9019090pI90rV*(l90value: INTEGER);
BEGIN
        jm90setValue9019090hI9090cGDSliderAnimationBehavior((jcast90GDSliderAnimationBehavior(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(GDCustomGameLayer9090u90getDimensionalBehavior9009090h(this.jself)))), l90value);
        IF jr90exc # NIL THEN RETURN END;
END m90setValue9019090pI90rV;
PROCEDURE (VAR this: GDCustomGameLayerDesc) m90Value9009090p90rI*(): INTEGER;
BEGIN
        RETURN jm90Value9009090h9090cGDSliderAnimationBehavior((jcast90GDSliderAnimationBehavior(jm90getAnimationBehavior9009090h9090cGDTwodBehavior(GDCustomGameLayer9090u90getDimensionalBehavior9009090h(this.jself)))));
    RETURN 0;
END m90Value9009090p90rI;
PROCEDURE (VAR this: GDCustomGameLayerDesc) m90handleLayout09009090p90rV*();
BEGIN
END m90handleLayout09009090p90rV;
PROCEDURE (VAR this: GDCustomGameLayerDesc) m90handleLayout19009090p90rV*();
BEGIN
END m90handleLayout19009090p90rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
