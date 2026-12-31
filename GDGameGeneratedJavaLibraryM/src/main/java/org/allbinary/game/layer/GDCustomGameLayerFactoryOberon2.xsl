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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCustomGameLayerFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.layer*)

(*jclass GDCustomGameLayerFactory extends GDGameLayerFactory*)
TYPE
  GDCustomGameLayerFactory* = POINTER TO GDCustomGameLayerFactoryDesc;
  GDCustomGameLayerFactoryDesc* = RECORD (GDGameLayerFactoryDesc)
    f90primitiveDrawingAnimationFactory*: Object;
    f90width*: INTEGER;
    f90height*: INTEGER;
  END;
VAR
  GDCustomGameLayerFactory9090sinit: BOOLEAN;
PROCEDURE GDCustomGameLayerFactory9090clinit*();
BEGIN
    IF GDCustomGameLayerFactory9090sinit THEN RETURN END;
    GDCustomGameLayerFactory9090sinit := TRUE;
    GDGameLayerFactory9090clinit();
    IF jr90exc # NIL THEN RETURN END;
END GDCustomGameLayerFactory9090clinit;
PROCEDURE GDCustomGameLayerFactory9090initFields*(this: GDCustomGameLayerFactory);
BEGIN
END GDCustomGameLayerFactory9090initFields;
PROCEDURE GDCustomGameLayerFactory9090init90109090pOOOAOOAOAOOAO2O*(this: GDCustomGameLayerFactory; l90primitiveDrawingAnimationFactory: Object; l90gameLayerList: Object; l90gameLayerDestroyedList: Object; l90groupInterface: JObjArray; l90behaviorList: Object; l90animationInterfaceFactoryInterfaceArray: JObjArray; l90proceduralAnimationInterfaceFactoryInterfaceArray: JObjArray; l90layerInfo: Object; l90rectangleArrayOfArrays: JObjArray; l90animationBehaviorFactory: Object);
BEGIN
        GDGameLayerFactory9090init90109090hOOAOOAOAOOAO2OZ(this, l90gameLayerList, l90gameLayerDestroyedList, l90groupInterface, l90behaviorList, l90animationInterfaceFactoryInterfaceArray, l90proceduralAnimationInterfaceFactoryInterfaceArray, l90layerInfo, l90rectangleArrayOfArrays, l90animationBehaviorFactory, TRUE);
        IF jr90exc # NIL THEN RETURN END;
        GDCustomGameLayerFactory9090initFields(this);
        IF jr90exc # NIL THEN RETURN END;
        this.f90primitiveDrawingAnimationFactory := l90primitiveDrawingAnimationFactory;
        this.f90width := jm90getWidth9009090h9090cRectangle(l90layerInfo);
        IF jr90exc # NIL THEN RETURN END;
        this.f90height := jm90getHeight9009090h9090cRectangle(l90layerInfo);
        IF jr90exc # NIL THEN RETURN END;
END GDCustomGameLayerFactory9090init90109090pOOOAOOAOAOOAO2O;
PROCEDURE GDCustomGameLayerFactory9090new90109090pOOOAOOAOAOOAO2O*(l90primitiveDrawingAnimationFactory: Object; l90gameLayerList: Object; l90gameLayerDestroyedList: Object; l90groupInterface: JObjArray; l90behaviorList: Object; l90animationInterfaceFactoryInterfaceArray: JObjArray; l90proceduralAnimationInterfaceFactoryInterfaceArray: JObjArray; l90layerInfo: Object; l90rectangleArrayOfArrays: JObjArray; l90animationBehaviorFactory: Object): Object;
  VAR this: GDCustomGameLayerFactory;
BEGIN
    GDCustomGameLayerFactory9090clinit();
    IF jr90exc # NIL THEN RETURN NIL END;
    NEW(this); this.jself := this;
    GDCustomGameLayerFactory9090init90109090pOOOAOOAOAOOAO2O(this, l90primitiveDrawingAnimationFactory, l90gameLayerList, l90gameLayerDestroyedList, l90groupInterface, l90behaviorList, l90animationInterfaceFactoryInterfaceArray, l90proceduralAnimationInterfaceFactoryInterfaceArray, l90layerInfo, l90rectangleArrayOfArrays, l90animationBehaviorFactory);
    IF jr90exc # NIL THEN RETURN NIL END;
    RETURN this;
END GDCustomGameLayerFactory9090new90109090pOOOAOOAOAOOAO2O;
(*jparams GDCustomGameLayerFactory__m_create_6__pITOFFO_rO _,String,GDObject,_,_,GDConditionWithGroupActions*)
PROCEDURE (VAR this: GDCustomGameLayerFactoryDesc) m90create9069090pITOFFO90rO*(l90layoutIndex: INTEGER; l90name: Object; l90gdObject: Object; l90scaleX: REAL; l90scaleY: REAL; l90collidableBehavior: Object): Object;
  VAR
    l90stringUtil: Object;
    l90gdObjectWidth: INTEGER;
    l90gdObjectHeight: INTEGER;
    l90rectangle: Object;
    l90gameLayer: Object;
BEGIN
        IF (~jm90startsWith9019090hT9090cString(l90name, jgetf90name9090cGDObject(l90gdObject))) THEN
            l90stringUtil := StringUtil9090s90getInstance9009090h();
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90put9049090hTOTO9090cLogUtil(this.f90logUtil, jm90toString9009090h9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90appendint9019090hI9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(jm90append9019090hT9090cStringMaker(StringMaker9090new9009090h(), l90name), jr90str(" 0GDObject name: ")), jgetf90name9090cGDObject(l90gdObject)), jr90str(" animationInterfaceFactoryInterfaceArray size: ")), jr90alen(this.f90animationInterfaceFactoryInterfaceArray)), jr90str(" animationInterfaceFactoryInterfaceArray[0]: ")), jm90toString9019090hO9090cStringUtil(l90stringUtil, this.f90animationInterfaceFactoryInterfaceArray.a[0]))), this.jself, jr90str("create"), Exception9090new9009090h());
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90gdObjectWidth := jm90Width9019090hN9090cGDObject(l90gdObject, NIL);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90gdObjectHeight := jm90Height9019090hN9090cGDObject(l90gdObject, NIL);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF (((l90gdObjectWidth # 0) &amp; (l90gdObjectHeight # 0)) &amp; (((this.f90width # l90gdObjectWidth) OR (this.f90height # l90gdObjectHeight)))) THEN
            jm90setWidth9019090hI9090cRectangle(this.f90layerInfo, l90gdObjectWidth);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90setHeight9019090hI9090cRectangle(this.f90layerInfo, l90gdObjectHeight);
            IF jr90exc # NIL THEN RETURN NIL END;
        ELSE
            jm90setWidth9019090hI9090cRectangle(this.f90layerInfo, this.f90width);
            IF jr90exc # NIL THEN RETURN NIL END;
            jm90setHeight9019090hI9090cRectangle(this.f90layerInfo, this.f90height);
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        l90rectangle := GDCustomGameLayerFactory9090u90init9039090hOFF(this.jself, l90gdObject, l90scaleX, l90scaleY);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90gameLayer := GDCustomGameLayer9090new90159090hIOOOOOAOTAOAOOAO2OOZ(l90layoutIndex, jm90getInstance9019090hI9090cAnimationInterfaceFactoryInterface(this.f90primitiveDrawingAnimationFactory, 0), this.f90gameLayerList, this.f90gameLayerDestroyedList, this.f90behaviorList, RemoteInfo9090sget90REMOTE90INFO(), this.f90groupInterface, l90name, this.f90animationInterfaceFactoryInterfaceArray, this.f90proceduralAnimationInterfaceFactoryInterfaceArray, l90rectangle, this.f90rectangleArrayOfArrays, l90gdObject, jm90create9009090h9090cGDAnimationBehaviorBaseFactory(this.f90animationBehaviorFactory), this.f90resetAnimationBehavior);
        IF jr90exc # NIL THEN RETURN NIL END;
        IF jm90hasCollisionMask9009090h9090cGDCustomGameLayer(l90gameLayer) THEN
            jm90setCollidableInferface9019090hO9090cGDCustomGameLayer(l90gameLayer, GDCustomMaskCollidableBehavior9090new9029090hOZ(l90collidableBehavior, TRUE));
            IF jr90exc # NIL THEN RETURN NIL END;
        ELSE
            jm90setCollidableInferface9019090hO9090cGDCustomGameLayer(l90gameLayer, GDCustomCollidableBehavior9090new9029090hOZ(l90collidableBehavior, TRUE));
            IF jr90exc # NIL THEN RETURN NIL END;
        END;
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90gameLayer;
    RETURN NIL;
END m90create9069090pITOFFO90rO;
(*jparams GDCustomGameLayerFactory__m_init_3__pOFF_rO GDObject,_,_*)
PROCEDURE (VAR this: GDCustomGameLayerFactoryDesc) m90init9039090pOFF90rO*(l90gdObject: Object; l90scaleX: REAL; l90scaleY: REAL): Object;
  VAR
    l90rectangle: Object;
BEGIN
        jm90updateScale9029090hFF9090cGDObject(l90gdObject, l90scaleX, l90scaleY);
        IF jr90exc # NIL THEN RETURN NIL END;
        l90rectangle := Rectangle9090new9039090hOII(jgetf90ZERO90ZERO9090cPointFactory(PointFactory9090s90getInstance9009090h()), jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getWidth9009090h9090cRectangle(this.f90layerInfo)))) * l90scaleX))), jr90d2i(((jr90d2f(jr90d(jr90d2f(jm90getHeight9009090h9090cRectangle(this.f90layerInfo)))) * l90scaleY))));
        IF jr90exc # NIL THEN RETURN NIL END;
        RETURN l90rectangle;
    RETURN NIL;
END m90init9039090pOFF90rO;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
