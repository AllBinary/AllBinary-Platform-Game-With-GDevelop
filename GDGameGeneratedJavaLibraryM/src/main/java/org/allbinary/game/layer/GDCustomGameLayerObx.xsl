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
  GDCustomGameLayer* = POINTER TO RECORD (GDGameLayer)
    f_basicGeographicMapUtil*: Object
    f_gdBehaviorUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_groupCommonFactory*: Object
    f_scale*: REAL
  END
VAR
  GDCustomGameLayer__sinit: BOOLEAN
PROCEDURE GDCustomGameLayer__clinit*();
BEGIN
    IF GDCustomGameLayer__sinit THEN RETURN END
    GDCustomGameLayer__sinit := TRUE
    GDGameLayer__clinit()
END GDCustomGameLayer__clinit;
PROCEDURE GDCustomGameLayer__initFields*(this: GDCustomGameLayer);
BEGIN
    this.f_basicGeographicMapUtil := BasicGeographicMapUtil__s_getInstance_0__h()
    this.f_gdBehaviorUtil := GDBehaviorUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_groupCommonFactory := GroupCommonFactory__s_getInstance_0__h()
END GDCustomGameLayer__initFields;
PROCEDURE GDCustomGameLayer__init_15__pIOOOOOAOTAOAOOAO2OOZ*(this: GDCustomGameLayer; l_layoutIndex: INT32; l_primitiveDrawing: Object; l_gameLayerList: Object; l_gameLayerDestroyedList: Object; l_behaviorList: Object; l_remoteInfo: Object; l_groupInterface: JObjArray; l_gdName: Object; l_animationInterfaceFactoryInterfaceArray: JObjArray; l_proceduralAnimationInterfaceFactoryInterfaceArray: JObjArray; l_layerInfo: Object; l_rectangleArrayOfArrays: JObjArray; l_gdObject: Object; l_animationBehavior: Object; l_resetAnimationBehavior: BOOLEAN);
  VAR
    l_features: Object
    l_openGLFeatureFactory: Object
    l_isThreed: BOOLEAN
BEGIN
        GDGameLayer__init_16__hOOOOOOAOTAOAOOAO2OOOZ(this, l_primitiveDrawing, l_gameLayerList, l_gameLayerDestroyedList, l_behaviorList, VelocityProperties__new_2__hII(9600, 9600), l_remoteInfo, l_groupInterface, l_gdName, l_animationInterfaceFactoryInterfaceArray, l_proceduralAnimationInterfaceFactoryInterfaceArray, l_layerInfo, l_rectangleArrayOfArrays, ViewPosition__s_getInstanceD_0__h(), l_gdObject, l_animationBehavior, l_resetAnimationBehavior)
        GDCustomGameLayer__initFields(this)
        l_features := Features__s_getInstance_0__h()
        l_openGLFeatureFactory := OpenGLFeatureFactory__s_getInstance_0__h()
        l_isThreed := FALSE
        IF (jm_isFeature_1__hO__cFeatures(l_features, jgetf_OPENGL_2D_AND_3D__cOpenGLFeatureFactory(l_openGLFeatureFactory)) OR jm_isFeature_1__hO__cFeatures(l_features, jgetf_OPENGL_3D__cOpenGLFeatureFactory(l_openGLFeatureFactory))) THEN
            l_isThreed := TRUE
        END
        IF (l_layoutIndex = 0) THEN
            GDCustomGameLayer__u_handleLayout0_0__h(this)
            this.f_scale := jm_getScaleThreed_1__hF__cGDConfig(GDConfig__s_getInstance_0__h(), jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h()))
        END
        IF (l_layoutIndex = 1) THEN
            GDCustomGameLayer__u_handleLayout1_0__h(this)
            this.f_scale := jm_getScaleThreed_1__hF__cGDConfig(GDConfig__s_getInstance_0__h(), jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h()))
        END
END GDCustomGameLayer__init_15__pIOOOOOAOTAOAOOAO2OOZ;
PROCEDURE GDCustomGameLayer__new_15__pIOOOOOAOTAOAOOAO2OOZ*(l_layoutIndex: INT32; l_primitiveDrawing: Object; l_gameLayerList: Object; l_gameLayerDestroyedList: Object; l_behaviorList: Object; l_remoteInfo: Object; l_groupInterface: JObjArray; l_gdName: Object; l_animationInterfaceFactoryInterfaceArray: JObjArray; l_proceduralAnimationInterfaceFactoryInterfaceArray: JObjArray; l_layerInfo: Object; l_rectangleArrayOfArrays: JObjArray; l_gdObject: Object; l_animationBehavior: Object; l_resetAnimationBehavior: BOOLEAN): Object;
  VAR this: GDCustomGameLayer
BEGIN
    GDCustomGameLayer__clinit()
    NEW(this)
    GDCustomGameLayer__init_15__pIOOOOOAOTAOAOOAO2OOZ(this, l_layoutIndex, l_primitiveDrawing, l_gameLayerList, l_gameLayerDestroyedList, l_behaviorList, l_remoteInfo, l_groupInterface, l_gdName, l_animationInterfaceFactoryInterfaceArray, l_proceduralAnimationInterfaceFactoryInterfaceArray, l_layerInfo, l_rectangleArrayOfArrays, l_gdObject, l_animationBehavior, l_resetAnimationBehavior)
    RETURN this
END GDCustomGameLayer__new_15__pIOOOOOAOTAOAOOAO2OOZ;
PROCEDURE (this: GDCustomGameLayer) m_onMeasure_0__p_rV*();
  VAR
    l_textInterface: Object
BEGIN
        l_textInterface := (jcast_TextInterface(this.f_initIndexedAnimationInterfaceArrayP.a[0]))
        jgetf_width__cGDObject(this.f_gdObject) := jr_d2i(((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cTextInterface(l_textInterface)))) / this.f_scale)))
        jgetf_height__cGDObject(this.f_gdObject) := jm_getFontHeight_0__h__cTextInterface(l_textInterface)
        GDCustomGameLayer__u_setWidth_1__hI(this, jgetf_width__cGDObject(this.f_gdObject))
        GDCustomGameLayer__u_setHeight_1__hI(this, jgetf_height__cGDObject(this.f_gdObject))
END m_onMeasure_0__p_rV;
PROCEDURE (this: GDCustomGameLayer) m_upp_0__p_rV*();
BEGIN
END m_upp_0__p_rV;
PROCEDURE (this: GDCustomGameLayer) m_leftp_0__p_rV*();
BEGIN
END m_leftp_0__p_rV;
PROCEDURE (this: GDCustomGameLayer) m_rightp_0__p_rV*();
BEGIN
END m_rightp_0__p_rV;
PROCEDURE (this: GDCustomGameLayer) m_reset_0__p_rV*();
BEGIN
END m_reset_0__p_rV;
PROCEDURE (this: GDCustomGameLayer) m_terrainMove_4__pAOAOII_rV*(l_geographicMapInterfaceArray: JObjArray; l_geographicMapCellTypeArray: JObjArray; l_dx: INT32; l_dy: INT32);
BEGIN
END m_terrainMove_4__pAOAOII_rV;
(*jparams GDCustomGameLayer__m_terrainEvent_5__pIIAOAOO_rV _,_,_,_,GeographicMapCellPosition*)
PROCEDURE (this: GDCustomGameLayer) m_terrainEvent_5__pIIAOAOO_rV*(l_dx: INT32; l_dy: INT32; l_geographicMapInterfaceArray: JObjArray; l_geographicMapCellTypeArray: JObjArray; l_geographicMapCellPosition: Object);
BEGIN
END m_terrainEvent_5__pIIAOAOO_rV;
PROCEDURE (this: GDCustomGameLayer) m_setValue_1__pI_rV*(l_value: INT32);
BEGIN
        jm_setValue_1__hI__cGDSliderAnimationBehavior((jcast_GDSliderAnimationBehavior(jm_getAnimationBehavior_0__h__cGDTwodBehavior(GDCustomGameLayer__u_getDimensionalBehavior_0__h(this)))), l_value)
END m_setValue_1__pI_rV;
PROCEDURE (this: GDCustomGameLayer) m_Value_0__p_rI*(): INT32;
BEGIN
        RETURN jm_Value_0__h__cGDSliderAnimationBehavior((jcast_GDSliderAnimationBehavior(jm_getAnimationBehavior_0__h__cGDTwodBehavior(GDCustomGameLayer__u_getDimensionalBehavior_0__h(this)))))
    RETURN 0
END m_Value_0__p_rI;
PROCEDURE (this: GDCustomGameLayer) m_handleLayout0_0__p_rV*();
BEGIN
END m_handleLayout0_0__p_rV;
PROCEDURE (this: GDCustomGameLayer) m_handleLayout1_0__p_rV*();
BEGIN
END m_handleLayout1_0__p_rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
