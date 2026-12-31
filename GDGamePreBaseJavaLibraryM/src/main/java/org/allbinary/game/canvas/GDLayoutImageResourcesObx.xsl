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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDLayoutImageResources</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0SpecialAnimationImageResources extends SpecialAnimation*)
TYPE
  GD0SpecialAnimationImageResources* = POINTER TO RECORD (SpecialAnimation)
    f_imageCopyUtil*: Object
    f_imageScaleUtil*: Object
    f_imageCache*: Object
    f_gdResources*: Object
    f_platformAssetManager*: Object
    f_animationInterfaceFactoryInterfaceFactory*: Object
    f_EnemyImageArrayList*: Object
    f_Invader1Rectangle*: Object
    f_Invader1ImageArray*: JObjArray
    f_Invader1ResourceArray*: JObjArray
    f_Invader2Rectangle*: Object
    f_Invader2ImageArray*: JObjArray
    f_Invader2ResourceArray*: JObjArray
    f_Invader3Rectangle*: Object
    f_Invader3ImageArray*: JObjArray
    f_Invader3ResourceArray*: JObjArray
    f_ShipRectangle*: Object
    f_ShipImageArray*: JObjArray
    f_ShipResourceArray*: JObjArray
    f_BackgroundRectangle*: Object
    f_BackgroundImageArray*: JObjArray
    f_BackgroundResourceArray*: JObjArray
    f_BulletRectangle*: Object
    f_BulletImageArray*: JObjArray
    f_BulletResourceArray*: JObjArray
    f_LeftRectangle*: Object
    f_LeftImageArray*: JObjArray
    f_LeftResourceArray*: JObjArray
    f_RightRectangle*: Object
    f_RightImageArray*: JObjArray
    f_RightResourceArray*: JObjArray
    f_FireRectangle*: Object
    f_FireImageArray*: JObjArray
    f_FireResourceArray*: JObjArray
    f_ScoreTEXTRectangle*: Object
    f_ScoreNUMRectangle*: Object
    f_UFORectangle*: Object
    f_UFOImageArray*: JObjArray
    f_UFOResourceArray*: JObjArray
    f_BombRectangle*: Object
    f_BombImageArray*: JObjArray
    f_BombResourceArray*: JObjArray
    f_CountRectangle*: Object
    f_BombTextNUMRectangle*: Object
    f_BaseRectangle*: Object
    f_BaseImageArray*: JObjArray
    f_BaseResourceArray*: JObjArray
  END
VAR
  GD0SpecialAnimationImageResources__sinit: BOOLEAN
  GD0SpecialAnimationImageResources__sv_instance*: Object
PROCEDURE GD0SpecialAnimationImageResources__sget_instance*(): Object; BEGIN GD0SpecialAnimationImageResources__clinit(); RETURN GD0SpecialAnimationImageResources__sv_instance END GD0SpecialAnimationImageResources__sget_instance;
PROCEDURE GD0SpecialAnimationImageResources__sset_instance*(v: Object): Object; BEGIN GD0SpecialAnimationImageResources__clinit(); GD0SpecialAnimationImageResources__sv_instance := v; RETURN v END GD0SpecialAnimationImageResources__sset_instance;
PROCEDURE GD0SpecialAnimationImageResources__clinit*();
BEGIN
    IF GD0SpecialAnimationImageResources__sinit THEN RETURN END
    GD0SpecialAnimationImageResources__sinit := TRUE
    SpecialAnimation__clinit()
    GD0SpecialAnimationImageResources__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0SpecialAnimationImageResources__clinit;
PROCEDURE GD0SpecialAnimationImageResources__initFields*(this: GD0SpecialAnimationImageResources);
BEGIN
    this.f_imageCopyUtil := ImageCopyUtil__s_getInstance_0__h()
    this.f_imageScaleUtil := ImageScaleUtil__s_getInstance_0__h()
    this.f_imageCache := ImageCacheFactory__s_getInstance_0__h()
    this.f_gdResources := GDResources__s_getInstance_0__h()
    this.f_platformAssetManager := PlatformAssetManager__s_getInstance_0__h()
    this.f_animationInterfaceFactoryInterfaceFactory := GD0SpecialAnimationResources__s_getInstance_0__h()
    this.f_EnemyImageArrayList := BasicArrayListD__new_0__h()
END GD0SpecialAnimationImageResources__initFields;
PROCEDURE GD0SpecialAnimationImageResources__s_getInstanceOrCreate_0__p*(): Object;
BEGIN
    GD0SpecialAnimationImageResources__clinit()
        IF (GD0SpecialAnimationImageResources__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0SpecialAnimationImageResources__sget_instance() := GD0SpecialAnimationImageResources__new_0__h()
        END
        RETURN jcast_GD0SpecialAnimationImageResources(GD0SpecialAnimationImageResources__sget_instance())
    RETURN NIL
END GD0SpecialAnimationImageResources__s_getInstanceOrCreate_0__p;
PROCEDURE GD0SpecialAnimationImageResources__s_getInstance_0__p*(): Object;
BEGIN
    GD0SpecialAnimationImageResources__clinit()
        RETURN jcast_GD0SpecialAnimationImageResources(GD0SpecialAnimationImageResources__sget_instance())
    RETURN NIL
END GD0SpecialAnimationImageResources__s_getInstance_0__p;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_getEnemyWidth_1__pI_rI*(l_createIndex: INT32): INT32;
BEGIN
        RETURN (jm_getWidth_0__h__cImage(jr_elemObjArray((jr_toObjArray(jm_get_1__hI__cBasicArrayList(this.f_EnemyImageArrayList, l_createIndex))), 0)))
    RETURN 0
END m_getEnemyWidth_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_getEnemyHeight_1__pI_rI*(l_createIndex: INT32): INT32;
BEGIN
        RETURN (jm_getHeight_0__h__cImage(jr_elemObjArray((jr_toObjArray(jm_get_1__hI__cBasicArrayList(this.f_EnemyImageArrayList, l_createIndex))), 0)))
    RETURN 0
END m_getEnemyHeight_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_Invader1Width_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getWidth_0__h__cImage(this.f_Invader1ImageArray.a[l_index])
    RETURN 0
END m_Invader1Width_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_Invader1Height_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getHeight_0__h__cImage(this.f_Invader1ImageArray.a[l_index])
    RETURN 0
END m_Invader1Height_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_Invader2Width_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getWidth_0__h__cImage(this.f_Invader2ImageArray.a[l_index])
    RETURN 0
END m_Invader2Width_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_Invader2Height_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getHeight_0__h__cImage(this.f_Invader2ImageArray.a[l_index])
    RETURN 0
END m_Invader2Height_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_Invader3Width_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getWidth_0__h__cImage(this.f_Invader3ImageArray.a[l_index])
    RETURN 0
END m_Invader3Width_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_Invader3Height_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getHeight_0__h__cImage(this.f_Invader3ImageArray.a[l_index])
    RETURN 0
END m_Invader3Height_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_ShipWidth_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getWidth_0__h__cImage(this.f_ShipImageArray.a[l_index])
    RETURN 0
END m_ShipWidth_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_ShipHeight_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getHeight_0__h__cImage(this.f_ShipImageArray.a[l_index])
    RETURN 0
END m_ShipHeight_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_BackgroundWidth_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getWidth_0__h__cImage(this.f_BackgroundImageArray.a[l_index])
    RETURN 0
END m_BackgroundWidth_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_BackgroundHeight_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getHeight_0__h__cImage(this.f_BackgroundImageArray.a[l_index])
    RETURN 0
END m_BackgroundHeight_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_BulletWidth_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getWidth_0__h__cImage(this.f_BulletImageArray.a[l_index])
    RETURN 0
END m_BulletWidth_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_BulletHeight_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getHeight_0__h__cImage(this.f_BulletImageArray.a[l_index])
    RETURN 0
END m_BulletHeight_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_LeftWidth_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getWidth_0__h__cImage(this.f_LeftImageArray.a[l_index])
    RETURN 0
END m_LeftWidth_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_LeftHeight_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getHeight_0__h__cImage(this.f_LeftImageArray.a[l_index])
    RETURN 0
END m_LeftHeight_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_RightWidth_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getWidth_0__h__cImage(this.f_RightImageArray.a[l_index])
    RETURN 0
END m_RightWidth_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_RightHeight_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getHeight_0__h__cImage(this.f_RightImageArray.a[l_index])
    RETURN 0
END m_RightHeight_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_FireWidth_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getWidth_0__h__cImage(this.f_FireImageArray.a[l_index])
    RETURN 0
END m_FireWidth_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_FireHeight_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getHeight_0__h__cImage(this.f_FireImageArray.a[l_index])
    RETURN 0
END m_FireHeight_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_UFOWidth_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getWidth_0__h__cImage(this.f_UFOImageArray.a[l_index])
    RETURN 0
END m_UFOWidth_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_UFOHeight_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getHeight_0__h__cImage(this.f_UFOImageArray.a[l_index])
    RETURN 0
END m_UFOHeight_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_BombWidth_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getWidth_0__h__cImage(this.f_BombImageArray.a[l_index])
    RETURN 0
END m_BombWidth_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_BombHeight_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getHeight_0__h__cImage(this.f_BombImageArray.a[l_index])
    RETURN 0
END m_BombHeight_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_BaseWidth_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getWidth_0__h__cImage(this.f_BaseImageArray.a[l_index])
    RETURN 0
END m_BaseWidth_1__pI_rI;
PROCEDURE (this: GD0SpecialAnimationImageResources) m_BaseHeight_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getHeight_0__h__cImage(this.f_BaseImageArray.a[l_index])
    RETURN 0
END m_BaseHeight_1__pI_rI;
PROCEDURE GD0SpecialAnimationImageResources__init_0__p*(this: GD0SpecialAnimationImageResources);
  VAR
    l_pointFactory: Object
    l_hashTable: Object
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_size: INT32
    l_Invader1Image0: Object
    l_Invader2Image0: Object
    l_Invader3Image0: Object
    l_ShipImage0: Object
    l_BackgroundImage0: Object
    l_BulletImage0: Object
    l_LeftImage0: Object
    l_RightImage0: Object
    l_FireImage0: Object
    l_UFOImage0: Object
    l_BombImage0: Object
    l_BaseImage0: Object
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD0SpecialAnimationImageResources__initFields(this)
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
        l_pointFactory := PointFactory__s_getInstance_0__h()
        l_hashTable := jm_getHashtableP_0__h__cImageCache(this.f_imageCache)
        l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
        l_scaleLayout := 1
        l_scaleTouchButtons := 1.0S0
        
        this.f_Invader1ResourceArray := jr_putObj(jr_newObjArray(1), 0, jgetf_A18_25_SPACE_SHIPS_05__cGDResources(this.f_gdResources))
        l_Invader1Image0 := jm_getWithKey_1__hT__cImageCache(this.f_imageCache, this.f_Invader1ResourceArray.a[0])
        this.f_Invader1ImageArray := jr_putObj(jr_newObjArray(1), 0, l_Invader1Image0)
        jm_put_2__hTAO__cABHashtable(l_hashTable, jgetf_INVADER1_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_animationInterfaceFactoryInterfaceFactory), this.f_Invader1ImageArray)
        this.f_Invader1Rectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), jm_getWidth_0__h__cImage(this.f_Invader1ImageArray.a[0]), jm_getHeight_0__h__cImage(this.f_Invader1ImageArray.a[0]))
        this.f_Invader2ResourceArray := jr_putObj(jr_newObjArray(1), 0, jgetf_A18_25_SPACE_SHIPS_29__cGDResources(this.f_gdResources))
        l_Invader2Image0 := jm_getWithKey_1__hT__cImageCache(this.f_imageCache, this.f_Invader2ResourceArray.a[0])
        this.f_Invader2ImageArray := jr_putObj(jr_newObjArray(1), 0, l_Invader2Image0)
        jm_put_2__hTAO__cABHashtable(l_hashTable, jgetf_INVADER2_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_animationInterfaceFactoryInterfaceFactory), this.f_Invader2ImageArray)
        this.f_Invader2Rectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), jm_getWidth_0__h__cImage(this.f_Invader2ImageArray.a[0]), jm_getHeight_0__h__cImage(this.f_Invader2ImageArray.a[0]))
        this.f_Invader3ResourceArray := jr_putObj(jr_newObjArray(1), 0, jgetf_A18_25_SPACE_SHIPS_44__cGDResources(this.f_gdResources))
        l_Invader3Image0 := jm_getWithKey_1__hT__cImageCache(this.f_imageCache, this.f_Invader3ResourceArray.a[0])
        this.f_Invader3ImageArray := jr_putObj(jr_newObjArray(1), 0, l_Invader3Image0)
        jm_put_2__hTAO__cABHashtable(l_hashTable, jgetf_INVADER3_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_animationInterfaceFactoryInterfaceFactory), this.f_Invader3ImageArray)
        this.f_Invader3Rectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), jm_getWidth_0__h__cImage(this.f_Invader3ImageArray.a[0]), jm_getHeight_0__h__cImage(this.f_Invader3ImageArray.a[0]))
        this.f_ShipResourceArray := jr_putObj(jr_newObjArray(1), 0, jgetf_PLAYER_18_25_SPACE_SHIPS_46__cGDResources(this.f_gdResources))
        l_ShipImage0 := jm_getWithKey_1__hT__cImageCache(this.f_imageCache, this.f_ShipResourceArray.a[0])
        this.f_ShipImageArray := jr_putObj(jr_newObjArray(1), 0, l_ShipImage0)
        jm_put_2__hTAO__cABHashtable(l_hashTable, jgetf_SHIP_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_animationInterfaceFactoryInterfaceFactory), this.f_ShipImageArray)
        this.f_ShipRectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), jm_getWidth_0__h__cImage(this.f_ShipImageArray.a[0]), jm_getHeight_0__h__cImage(this.f_ShipImageArray.a[0]))
        this.f_BackgroundResourceArray := jr_putObj(jr_newObjArray(1), 0, jgetf_BG_2__cGDResources(this.f_gdResources))
        l_BackgroundImage0 := jm_getWithKey_1__hT__cImageCache(this.f_imageCache, this.f_BackgroundResourceArray.a[0])
        this.f_BackgroundImageArray := jr_putObj(jr_newObjArray(1), 0, l_BackgroundImage0)
        jm_put_2__hTAO__cABHashtable(l_hashTable, jgetf_BACKGROUND_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_animationInterfaceFactoryInterfaceFactory), this.f_BackgroundImageArray)
        this.f_BackgroundRectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), jm_getWidth_0__h__cImage(this.f_BackgroundImageArray.a[0]), jm_getHeight_0__h__cImage(this.f_BackgroundImageArray.a[0]))
        this.f_BulletResourceArray := jr_putObj(jr_newObjArray(1), 0, jgetf_LASER__cGDResources(this.f_gdResources))
        l_BulletImage0 := jm_getWithKey_1__hT__cImageCache(this.f_imageCache, this.f_BulletResourceArray.a[0])
        this.f_BulletImageArray := jr_putObj(jr_newObjArray(1), 0, l_BulletImage0)
        jm_put_2__hTAO__cABHashtable(l_hashTable, jgetf_BULLET_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_animationInterfaceFactoryInterfaceFactory), this.f_BulletImageArray)
        this.f_BulletRectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), jm_getWidth_0__h__cImage(this.f_BulletImageArray.a[0]), jm_getHeight_0__h__cImage(this.f_BulletImageArray.a[0]))
        this.f_LeftResourceArray := jr_putObj(jr_newObjArray(1), 0, jgetf_LEFT__cGDResources(this.f_gdResources))
        l_LeftImage0 := jm_getWithKey_1__hT__cImageCache(this.f_imageCache, this.f_LeftResourceArray.a[0])
        this.f_LeftImageArray := jr_putObj(jr_newObjArray(1), 0, l_LeftImage0)
        jm_put_2__hTAO__cABHashtable(l_hashTable, jgetf_LEFT_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_animationInterfaceFactoryInterfaceFactory), this.f_LeftImageArray)
        this.f_LeftRectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), jm_getWidth_0__h__cImage(this.f_LeftImageArray.a[0]), jm_getHeight_0__h__cImage(this.f_LeftImageArray.a[0]))
        this.f_RightResourceArray := jr_putObj(jr_newObjArray(1), 0, jgetf_RIGHT__cGDResources(this.f_gdResources))
        l_RightImage0 := jm_getWithKey_1__hT__cImageCache(this.f_imageCache, this.f_RightResourceArray.a[0])
        this.f_RightImageArray := jr_putObj(jr_newObjArray(1), 0, l_RightImage0)
        jm_put_2__hTAO__cABHashtable(l_hashTable, jgetf_RIGHT_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_animationInterfaceFactoryInterfaceFactory), this.f_RightImageArray)
        this.f_RightRectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), jm_getWidth_0__h__cImage(this.f_RightImageArray.a[0]), jm_getHeight_0__h__cImage(this.f_RightImageArray.a[0]))
        this.f_FireResourceArray := jr_putObj(jr_newObjArray(1), 0, jgetf_FIRE__cGDResources(this.f_gdResources))
        l_FireImage0 := jm_getWithKey_1__hT__cImageCache(this.f_imageCache, this.f_FireResourceArray.a[0])
        this.f_FireImageArray := jr_putObj(jr_newObjArray(1), 0, l_FireImage0)
        jm_put_2__hTAO__cABHashtable(l_hashTable, jgetf_FIRE_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_animationInterfaceFactoryInterfaceFactory), this.f_FireImageArray)
        this.f_FireRectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), jm_getWidth_0__h__cImage(this.f_FireImageArray.a[0]), jm_getHeight_0__h__cImage(this.f_FireImageArray.a[0]))
        this.f_ScoreTEXTRectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), 0, 0)
        this.f_ScoreNUMRectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), 0, 0)
        this.f_UFOResourceArray := jr_putObj(jr_newObjArray(1), 0, jgetf_SPACESTATION_002__cGDResources(this.f_gdResources))
        l_UFOImage0 := jm_getWithKey_1__hT__cImageCache(this.f_imageCache, this.f_UFOResourceArray.a[0])
        this.f_UFOImageArray := jr_putObj(jr_newObjArray(1), 0, l_UFOImage0)
        jm_put_2__hTAO__cABHashtable(l_hashTable, jgetf_UFO_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_animationInterfaceFactoryInterfaceFactory), this.f_UFOImageArray)
        this.f_UFORectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), jm_getWidth_0__h__cImage(this.f_UFOImageArray.a[0]), jm_getHeight_0__h__cImage(this.f_UFOImageArray.a[0]))
        this.f_BombResourceArray := jr_putObj(jr_newObjArray(1), 0, jgetf_BOMB__cGDResources(this.f_gdResources))
        l_BombImage0 := jm_getWithKey_1__hT__cImageCache(this.f_imageCache, this.f_BombResourceArray.a[0])
        this.f_BombImageArray := jr_putObj(jr_newObjArray(1), 0, l_BombImage0)
        jm_put_2__hTAO__cABHashtable(l_hashTable, jgetf_BOMB_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_animationInterfaceFactoryInterfaceFactory), this.f_BombImageArray)
        this.f_BombRectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), jm_getWidth_0__h__cImage(this.f_BombImageArray.a[0]), jm_getHeight_0__h__cImage(this.f_BombImageArray.a[0]))
        this.f_CountRectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), 0, 0)
        this.f_BombTextNUMRectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), 0, 0)
        this.f_BaseResourceArray := jr_putObj(jr_newObjArray(1), 0, jgetf_BASE__cGDResources(this.f_gdResources))
        l_BaseImage0 := jm_getWithKey_1__hT__cImageCache(this.f_imageCache, this.f_BaseResourceArray.a[0])
        this.f_BaseImageArray := jr_putObj(jr_newObjArray(1), 0, l_BaseImage0)
        jm_put_2__hTAO__cABHashtable(l_hashTable, jgetf_BASE_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_animationInterfaceFactoryInterfaceFactory), this.f_BaseImageArray)
        this.f_BaseRectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), jm_getWidth_0__h__cImage(this.f_BaseImageArray.a[0]), jm_getHeight_0__h__cImage(this.f_BaseImageArray.a[0]))
        jm_add_1__hAO__cBasicArrayList(this.f_EnemyImageArrayList, this.f_Invader1ImageArray)
        jm_add_1__hAO__cBasicArrayList(this.f_EnemyImageArrayList, this.f_Invader2ImageArray)
        jm_add_1__hAO__cBasicArrayList(this.f_EnemyImageArrayList, this.f_Invader3ImageArray)
END GD0SpecialAnimationImageResources__init_0__p;
PROCEDURE GD0SpecialAnimationImageResources__new_0__p*(): Object;
  VAR this: GD0SpecialAnimationImageResources
BEGIN
    GD0SpecialAnimationImageResources__clinit()
    NEW(this)
    GD0SpecialAnimationImageResources__init_0__p(this)
    RETURN this
END GD0SpecialAnimationImageResources__new_0__p;
(*jparams GD0SpecialAnimationImageResources__m_validateSprites_3__pTATAO_rV String,_,_*)
PROCEDURE (this: GD0SpecialAnimationImageResources) m_validateSprites_3__pTATAO_rV*(l_name: Object; l_resourceArray: JObjArray; l_imageArray: JObjArray);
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
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>            END
            l_index := l_index + 1
        END
END m_validateSprites_3__pTATAO_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1SpecialAnimationImageResources extends SpecialAnimation*)
TYPE
  GD1SpecialAnimationImageResources* = POINTER TO RECORD (SpecialAnimation)
    f_imageCopyUtil*: Object
    f_imageScaleUtil*: Object
    f_imageCache*: Object
    f_gdResources*: Object
    f_platformAssetManager*: Object
    f_animationInterfaceFactoryInterfaceFactory*: Object
    f_BackgroundRectangle*: Object
    f_BackgroundImageArray*: JObjArray
    f_BackgroundResourceArray*: JObjArray
    f_TitleRectangle*: Object
    f_Instruction1Rectangle*: Object
    f_Instruction2Rectangle*: Object
    f_Instruction1bRectangle*: Object
  END
VAR
  GD1SpecialAnimationImageResources__sinit: BOOLEAN
  GD1SpecialAnimationImageResources__sv_instance*: Object
PROCEDURE GD1SpecialAnimationImageResources__sget_instance*(): Object; BEGIN GD1SpecialAnimationImageResources__clinit(); RETURN GD1SpecialAnimationImageResources__sv_instance END GD1SpecialAnimationImageResources__sget_instance;
PROCEDURE GD1SpecialAnimationImageResources__sset_instance*(v: Object): Object; BEGIN GD1SpecialAnimationImageResources__clinit(); GD1SpecialAnimationImageResources__sv_instance := v; RETURN v END GD1SpecialAnimationImageResources__sset_instance;
PROCEDURE GD1SpecialAnimationImageResources__clinit*();
BEGIN
    IF GD1SpecialAnimationImageResources__sinit THEN RETURN END
    GD1SpecialAnimationImageResources__sinit := TRUE
    SpecialAnimation__clinit()
    GD1SpecialAnimationImageResources__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1SpecialAnimationImageResources__clinit;
PROCEDURE GD1SpecialAnimationImageResources__initFields*(this: GD1SpecialAnimationImageResources);
BEGIN
    this.f_imageCopyUtil := ImageCopyUtil__s_getInstance_0__h()
    this.f_imageScaleUtil := ImageScaleUtil__s_getInstance_0__h()
    this.f_imageCache := ImageCacheFactory__s_getInstance_0__h()
    this.f_gdResources := GDResources__s_getInstance_0__h()
    this.f_platformAssetManager := PlatformAssetManager__s_getInstance_0__h()
    this.f_animationInterfaceFactoryInterfaceFactory := GD1SpecialAnimationResources__s_getInstance_0__h()
END GD1SpecialAnimationImageResources__initFields;
PROCEDURE GD1SpecialAnimationImageResources__s_getInstanceOrCreate_0__p*(): Object;
BEGIN
    GD1SpecialAnimationImageResources__clinit()
        IF (GD1SpecialAnimationImageResources__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1SpecialAnimationImageResources__sget_instance() := GD1SpecialAnimationImageResources__new_0__h()
        END
        RETURN jcast_GD1SpecialAnimationImageResources(GD1SpecialAnimationImageResources__sget_instance())
    RETURN NIL
END GD1SpecialAnimationImageResources__s_getInstanceOrCreate_0__p;
PROCEDURE GD1SpecialAnimationImageResources__s_getInstance_0__p*(): Object;
BEGIN
    GD1SpecialAnimationImageResources__clinit()
        RETURN jcast_GD1SpecialAnimationImageResources(GD1SpecialAnimationImageResources__sget_instance())
    RETURN NIL
END GD1SpecialAnimationImageResources__s_getInstance_0__p;
PROCEDURE (this: GD1SpecialAnimationImageResources) m_BackgroundWidth_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getWidth_0__h__cImage(this.f_BackgroundImageArray.a[l_index])
    RETURN 0
END m_BackgroundWidth_1__pI_rI;
PROCEDURE (this: GD1SpecialAnimationImageResources) m_BackgroundHeight_1__pI_rI*(l_index: INT32): INT32;
BEGIN
        RETURN jm_getHeight_0__h__cImage(this.f_BackgroundImageArray.a[l_index])
    RETURN 0
END m_BackgroundHeight_1__pI_rI;
PROCEDURE GD1SpecialAnimationImageResources__init_0__p*(this: GD1SpecialAnimationImageResources);
  VAR
    l_pointFactory: Object
    l_hashTable: Object
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_size: INT32
    l_BackgroundImage0: Object
BEGIN
        SpecialAnimation__init_1__hO(this, AnimationBehavior__s_getInstance_0__h())
        GD1SpecialAnimationImageResources__initFields(this)
        jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings))
        l_pointFactory := PointFactory__s_getInstance_0__h()
        l_hashTable := jm_getHashtableP_0__h__cImageCache(this.f_imageCache)
        l_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
        l_scaleLayout := 1
        l_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
        
        this.f_BackgroundResourceArray := jr_putObj(jr_newObjArray(1), 0, jgetf_BG_2__cGDResources(this.f_gdResources))
        l_BackgroundImage0 := jm_getWithKey_1__hT__cImageCache(this.f_imageCache, this.f_BackgroundResourceArray.a[0])
        this.f_BackgroundImageArray := jr_putObj(jr_newObjArray(1), 0, l_BackgroundImage0)
        jm_put_2__hTAO__cABHashtable(l_hashTable, jgetf_BACKGROUND_IMAGE_ARRAY_NAME__cGD1SpecialAnimationResources(this.f_animationInterfaceFactoryInterfaceFactory), this.f_BackgroundImageArray)
        this.f_BackgroundRectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), jm_getWidth_0__h__cImage(this.f_BackgroundImageArray.a[0]), jm_getHeight_0__h__cImage(this.f_BackgroundImageArray.a[0]))
        this.f_TitleRectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), 0, 0)
        this.f_Instruction1Rectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), 0, 0)
        this.f_Instruction2Rectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), 0, 0)
        this.f_Instruction1bRectangle := Rectangle__new_3__hOII(jgetf_ZERO_ZERO__cPointFactory(l_pointFactory), 0, 0)
END GD1SpecialAnimationImageResources__init_0__p;
PROCEDURE GD1SpecialAnimationImageResources__new_0__p*(): Object;
  VAR this: GD1SpecialAnimationImageResources
BEGIN
    GD1SpecialAnimationImageResources__clinit()
    NEW(this)
    GD1SpecialAnimationImageResources__init_0__p(this)
    RETURN this
END GD1SpecialAnimationImageResources__new_0__p;
(*jparams GD1SpecialAnimationImageResources__m_validateSprites_3__pTATAO_rV String,_,_*)
PROCEDURE (this: GD1SpecialAnimationImageResources) m_validateSprites_3__pTATAO_rV*(l_name: Object; l_resourceArray: JObjArray; l_imageArray: JObjArray);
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
