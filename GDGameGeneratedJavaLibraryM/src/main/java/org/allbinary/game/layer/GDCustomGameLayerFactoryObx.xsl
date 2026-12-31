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
  GDCustomGameLayerFactory* = POINTER TO RECORD (GDGameLayerFactory)
    f_primitiveDrawingAnimationFactory*: Object
    f_width*: INT32
    f_height*: INT32
  END
VAR
  GDCustomGameLayerFactory__sinit: BOOLEAN
PROCEDURE GDCustomGameLayerFactory__clinit*();
BEGIN
    IF GDCustomGameLayerFactory__sinit THEN RETURN END
    GDCustomGameLayerFactory__sinit := TRUE
    GDGameLayerFactory__clinit()
END GDCustomGameLayerFactory__clinit;
PROCEDURE GDCustomGameLayerFactory__initFields*(this: GDCustomGameLayerFactory);
BEGIN
END GDCustomGameLayerFactory__initFields;
PROCEDURE GDCustomGameLayerFactory__init_10__pOOOAOOAOAOOAO2O*(this: GDCustomGameLayerFactory; l_primitiveDrawingAnimationFactory: Object; l_gameLayerList: Object; l_gameLayerDestroyedList: Object; l_groupInterface: JObjArray; l_behaviorList: Object; l_animationInterfaceFactoryInterfaceArray: JObjArray; l_proceduralAnimationInterfaceFactoryInterfaceArray: JObjArray; l_layerInfo: Object; l_rectangleArrayOfArrays: JObjArray; l_animationBehaviorFactory: Object);
BEGIN
        GDGameLayerFactory__init_10__hOOAOOAOAOOAO2OZ(this, l_gameLayerList, l_gameLayerDestroyedList, l_groupInterface, l_behaviorList, l_animationInterfaceFactoryInterfaceArray, l_proceduralAnimationInterfaceFactoryInterfaceArray, l_layerInfo, l_rectangleArrayOfArrays, l_animationBehaviorFactory, TRUE)
        GDCustomGameLayerFactory__initFields(this)
        this.f_primitiveDrawingAnimationFactory := l_primitiveDrawingAnimationFactory
        this.f_width := jm_getWidth_0__h__cRectangle(l_layerInfo)
        this.f_height := jm_getHeight_0__h__cRectangle(l_layerInfo)
END GDCustomGameLayerFactory__init_10__pOOOAOOAOAOOAO2O;
PROCEDURE GDCustomGameLayerFactory__new_10__pOOOAOOAOAOOAO2O*(l_primitiveDrawingAnimationFactory: Object; l_gameLayerList: Object; l_gameLayerDestroyedList: Object; l_groupInterface: JObjArray; l_behaviorList: Object; l_animationInterfaceFactoryInterfaceArray: JObjArray; l_proceduralAnimationInterfaceFactoryInterfaceArray: JObjArray; l_layerInfo: Object; l_rectangleArrayOfArrays: JObjArray; l_animationBehaviorFactory: Object): Object;
  VAR this: GDCustomGameLayerFactory
BEGIN
    GDCustomGameLayerFactory__clinit()
    NEW(this)
    GDCustomGameLayerFactory__init_10__pOOOAOOAOAOOAO2O(this, l_primitiveDrawingAnimationFactory, l_gameLayerList, l_gameLayerDestroyedList, l_groupInterface, l_behaviorList, l_animationInterfaceFactoryInterfaceArray, l_proceduralAnimationInterfaceFactoryInterfaceArray, l_layerInfo, l_rectangleArrayOfArrays, l_animationBehaviorFactory)
    RETURN this
END GDCustomGameLayerFactory__new_10__pOOOAOOAOAOOAO2O;
(*jparams GDCustomGameLayerFactory__m_create_6__pITOFFO_rO _,String,GDObject,_,_,GDConditionWithGroupActions*)
PROCEDURE (this: GDCustomGameLayerFactory) m_create_6__pITOFFO_rO*(l_layoutIndex: INT32; l_name: Object; l_gdObject: Object; l_scaleX: REAL; l_scaleY: REAL; l_collidableBehavior: Object): Object;
  VAR
    l_stringUtil: Object
    l_gdObjectWidth: INT32
    l_gdObjectHeight: INT32
    l_rectangle: Object
    l_gameLayer: Object
BEGIN
        IF (~jm_startsWith_1__hT__cString(l_name, jgetf_name__cGDObject(l_gdObject))) THEN
            l_stringUtil := StringUtil__s_getInstance_0__h()
            jm_put_4__hTOTO__cLogUtil(this.f_logUtil, jm_toString_0__h__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(jm_appendint_1__hI__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(StringMaker__new_0__h(), l_name), jr_str(" 0GDObject name: ")), jgetf_name__cGDObject(l_gdObject)), jr_str(" animationInterfaceFactoryInterfaceArray size: ")), jr_alen(this.f_animationInterfaceFactoryInterfaceArray)), jr_str(" animationInterfaceFactoryInterfaceArray[0]: ")), jm_toString_1__hO__cStringUtil(l_stringUtil, this.f_animationInterfaceFactoryInterfaceArray.a[0]))), this, jr_str("create"), Exception__new_0__h())
        END
        l_gdObjectWidth := jm_Width_1__hN__cGDObject(l_gdObject, NIL)
        l_gdObjectHeight := jm_Height_1__hN__cGDObject(l_gdObject, NIL)
        IF (((l_gdObjectWidth # 0) &amp; (l_gdObjectHeight # 0)) &amp; (((this.f_width # l_gdObjectWidth) OR (this.f_height # l_gdObjectHeight)))) THEN
            jm_setWidth_1__hI__cRectangle(this.f_layerInfo, l_gdObjectWidth)
            jm_setHeight_1__hI__cRectangle(this.f_layerInfo, l_gdObjectHeight)
        ELSE
            jm_setWidth_1__hI__cRectangle(this.f_layerInfo, this.f_width)
            jm_setHeight_1__hI__cRectangle(this.f_layerInfo, this.f_height)
        END
        l_rectangle := GDCustomGameLayerFactory__u_init_3__hOFF(this, l_gdObject, l_scaleX, l_scaleY)
        l_gameLayer := GDCustomGameLayer__new_15__hIOOOOOAOTAOAOOAO2OOZ(l_layoutIndex, jm_getInstance_1__hI__cAnimationInterfaceFactoryInterface(this.f_primitiveDrawingAnimationFactory, 0), this.f_gameLayerList, this.f_gameLayerDestroyedList, this.f_behaviorList, RemoteInfo__sget_REMOTE_INFO(), this.f_groupInterface, l_name, this.f_animationInterfaceFactoryInterfaceArray, this.f_proceduralAnimationInterfaceFactoryInterfaceArray, l_rectangle, this.f_rectangleArrayOfArrays, l_gdObject, jm_create_0__h__cGDAnimationBehaviorBaseFactory(this.f_animationBehaviorFactory), this.f_resetAnimationBehavior)
        IF jm_hasCollisionMask_0__h__cGDCustomGameLayer(l_gameLayer) THEN
            jm_setCollidableInferface_1__hO__cGDCustomGameLayer(l_gameLayer, GDCustomMaskCollidableBehavior__new_2__hOZ(l_collidableBehavior, TRUE))
        ELSE
            jm_setCollidableInferface_1__hO__cGDCustomGameLayer(l_gameLayer, GDCustomCollidableBehavior__new_2__hOZ(l_collidableBehavior, TRUE))
        END
        RETURN l_gameLayer
    RETURN NIL
END m_create_6__pITOFFO_rO;
(*jparams GDCustomGameLayerFactory__m_init_3__pOFF_rO GDObject,_,_*)
PROCEDURE (this: GDCustomGameLayerFactory) m_init_3__pOFF_rO*(l_gdObject: Object; l_scaleX: REAL; l_scaleY: REAL): Object;
  VAR
    l_rectangle: Object
BEGIN
        jm_updateScale_2__hFF__cGDObject(l_gdObject, l_scaleX, l_scaleY)
        l_rectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(PointFactory__s_getInstance_0__h()), jr_d2i(((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cRectangle(this.f_layerInfo)))) * l_scaleX))), jr_d2i(((jr_d2f(jr_d(jr_d2f(jm_getHeight_0__h__cRectangle(this.f_layerInfo)))) * l_scaleY))))
        RETURN l_rectangle
    RETURN NIL
END m_init_3__pOFF_rO;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
