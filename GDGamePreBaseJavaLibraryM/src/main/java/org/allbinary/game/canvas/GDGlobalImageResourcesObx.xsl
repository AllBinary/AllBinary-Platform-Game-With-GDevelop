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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGlobalImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GDGlobalSpecialAnimationImageResources extends SpecialAnimation*)
TYPE
  GDGlobalSpecialAnimationImageResources* = POINTER TO RECORD (SpecialAnimation)
    f_imageCopyUtil*: Object
    f_imageScaleUtil*: Object
    f_imageCache*: Object
    f_gdResources*: Object
    f_animationInterfaceFactoryInterfaceFactory*: Object
    f_platformAssetManager*: Object
  END
VAR
  GDGlobalSpecialAnimationImageResources__sinit: BOOLEAN
  GDGlobalSpecialAnimationImageResources__sv_instance*: Object
PROCEDURE GDGlobalSpecialAnimationImageResources__sget_instance*(): Object; BEGIN GDGlobalSpecialAnimationImageResources__clinit(); RETURN GDGlobalSpecialAnimationImageResources__sv_instance END GDGlobalSpecialAnimationImageResources__sget_instance;
PROCEDURE GDGlobalSpecialAnimationImageResources__sset_instance*(v: Object): Object; BEGIN GDGlobalSpecialAnimationImageResources__clinit(); GDGlobalSpecialAnimationImageResources__sv_instance := v; RETURN v END GDGlobalSpecialAnimationImageResources__sset_instance;
PROCEDURE GDGlobalSpecialAnimationImageResources__clinit*();
BEGIN
    IF GDGlobalSpecialAnimationImageResources__sinit THEN RETURN END
    GDGlobalSpecialAnimationImageResources__sinit := TRUE
    SpecialAnimation__clinit()
    GDGlobalSpecialAnimationImageResources__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GDGlobalSpecialAnimationImageResources__clinit;
PROCEDURE GDGlobalSpecialAnimationImageResources__initFields*(this: GDGlobalSpecialAnimationImageResources);
BEGIN
    this.f_imageCopyUtil := ImageCopyUtil__s_getInstance_0__h()
    this.f_imageScaleUtil := ImageScaleUtil__s_getInstance_0__h()
    this.f_imageCache := ImageCacheFactory__s_getInstance_0__h()
    this.f_gdResources := GDResources__s_getInstance_0__h()
    this.f_animationInterfaceFactoryInterfaceFactory := GDGlobalSpecialAnimationResources__s_getInstance_0__h()
    this.f_platformAssetManager := PlatformAssetManager__s_getInstance_0__h()
END GDGlobalSpecialAnimationImageResources__initFields;
PROCEDURE GDGlobalSpecialAnimationImageResources__s_getInstanceOrCreate_0__p*(): Object;
BEGIN
    GDGlobalSpecialAnimationImageResources__clinit()
        IF (GDGlobalSpecialAnimationImageResources__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GDGlobalSpecialAnimationImageResources__sget_instance() := GDGlobalSpecialAnimationImageResources__new_0__h()
        END
        RETURN jcast_GDGlobalSpecialAnimationImageResources(GDGlobalSpecialAnimationImageResources__sget_instance())
    RETURN NIL
END GDGlobalSpecialAnimationImageResources__s_getInstanceOrCreate_0__p;
PROCEDURE GDGlobalSpecialAnimationImageResources__s_getInstance_0__p*(): Object;
BEGIN
    GDGlobalSpecialAnimationImageResources__clinit()
        RETURN jcast_GDGlobalSpecialAnimationImageResources(GDGlobalSpecialAnimationImageResources__sget_instance())
    RETURN NIL
END GDGlobalSpecialAnimationImageResources__s_getInstance_0__p;
PROCEDURE GDGlobalSpecialAnimationImageResources__init_0__p*(this: GDGlobalSpecialAnimationImageResources);
  VAR
    l_pointFactory: Object
    l_hashTable: Object
    l_scale: REAL
    l_size: INT32
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GDGlobalSpecialAnimationImageResources__initFields(this)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
        l_pointFactory := PointFactory__s_getInstance_0__h()
        l_hashTable := jm_getHashtableP_0__h__cImageCache(this.f_imageCache)
        l_scale := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
        
END GDGlobalSpecialAnimationImageResources__init_0__p;
PROCEDURE GDGlobalSpecialAnimationImageResources__new_0__p*(): Object;
  VAR this: GDGlobalSpecialAnimationImageResources
BEGIN
    GDGlobalSpecialAnimationImageResources__clinit()
    NEW(this)
    GDGlobalSpecialAnimationImageResources__init_0__p(this)
    RETURN this
END GDGlobalSpecialAnimationImageResources__new_0__p;
(*jparams GDGlobalSpecialAnimationImageResources__m_validateSprites_3__pTATAO_rV String,_,_*)
PROCEDURE (this: GDGlobalSpecialAnimationImageResources) m_validateSprites_3__pTATAO_rV*(l_name: Object; l_resourceArray: JObjArray; l_imageArray: JObjArray);
  VAR
    l_commonSeps: Object
    l_size: INT32
    l_image: Object
    l_index: INT32
BEGIN
        l_commonSeps := CommonSeps__s_getInstance_0__h()
        l_size := jr_alen(l_imageArray)
        
        l_index := 0
        WHILE (l_index &lt; l_size) DO
            l_image := l_imageArray.a[l_index]
            IF ((jm_getWidth_0__h__cImage(l_image) &gt; jm_getHeight_0__h__cImage(l_image)) &amp; (jr_irem(jm_getWidth_0__h__cImage(l_image), jm_getHeight_0__h__cImage(l_image)) # 0)) THEN
                jm_put_4__hTOTO__cLogUtil(this.f_logUtil, jm_toString_0__h__cStringMaker(jm_appendint_1__hI__cStringMaker(jm_append_1__hT__cStringMaker(jm_appendint_1__hI__cStringMaker(jm_append_1__hT__cStringMaker(jm_appendint_1__hI__cStringMaker(StringMaker__new_0__h(), l_index), l_name), jm_getWidth_0__h__cImage(l_image)), jgetf_COLON__cCommonSeps(l_commonSeps)), jm_getHeight_0__h__cImage(l_image))), this, jgetf_PROCESS__cCommonStrings(this.f_commonStrings), Exception__new_0__h())
            END
            l_index := l_index + 1
        END
END m_validateSprites_3__pTATAO_rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
