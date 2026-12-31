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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.animation.image*)

(*jclass GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory*)
TYPE
  GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* = POINTER TO RECORD (BaseResourceAnimationInterfaceFactoryInterfaceFactory)
    f_pointFactory*: Object
    f_specialAnimationResources*: Object
    f_scale*: REAL
    f_NaN*: INT32
    f_angleIncrement*: INT32
    f_sequenceArray*: JIntArray
  END
VAR
  GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit: BOOLEAN
PROCEDURE GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit*();
BEGIN
    IF GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit THEN RETURN END
    GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit := TRUE
    BaseResourceAnimationInterfaceFactoryInterfaceFactory__clinit()
END GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit;
PROCEDURE GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields*(this: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_specialAnimationResources := GDGlobalSpecialAnimationResources__s_getInstance_0__h()
    this.f_scale := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
    this.f_NaN := 0
    this.f_angleIncrement := 1
    this.f_sequenceArray := jr_putInt(jr_newIntArray(1), 0, (-1))
END GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields;
PROCEDURE GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0__p*(this: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
        BaseResourceAnimationInterfaceFactoryInterfaceFactory__init_4__hTOOO(this, jr_str("Game Image Animations"), jm_createHashtable_0__h__cStdUtil(StdUtil__s_getInstance_0__h()), jm_createHashtable_0__h__cStdUtil(StdUtil__s_getInstance_0__h()), jm_createHashtable_0__h__cStdUtil(StdUtil__s_getInstance_0__h()))
        GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields(this)
END GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0__p;
PROCEDURE GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0__p*(): Object;
  VAR this: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
BEGIN
    GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit()
    NEW(this)
    GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0__p(this)
    RETURN this
END GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0__p;
PROCEDURE (this: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_init_1__pI_rV*(l_level: INT32);
BEGIN
        GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_init_2__hOI(this, ImageCacheFactory__s_getInstance_0__h(), l_level)
END m_init_1__pI_rV;
(*jparams GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_2__pOI_rV ImageCache,_*)
PROCEDURE (this: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_init_2__pOI_rV*(l_imageCache: Object; l_level: INT32);
  VAR
    l_e: Object
    jres_N77283: JAny
    jexc_N77283: Object
    jtbrk_N77283: BOOLEAN
    jtcont_N77283: BOOLEAN
  PROCEDURE jtry_N77283();
  BEGIN
  END jtry_N77283;
BEGIN
        IF GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_isInitialized_0__h(this) THEN
            RETURN
        END
        jtbrk_N77283 := FALSE; jtcont_N77283 := FALSE; jres_N77283 := NIL
        PCALL(jres_N77283, jtry_N77283)
        IF jres_N77283 # NIL THEN
            jexc_N77283 := jr_excObj(jres_N77283)
            IF jisa_Exception(jexc_N77283) THEN
                l_e := jexc_N77283
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N77283)
            END
        END
        GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__super_init_1__hI(this, l_level)
END m_init_2__pOI_rV;
PROCEDURE (this: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_isLoadingLevel_1__pI_rZ*(l_level: INT32): BOOLEAN;
BEGIN
        IF (l_level = jm_getLevel_0__h__cResourceLoadingLevel(jgetf_LOAD_GAME__cResourceLoadingLevelFactory(ResourceLoadingLevelFactory__s_getInstance_0__h()))) THEN
            RETURN TRUE
        ELSE
            RETURN GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__super_isLoadingLevel_1__hI(this, l_level)
        END
    RETURN FALSE
END m_isLoadingLevel_1__pI_rZ;
PROCEDURE (this: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_isFeature_0__p_rZ*(): BOOLEAN;
  VAR
    l_features: Object
BEGIN
        l_features := Features__s_getInstance_0__h()
        IF ((jm_isFeature_1__hO__cFeatures(l_features, jgetf_IMAGE_GRAPHICS__cGraphicsFeatureFactory(GraphicsFeatureFactory__s_getInstance_0__h())) &amp; jm_isFeature_1__hO__cFeatures(l_features, jgetf_IMAGE_TO_ARRAY_GRAPHICS__cGraphicsFeatureFactory(GraphicsFeatureFactory__s_getInstance_0__h()))) &amp; (~jm_isDefault_1__hO__cFeatures(l_features, jgetf_OPENGL__cOpenGLFeatureFactory(OpenGLFeatureFactory__s_getInstance_0__h())))) THEN
            RETURN TRUE
        ELSE
            RETURN FALSE
        END
    RETURN FALSE
END m_isFeature_0__p_rZ;
PROCEDURE (this: GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addRectangles_0__p_rV*();
BEGIN
END m_addRectangles_0__p_rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
