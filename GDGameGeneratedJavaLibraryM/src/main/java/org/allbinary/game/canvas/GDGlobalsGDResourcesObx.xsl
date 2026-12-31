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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalsGDResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGlobalsGDResources extends SpecialAnimation*)
TYPE
  GDGlobalsGDResources* = POINTER TO RECORD (SpecialAnimation)
    f_basicColorUtil*: Object
    f_pointFactory*: Object
    f_smallBasicColorCacheFactory*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_gdExtensionGDNodes*: Object
    f_specialAnimationResources*: Object
    f_animationInterfaceFactoryInterfaceFactory*: Object
  END
VAR
  GDGlobalsGDResources__sinit: BOOLEAN
  GDGlobalsGDResources__sv_instance*: Object
PROCEDURE GDGlobalsGDResources__sget_instance*(): Object; BEGIN GDGlobalsGDResources__clinit(); RETURN GDGlobalsGDResources__sv_instance END GDGlobalsGDResources__sget_instance;
PROCEDURE GDGlobalsGDResources__sset_instance*(v: Object): Object; BEGIN GDGlobalsGDResources__clinit(); GDGlobalsGDResources__sv_instance := v; RETURN v END GDGlobalsGDResources__sset_instance;
PROCEDURE GDGlobalsGDResources__clinit*();
BEGIN
    IF GDGlobalsGDResources__sinit THEN RETURN END
    GDGlobalsGDResources__sinit := TRUE
    SpecialAnimation__clinit()
    GDGlobalsGDResources__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GDGlobalsGDResources__clinit;
PROCEDURE GDGlobalsGDResources__initFields*(this: GDGlobalsGDResources);
BEGIN
    this.f_basicColorUtil := BasicColorUtil__s_getInstance_0__h()
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_smallBasicColorCacheFactory := SmallBasicColorCacheFactory__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_gdExtensionGDNodes := GDExtensionGDNodes__s_getInstance_0__h()
    this.f_specialAnimationResources := GDGlobalSpecialAnimationResources__s_getInstance_0__h()
    this.f_animationInterfaceFactoryInterfaceFactory := GDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0__h()
END GDGlobalsGDResources__initFields;
PROCEDURE GDGlobalsGDResources__s_getInstanceOrCreate_0__p*(): Object;
BEGIN
    GDGlobalsGDResources__clinit()
        IF (GDGlobalsGDResources__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GDGlobalsGDResources__sget_instance() := GDGlobalsGDResources__new_0__h()
        END
        RETURN jcast_GDGlobalsGDResources(GDGlobalsGDResources__sget_instance())
    RETURN NIL
END GDGlobalsGDResources__s_getInstanceOrCreate_0__p;
PROCEDURE GDGlobalsGDResources__s_getInstance_0__p*(): Object;
BEGIN
    GDGlobalsGDResources__clinit()
        RETURN jcast_GDGlobalsGDResources(GDGlobalsGDResources__sget_instance())
    RETURN NIL
END GDGlobalsGDResources__s_getInstance_0__p;
PROCEDURE GDGlobalsGDResources__init_0__p*(this: GDGlobalsGDResources);
  VAR
    l_features: Object
    l_openGLFeatureFactory: Object
    l_isThreed: BOOLEAN
    l_scale: REAL
    l_colorAsInt: INT32
    l_basicColor: Object
    l_size: INT32
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GDGlobalsGDResources__initFields(this)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_START__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
        l_features := Features__s_getInstance_0__h()
        l_openGLFeatureFactory := OpenGLFeatureFactory__s_getInstance_0__h()
        l_isThreed := FALSE
        IF (jm_isFeature_1__hO__cFeatures(l_features, jgetf_OPENGL_2D_AND_3D__cOpenGLFeatureFactory(l_openGLFeatureFactory)) OR jm_isFeature_1__hO__cFeatures(l_features, jgetf_OPENGL_3D__cOpenGLFeatureFactory(l_openGLFeatureFactory))) THEN
            l_isThreed := TRUE
        END
        jm_init_1__hI__cGDGameGlobalGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(this.f_animationInterfaceFactoryInterfaceFactory, (-1))
        l_scale := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
        l_colorAsInt := 0
        
        l_size := 0
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_END__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
END GDGlobalsGDResources__init_0__p;
PROCEDURE GDGlobalsGDResources__new_0__p*(): Object;
  VAR this: GDGlobalsGDResources
BEGIN
    GDGlobalsGDResources__clinit()
    NEW(this)
    GDGlobalsGDResources__init_0__p(this)
    RETURN this
END GDGlobalsGDResources__new_0__p;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
