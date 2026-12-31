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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.animation.image*)

(*jclass GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory*)
TYPE
  GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* = POINTER TO RECORD (BaseResourceAnimationInterfaceFactoryInterfaceFactory)
    f_pointFactory*: Object
    f_specialAnimationResources*: Object
    f_scale*: REAL
    f_halfScale*: REAL
    f_scaleTouchButtons*: REAL
    f_animationScale*: INT32
  END
VAR
  GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit: BOOLEAN
PROCEDURE GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit*();
BEGIN
    IF GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit THEN RETURN END
    GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit := TRUE
    BaseResourceAnimationInterfaceFactoryInterfaceFactory__clinit()
END GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit;
PROCEDURE GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields*(this: GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_specialAnimationResources := GD0SpecialAnimationResources__s_getInstance_0__h()
    this.f_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
    this.f_halfScale := ((this.f_scale) / jr_d2f(jr_d(2.0S0)))
    this.f_scaleTouchButtons := 1.0S0
    this.f_animationScale := 1
END GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields;
PROCEDURE GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_3__pOOO*(this: GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory; l_hashtable: Object; l_rectangleHashtable: Object; l_rectangleArrayHashtable: Object);
BEGIN
        BaseResourceAnimationInterfaceFactoryInterfaceFactory__init_4__hTOOO(this, jr_str("Game Image Animations"), l_hashtable, l_rectangleHashtable, l_rectangleArrayHashtable)
        GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields(this)
END GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_3__pOOO;
PROCEDURE GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_3__pOOO*(l_hashtable: Object; l_rectangleHashtable: Object; l_rectangleArrayHashtable: Object): Object;
  VAR this: GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
BEGIN
    GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit()
    NEW(this)
    GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_3__pOOO(this, l_hashtable, l_rectangleHashtable, l_rectangleArrayHashtable)
    RETURN this
END GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_3__pOOO;
PROCEDURE (this: GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_init_1__pI_rV*(l_level: INT32);
BEGIN
        GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_init_2__hOI(this, ImageCacheFactory__s_getInstance_0__h(), l_level)
END m_init_1__pI_rV;
(*jparams GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_2__pOI_rV ImageCache,_*)
PROCEDURE (this: GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_init_2__pOI_rV*(l_imageCache: Object; l_level: INT32);
  VAR
    l_NaN: INT32
    l_angleIncrement: INT32
    l_e: Object
    jres_N76675: JAny
    jexc_N76675: Object
    jtbrk_N76675: BOOLEAN
    jtcont_N76675: BOOLEAN
  PROCEDURE jtry_N76675();
  BEGIN
            l_NaN := 0
            l_angleIncrement := 1
  END jtry_N76675;
BEGIN
        IF GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_isInitialized_0__h(this) THEN
            RETURN
        END
        jtbrk_N76675 := FALSE; jtcont_N76675 := FALSE; jres_N76675 := NIL
        PCALL(jres_N76675, jtry_N76675)
        IF jres_N76675 # NIL THEN
            jexc_N76675 := jr_excObj(jres_N76675)
            IF jisa_Exception(jexc_N76675) THEN
                l_e := jexc_N76675
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N76675)
            END
        END
        GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__super_init_1__hI(this, l_level)
END m_init_2__pOI_rV;
PROCEDURE (this: GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_isLoadingLevel_1__pI_rZ*(l_level: INT32): BOOLEAN;
BEGIN
        IF (l_level = 1) THEN
            RETURN TRUE
        END
        RETURN FALSE
    RETURN FALSE
END m_isLoadingLevel_1__pI_rZ;
PROCEDURE (this: GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_isFeature_0__p_rZ*(): BOOLEAN;
  VAR
    l_features: Object
    l_graphicsFeatureFactory: Object
    l_openGLFeatureFactory: Object
BEGIN
        l_features := Features__s_getInstance_0__h()
        l_graphicsFeatureFactory := GraphicsFeatureFactory__s_getInstance_0__h()
        l_openGLFeatureFactory := OpenGLFeatureFactory__s_getInstance_0__h()
        IF (((jm_isFeature_1__hO__cFeatures(l_features, jgetf_IMAGE_GRAPHICS__cGraphicsFeatureFactory(l_graphicsFeatureFactory)) &amp; jm_isFeature_1__hO__cFeatures(l_features, jgetf_IMAGE_TO_ARRAY_GRAPHICS__cGraphicsFeatureFactory(l_graphicsFeatureFactory))) &amp; jm_isDefault_1__hO__cFeatures(l_features, jgetf_OPENGL__cOpenGLFeatureFactory(l_openGLFeatureFactory))) &amp; ((jm_isFeature_1__hO__cFeatures(l_features, jgetf_OPENGL_2D_AND_3D__cOpenGLFeatureFactory(l_openGLFeatureFactory)) OR jm_isFeature_1__hO__cFeatures(l_features, jgetf_OPENGL_3D__cOpenGLFeatureFactory(l_openGLFeatureFactory))))) THEN
            RETURN TRUE
        ELSE
            RETURN FALSE
        END
    RETURN FALSE
END m_isFeature_0__p_rZ;
PROCEDURE (this: GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addRectangles_0__p_rV*();
BEGIN
END m_addRectangles_0__p_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.animation.image*)

(*jclass GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory*)
TYPE
  GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* = POINTER TO RECORD (BaseResourceAnimationInterfaceFactoryInterfaceFactory)
    f_pointFactory*: Object
    f_specialAnimationResources*: Object
    f_scale*: REAL
    f_halfScale*: REAL
    f_scaleTouchButtons*: REAL
    f_animationScale*: INT32
  END
VAR
  GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit: BOOLEAN
PROCEDURE GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit*();
BEGIN
    IF GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit THEN RETURN END
    GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit := TRUE
    BaseResourceAnimationInterfaceFactoryInterfaceFactory__clinit()
END GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit;
PROCEDURE GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields*(this: GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_specialAnimationResources := GD1SpecialAnimationResources__s_getInstance_0__h()
    this.f_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
    this.f_halfScale := ((this.f_scale) / jr_d2f(jr_d(2.0S0)))
    this.f_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
    this.f_animationScale := 1
END GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields;
PROCEDURE GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_3__pOOO*(this: GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory; l_hashtable: Object; l_rectangleHashtable: Object; l_rectangleArrayHashtable: Object);
BEGIN
        BaseResourceAnimationInterfaceFactoryInterfaceFactory__init_4__hTOOO(this, jr_str("Game Image Animations"), l_hashtable, l_rectangleHashtable, l_rectangleArrayHashtable)
        GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields(this)
END GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_3__pOOO;
PROCEDURE GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_3__pOOO*(l_hashtable: Object; l_rectangleHashtable: Object; l_rectangleArrayHashtable: Object): Object;
  VAR this: GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
BEGIN
    GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit()
    NEW(this)
    GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_3__pOOO(this, l_hashtable, l_rectangleHashtable, l_rectangleArrayHashtable)
    RETURN this
END GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_3__pOOO;
PROCEDURE (this: GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_init_1__pI_rV*(l_level: INT32);
BEGIN
        GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_init_2__hOI(this, ImageCacheFactory__s_getInstance_0__h(), l_level)
END m_init_1__pI_rV;
(*jparams GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_2__pOI_rV ImageCache,_*)
PROCEDURE (this: GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_init_2__pOI_rV*(l_imageCache: Object; l_level: INT32);
  VAR
    l_NaN: INT32
    l_angleIncrement: INT32
    l_e: Object
    jres_N76486: JAny
    jexc_N76486: Object
    jtbrk_N76486: BOOLEAN
    jtcont_N76486: BOOLEAN
  PROCEDURE jtry_N76486();
  BEGIN
            l_NaN := 0
            l_angleIncrement := 1
  END jtry_N76486;
BEGIN
        IF GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_isInitialized_0__h(this) THEN
            RETURN
        END
        jtbrk_N76486 := FALSE; jtcont_N76486 := FALSE; jres_N76486 := NIL
        PCALL(jres_N76486, jtry_N76486)
        IF jres_N76486 # NIL THEN
            jexc_N76486 := jr_excObj(jres_N76486)
            IF jisa_Exception(jexc_N76486) THEN
                l_e := jexc_N76486
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N76486)
            END
        END
        GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__super_init_1__hI(this, l_level)
END m_init_2__pOI_rV;
PROCEDURE (this: GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_isLoadingLevel_1__pI_rZ*(l_level: INT32): BOOLEAN;
BEGIN
        IF (l_level = 1) THEN
            RETURN TRUE
        END
        RETURN FALSE
    RETURN FALSE
END m_isLoadingLevel_1__pI_rZ;
PROCEDURE (this: GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_isFeature_0__p_rZ*(): BOOLEAN;
  VAR
    l_features: Object
    l_graphicsFeatureFactory: Object
    l_openGLFeatureFactory: Object
BEGIN
        l_features := Features__s_getInstance_0__h()
        l_graphicsFeatureFactory := GraphicsFeatureFactory__s_getInstance_0__h()
        l_openGLFeatureFactory := OpenGLFeatureFactory__s_getInstance_0__h()
        IF (((jm_isFeature_1__hO__cFeatures(l_features, jgetf_IMAGE_GRAPHICS__cGraphicsFeatureFactory(l_graphicsFeatureFactory)) &amp; jm_isFeature_1__hO__cFeatures(l_features, jgetf_IMAGE_TO_ARRAY_GRAPHICS__cGraphicsFeatureFactory(l_graphicsFeatureFactory))) &amp; jm_isDefault_1__hO__cFeatures(l_features, jgetf_OPENGL__cOpenGLFeatureFactory(l_openGLFeatureFactory))) &amp; ((jm_isFeature_1__hO__cFeatures(l_features, jgetf_OPENGL_2D_AND_3D__cOpenGLFeatureFactory(l_openGLFeatureFactory)) OR jm_isFeature_1__hO__cFeatures(l_features, jgetf_OPENGL_3D__cOpenGLFeatureFactory(l_openGLFeatureFactory))))) THEN
            RETURN TRUE
        ELSE
            RETURN FALSE
        END
    RETURN FALSE
END m_isFeature_0__p_rZ;
PROCEDURE (this: GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addRectangles_0__p_rV*();
BEGIN
END m_addRectangles_0__p_rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
