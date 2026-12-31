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
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutTouchImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationTouchImageResources extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationTouchImageResources* = POINTER TO RECORD (SpecialAnimation)
    f_imageCopyUtil*: Object
    f_imageScaleUtil*: Object
    f_imageCache*: Object
    f_gdResources*: Object
    f_animationInterfaceFactoryInterfaceFactory*: Object
  END
VAR
  GD0SpecialAnimationTouchImageResources__sinit: BOOLEAN
  GD0SpecialAnimationTouchImageResources__sv_instance*: Object
PROCEDURE GD0SpecialAnimationTouchImageResources__sget_instance*(): Object; BEGIN GD0SpecialAnimationTouchImageResources__clinit(); RETURN GD0SpecialAnimationTouchImageResources__sv_instance END GD0SpecialAnimationTouchImageResources__sget_instance;
PROCEDURE GD0SpecialAnimationTouchImageResources__sset_instance*(v: Object): Object; BEGIN GD0SpecialAnimationTouchImageResources__clinit(); GD0SpecialAnimationTouchImageResources__sv_instance := v; RETURN v END GD0SpecialAnimationTouchImageResources__sset_instance;
PROCEDURE GD0SpecialAnimationTouchImageResources__clinit*();
BEGIN
    IF GD0SpecialAnimationTouchImageResources__sinit THEN RETURN END
    GD0SpecialAnimationTouchImageResources__sinit := TRUE
    SpecialAnimation__clinit()
    GD0SpecialAnimationTouchImageResources__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0SpecialAnimationTouchImageResources__clinit;
PROCEDURE GD0SpecialAnimationTouchImageResources__initFields*(this: GD0SpecialAnimationTouchImageResources);
BEGIN
    this.f_imageCopyUtil := ImageCopyUtil__s_getInstance_0__h()
    this.f_imageScaleUtil := ImageScaleUtil__s_getInstance_0__h()
    this.f_imageCache := ImageCacheFactory__s_getInstance_0__h()
    this.f_gdResources := GDResources__s_getInstance_0__h()
    this.f_animationInterfaceFactoryInterfaceFactory := GD0SpecialAnimationResources__s_getInstance_0__h()
END GD0SpecialAnimationTouchImageResources__initFields;
PROCEDURE GD0SpecialAnimationTouchImageResources__s_getInstanceOrCreate_0__p*(): Object;
BEGIN
    GD0SpecialAnimationTouchImageResources__clinit()
        IF (GD0SpecialAnimationTouchImageResources__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0SpecialAnimationTouchImageResources__sget_instance() := GD0SpecialAnimationTouchImageResources__new_0__h()
        END
        RETURN jcast_GD0SpecialAnimationTouchImageResources(GD0SpecialAnimationTouchImageResources__sget_instance())
    RETURN NIL
END GD0SpecialAnimationTouchImageResources__s_getInstanceOrCreate_0__p;
PROCEDURE GD0SpecialAnimationTouchImageResources__s_getInstance_0__p*(): Object;
BEGIN
    GD0SpecialAnimationTouchImageResources__clinit()
        RETURN jcast_GD0SpecialAnimationTouchImageResources(GD0SpecialAnimationTouchImageResources__sget_instance())
    RETURN NIL
END GD0SpecialAnimationTouchImageResources__s_getInstance_0__p;
PROCEDURE GD0SpecialAnimationTouchImageResources__init_0__p*(this: GD0SpecialAnimationTouchImageResources);
  VAR
    l_pointFactory: Object
    l_hashTable: Object
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_size: INT32
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD0SpecialAnimationTouchImageResources__initFields(this)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
        l_pointFactory := PointFactory__s_getInstance_0__h()
        l_hashTable := jm_getHashtableP_0__h__cImageCache(this.f_imageCache)
        l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
        l_scaleLayout := 1
        l_scaleTouchButtons := 1.0S0
        
END GD0SpecialAnimationTouchImageResources__init_0__p;
PROCEDURE GD0SpecialAnimationTouchImageResources__new_0__p*(): Object;
  VAR this: GD0SpecialAnimationTouchImageResources
BEGIN
    GD0SpecialAnimationTouchImageResources__clinit()
    NEW(this)
    GD0SpecialAnimationTouchImageResources__init_0__p(this)
    RETURN this
END GD0SpecialAnimationTouchImageResources__new_0__p;
(*jparams GD0SpecialAnimationTouchImageResources__m_validateSprites_3__pTATAO_rV String,_,_*)
PROCEDURE (this: GD0SpecialAnimationTouchImageResources) m_validateSprites_3__pTATAO_rV*(l_name: Object; l_resourceArray: JObjArray; l_imageArray: JObjArray);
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

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationTouchImageResources extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationTouchImageResources* = POINTER TO RECORD (SpecialAnimation)
    f_imageCopyUtil*: Object
    f_imageScaleUtil*: Object
    f_imageCache*: Object
    f_gdResources*: Object
    f_animationInterfaceFactoryInterfaceFactory*: Object
  END
VAR
  GD1SpecialAnimationTouchImageResources__sinit: BOOLEAN
  GD1SpecialAnimationTouchImageResources__sv_instance*: Object
PROCEDURE GD1SpecialAnimationTouchImageResources__sget_instance*(): Object; BEGIN GD1SpecialAnimationTouchImageResources__clinit(); RETURN GD1SpecialAnimationTouchImageResources__sv_instance END GD1SpecialAnimationTouchImageResources__sget_instance;
PROCEDURE GD1SpecialAnimationTouchImageResources__sset_instance*(v: Object): Object; BEGIN GD1SpecialAnimationTouchImageResources__clinit(); GD1SpecialAnimationTouchImageResources__sv_instance := v; RETURN v END GD1SpecialAnimationTouchImageResources__sset_instance;
PROCEDURE GD1SpecialAnimationTouchImageResources__clinit*();
BEGIN
    IF GD1SpecialAnimationTouchImageResources__sinit THEN RETURN END
    GD1SpecialAnimationTouchImageResources__sinit := TRUE
    SpecialAnimation__clinit()
    GD1SpecialAnimationTouchImageResources__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1SpecialAnimationTouchImageResources__clinit;
PROCEDURE GD1SpecialAnimationTouchImageResources__initFields*(this: GD1SpecialAnimationTouchImageResources);
BEGIN
    this.f_imageCopyUtil := ImageCopyUtil__s_getInstance_0__h()
    this.f_imageScaleUtil := ImageScaleUtil__s_getInstance_0__h()
    this.f_imageCache := ImageCacheFactory__s_getInstance_0__h()
    this.f_gdResources := GDResources__s_getInstance_0__h()
    this.f_animationInterfaceFactoryInterfaceFactory := GD1SpecialAnimationResources__s_getInstance_0__h()
END GD1SpecialAnimationTouchImageResources__initFields;
PROCEDURE GD1SpecialAnimationTouchImageResources__s_getInstanceOrCreate_0__p*(): Object;
BEGIN
    GD1SpecialAnimationTouchImageResources__clinit()
        IF (GD1SpecialAnimationTouchImageResources__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1SpecialAnimationTouchImageResources__sget_instance() := GD1SpecialAnimationTouchImageResources__new_0__h()
        END
        RETURN jcast_GD1SpecialAnimationTouchImageResources(GD1SpecialAnimationTouchImageResources__sget_instance())
    RETURN NIL
END GD1SpecialAnimationTouchImageResources__s_getInstanceOrCreate_0__p;
PROCEDURE GD1SpecialAnimationTouchImageResources__s_getInstance_0__p*(): Object;
BEGIN
    GD1SpecialAnimationTouchImageResources__clinit()
        RETURN jcast_GD1SpecialAnimationTouchImageResources(GD1SpecialAnimationTouchImageResources__sget_instance())
    RETURN NIL
END GD1SpecialAnimationTouchImageResources__s_getInstance_0__p;
PROCEDURE GD1SpecialAnimationTouchImageResources__init_0__p*(this: GD1SpecialAnimationTouchImageResources);
  VAR
    l_pointFactory: Object
    l_hashTable: Object
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_size: INT32
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD1SpecialAnimationTouchImageResources__initFields(this)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
        l_pointFactory := PointFactory__s_getInstance_0__h()
        l_hashTable := jm_getHashtableP_0__h__cImageCache(this.f_imageCache)
        l_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
        l_scaleLayout := 1
        l_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
        
END GD1SpecialAnimationTouchImageResources__init_0__p;
PROCEDURE GD1SpecialAnimationTouchImageResources__new_0__p*(): Object;
  VAR this: GD1SpecialAnimationTouchImageResources
BEGIN
    GD1SpecialAnimationTouchImageResources__clinit()
    NEW(this)
    GD1SpecialAnimationTouchImageResources__init_0__p(this)
    RETURN this
END GD1SpecialAnimationTouchImageResources__new_0__p;
(*jparams GD1SpecialAnimationTouchImageResources__m_validateSprites_3__pTATAO_rV String,_,_*)
PROCEDURE (this: GD1SpecialAnimationTouchImageResources) m_validateSprites_3__pTATAO_rV*(l_name: Object; l_resourceArray: JObjArray; l_imageArray: JObjArray);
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
