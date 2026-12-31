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
<xsl:when test="$index=0"><xsl:call-template name="fragment0"/><xsl:call-template name="fragment1"/><xsl:call-template name="fragment2"/><xsl:call-template name="fragment3"/><xsl:call-template name="fragment4"/><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=1"><xsl:call-template name="fragment6"/><xsl:call-template name="fragment7"/><xsl:call-template name="fragment8"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDGameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.animation.image*)

(*jclass GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory*)
TYPE
  GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* = POINTER TO RECORD (BaseResourceAnimationInterfaceFactoryInterfaceFactory)
    f_stringUtil*: Object
    f_pointFactory*: Object
    f_specialAnimationResources*: Object
    f_scale*: REAL
    f_halfScale*: REAL
    f_scaleTouchButtons*: REAL
    f_animationScale*: INT32
    f_NaN*: INT32
    f_angleIncrement*: INT32
    f_sequenceArray*: JIntArray
  END
VAR
  GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit: BOOLEAN
PROCEDURE GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit*();
BEGIN
    IF GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit THEN RETURN END
    GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit := TRUE
    BaseResourceAnimationInterfaceFactoryInterfaceFactory__clinit()
END GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit;
PROCEDURE GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields*(this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_specialAnimationResources := GD0SpecialAnimationResources__s_getInstance_0__h()
    this.f_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
    this.f_halfScale := ((this.f_scale) / jr_d2f(jr_d(2.0S0)))
    this.f_scaleTouchButtons := 1.0S0
    this.f_animationScale := 1
    this.f_NaN := 0
    this.f_angleIncrement := 1
    this.f_sequenceArray := jr_putInt(jr_newIntArray(1), 0, (-1))
END GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields;
PROCEDURE GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0__p*(this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
        BaseResourceAnimationInterfaceFactoryInterfaceFactory__init_4__hTOOO(this, jr_str("Game Image Animations"), jm_createHashtable_0__h__cStdUtil(StdUtil__s_getInstance_0__h()), jm_createHashtable_0__h__cStdUtil(StdUtil__s_getInstance_0__h()), jm_createHashtable_0__h__cStdUtil(StdUtil__s_getInstance_0__h()))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields(this)
END GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0__p;
PROCEDURE GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0__p*(): Object;
  VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
BEGIN
    GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit()
    NEW(this)
    GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0__p(this)
    RETURN this
END GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0__p;
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_init_1__pI_rV*(l_level: INT32);
BEGIN
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_init_2__hOI(this, ImageCacheFactory__s_getInstance_0__h(), l_level)
END m_init_1__pI_rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_2__pOI_rV ImageCache,_*)
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_init_2__pOI_rV*(l_imageCache: Object; l_level: INT32);
  VAR
    l_gameTickDisplayInfoSingleton: Object
    l_e: Object
    jres_N78555: JAny
    jexc_N78555: Object
    jtbrk_N78555: BOOLEAN
    jtcont_N78555: BOOLEAN
  PROCEDURE jtry_N78555();
  BEGIN
            l_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addInvader1SpriteAnimations_1__hO(this, l_imageCache)
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addInvader2SpriteAnimations_1__hO(this, l_imageCache)
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addInvader3SpriteAnimations_1__hO(this, l_imageCache)
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addShipSpriteAnimations_1__hO(this, l_imageCache)
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addBackgroundSpriteAnimations_1__hO(this, l_imageCache)
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addBulletSpriteAnimations_1__hO(this, l_imageCache)
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addLeftSpriteAnimations_1__hO(this, l_imageCache)
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRightSpriteAnimations_1__hO(this, l_imageCache)
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addFireSpriteAnimations_1__hO(this, l_imageCache)
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addScoreTEXTTextObjectAnimations_1__hO(this, l_imageCache)
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addScoreNUMTextObjectAnimations_1__hO(this, l_imageCache)
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addUFOSpriteAnimations_1__hO(this, l_imageCache)
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addBombSpriteAnimations_1__hO(this, l_imageCache)
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addCountTextObjectAnimations_1__hO(this, l_imageCache)
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addBombTextNUMTextObjectAnimations_1__hO(this, l_imageCache)
            GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addBaseSpriteAnimations_1__hO(this, l_imageCache)
            jm_init_1__hI__cGD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(GD0GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_3__hOOO(GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_getHashtable_0__h(this), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_getRectangleHashtable_0__h(this), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_getRectangleArrayOfArraysHashtable_0__h(this)), (-1))
  END jtry_N78555;
BEGIN
        IF GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_isInitialized_0__h(this) THEN
            RETURN
        END
        jtbrk_N78555 := FALSE; jtcont_N78555 := FALSE; jres_N78555 := NIL
        PCALL(jres_N78555, jtry_N78555)
        IF jres_N78555 # NIL THEN
            jexc_N78555 := jr_excObj(jres_N78555)
            IF jisa_Exception(jexc_N78555) THEN
                l_e := jexc_N78555
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N78555)
            END
        END
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__super_init_1__hI(this, l_level)
END m_init_2__pOI_rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addInvader1SpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addInvader1SpriteAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_Invader1ImageArray: JObjArray
    l_Invader1AnimationInterfaceFactoryInterfaceArray: JObjArray
    l_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_Invader1LayerInfo: Object
BEGIN
        l_Invader1ImageArray := jr_toObjArray(jm_get_1__hT__cABHashtable(jm_getHashtableP_0__h__cImageCache(l_imageCache), jgetf_INVADER1_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        IF (l_Invader1ImageArray = NIL) THEN
            jr_throw(Exception__new_1__hT(jr_str("Invader1ImageArray was null (This happens 1 time during the initial loading)")))
        ELSE
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_str("Invader1ImageArray found"), this, jgetf_INIT__cCommonStrings(this.f_commonStrings))
        END
        l_Invader1AnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, LazyImageRotationAnimationFactory__new_3__hIIO(1, 0, AllBinaryJ2SEImageRotationAnimationFactory__new_6__hOIIIOZ(l_Invader1ImageArray.a[0], jm_getWidth_0__h__cImage(l_Invader1ImageArray.a[0]), jm_getHeight_0__h__cImage(l_Invader1ImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement(this), IndexedAnimationBehaviorFactory__new_2__hII((-1), 1000), TRUE)))
        l_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_INVADER1_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_Invader1AnimationInterfaceFactoryInterfaceArray))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_INVADER1_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_Invader1ProceduralAnimationInterfaceFactoryInterfaceArray))
        l_Invader1LayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), jm_getHeight_0__h__cImage(l_Invader1ImageArray.a[0]), jm_getHeight_0__h__cImage(l_Invader1ImageArray.a[0]))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_INVADER1_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_Invader1LayerInfo)
END m_addInvader1SpriteAnimations_1__pO_rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addInvader2SpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addInvader2SpriteAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_Invader2ImageArray: JObjArray
    l_Invader2AnimationInterfaceFactoryInterfaceArray: JObjArray
    l_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_Invader2LayerInfo: Object
    l_rectangleArrayOfArrays: JObjArray
</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>    l_hackScale: REAL
    l_Invader21CollisionMask: Object
    l_index: INT32
    l_index2: INT32
BEGIN
        l_Invader2ImageArray := jr_toObjArray(jm_get_1__hT__cABHashtable(jm_getHashtableP_0__h__cImageCache(l_imageCache), jgetf_INVADER2_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        IF (l_Invader2ImageArray = NIL) THEN
            jr_throw(Exception__new_1__hT(jr_str("Invader2ImageArray was null (This happens 1 time during the initial loading)")))
        ELSE
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_str("Invader2ImageArray found"), this, jgetf_INIT__cCommonStrings(this.f_commonStrings))
        END
        l_Invader2AnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, LazyImageRotationAnimationFactory__new_3__hIIO(1, 1, AllBinaryJ2SEImageRotationAnimationFactory__new_6__hOIIIOZ(l_Invader2ImageArray.a[0], jm_getWidth_0__h__cImage(l_Invader2ImageArray.a[0]), jm_getHeight_0__h__cImage(l_Invader2ImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement(this), IndexedAnimationBehaviorFactory__new_2__hII(1, 1000), TRUE)))
        l_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_INVADER2_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_Invader2AnimationInterfaceFactoryInterfaceArray))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_INVADER2_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_Invader2ProceduralAnimationInterfaceFactoryInterfaceArray))
        l_Invader2LayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), jm_getHeight_0__h__cImage(l_Invader2ImageArray.a[0]), jm_getHeight_0__h__cImage(l_Invader2ImageArray.a[0]))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_INVADER2_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_Invader2LayerInfo)
        l_rectangleArrayOfArrays := jr_newObjArray2(1, 360)
        l_hackScale := this.f_scale
        l_Invader21CollisionMask := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, jr_d2i(((jr_d2f(jr_d(0.0S0)) * l_hackScale))), jr_d2i(((jr_d2f(jr_d(0.0S0)) * l_hackScale)))), jr_d2i(((jr_d2f(jr_d(jr_d2f(((48 - 0))))) * l_hackScale))), jr_d2i(((jr_d2f(jr_d(jr_d2f(((48 - 0))))) * l_hackScale))))
        l_index2 := 0
        WHILE (l_index2 &lt; 1) DO
            l_index := 0
        WHILE (l_index &lt; 360) DO
                l_rectangleArrayOfArrays.a[l_index2](JObjArray).a[l_index] := l_Invader21CollisionMask
            l_index := l_index + 1
            END
            l_index2 := l_index2 + 1
        END
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangleArrayOfArrays_2__hTAO2(this, jgetf_INVADER2_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_rectangleArrayOfArrays)
END m_addInvader2SpriteAnimations_1__pO_rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addInvader3SpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addInvader3SpriteAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_Invader3ImageArray: JObjArray
    l_Invader3AnimationInterfaceFactoryInterfaceArray: JObjArray
    l_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_Invader3LayerInfo: Object
    l_rectangleArrayOfArrays: JObjArray
    l_hackScale: REAL
    l_Invader31CollisionMask: Object
    l_index: INT32
    l_index2: INT32
BEGIN
        l_Invader3ImageArray := jr_toObjArray(jm_get_1__hT__cABHashtable(jm_getHashtableP_0__h__cImageCache(l_imageCache), jgetf_INVADER3_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        IF (l_Invader3ImageArray = NIL) THEN
            jr_throw(Exception__new_1__hT(jr_str("Invader3ImageArray was null (This happens 1 time during the initial loading)")))
        ELSE
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_str("Invader3ImageArray found"), this, jgetf_INIT__cCommonStrings(this.f_commonStrings))
        END
        l_Invader3AnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, LazyImageRotationAnimationFactory__new_3__hIIO(1, 2, AllBinaryJ2SEImageRotationAnimationFactory__new_6__hOIIIOZ(l_Invader3ImageArray.a[0], jm_getWidth_0__h__cImage(l_Invader3ImageArray.a[0]), jm_getHeight_0__h__cImage(l_Invader3ImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement(this), IndexedAnimationBehaviorFactory__new_2__hII(1, 1000), TRUE)))
        l_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_INVADER3_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_Invader3AnimationInterfaceFactoryInterfaceArray))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_INVADER3_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_Invader3ProceduralAnimationInterfaceFactoryInterfaceArray))
        l_Invader3LayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), jm_getHeight_0__h__cImage(l_Invader3ImageArray.a[0]), jm_getHeight_0__h__cImage(l_Invader3ImageArray.a[0]))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_INVADER3_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_Invader3LayerInfo)
        l_rectangleArrayOfArrays := jr_newObjArray2(1, 360)
        l_hackScale := this.f_scale
        l_Invader31CollisionMask := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, jr_d2i(((jr_d2f(jr_d(0.0S0)) * l_hackScale))), jr_d2i(((jr_d2f(jr_d(0.0S0)) * l_hackScale)))), jr_d2i(((jr_d2f(jr_d(jr_d2f(((48 - 0))))) * l_hackScale))), jr_d2i(((jr_d2f(jr_d(jr_d2f(((48 - 0))))) * l_hackScale))))
        l_index2 := 0
        WHILE (l_index2 &lt; 1) DO
            l_index := 0
        WHILE (l_index &lt; 360) DO
                l_rectangleArrayOfArrays.a[l_index2](JObjArray).a[l_index] := l_Invader31CollisionMask
            l_index := l_index + 1
            END
            l_index2 := l_index2 + 1
        END
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangleArrayOfArrays_2__hTAO2(this, jgetf_INVADER3_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_rectangleArrayOfArrays)
END m_addInvader3SpriteAnimations_1__pO_rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addShipSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addShipSpriteAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_ShipImageArray: JObjArray
    l_ShipAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_ShipProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_ShipLayerInfo: Object
BEGIN
        l_ShipImageArray := jr_toObjArray(jm_get_1__hT__cABHashtable(jm_getHashtableP_0__h__cImageCache(l_imageCache), jgetf_SHIP_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        IF (l_ShipImageArray = NIL) THEN
            jr_throw(Exception__new_1__hT(jr_str("ShipImageArray was null (This happens 1 time during the initial loading)")))
        ELSE
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_str("ShipImageArray found"), this, jgetf_INIT__cCommonStrings(this.f_commonStrings))
        END
        l_ShipAnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, LazyImageRotationAnimationFactory__new_3__hIIO(1, 3, AllBinaryJ2SEImageRotationAnimationFactory__new_6__hOIIIOZ(l_ShipImageArray.a[0], jm_getWidth_0__h__cImage(l_ShipImageArray.a[0]), jm_getHeight_0__h__cImage(l_ShipImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement(this), IndexedAnimationBehaviorFactory__new_2__hII(1, 1000), TRUE)))
        l_ShipProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_SHIP_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_ShipAnimationInterfaceFactoryInterfaceArray))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_SHIP_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_ShipProceduralAnimationInterfaceFactoryInterfaceArray))
        l_ShipLayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), jm_getWidth_0__h__cImage(l_ShipImageArray.a[0]), jm_getHeight_0__h__cImage(l_ShipImageArray.a[0]))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_SHIP_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_ShipLayerInfo)
END m_addShipSpriteAnimations_1__pO_rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addBackgroundSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addBackgroundSpriteAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_BackgroundImageArray: JObjArray
    l_BackgroundAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_BackgroundLayerInfo: Object
    l_rectangleArrayOfArrays: JObjArray
    l_autoScale: REAL
    l_newX: REAL
    l_newY: REAL
    l_BackgroundRotationCollisionMask: Object
    l_index: INT32
    l_index2: INT32
BEGIN
        l_BackgroundImageArray := jr_toObjArray(jm_get_1__hT__cABHashtable(jm_getHashtableP_0__h__cImageCache(l_imageCache), jgetf_BACKGROUND_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        IF (l_BackgroundImageArray = NIL) THEN
            jr_throw(Exception__new_1__hT(jr_str("BackgroundImageArray was null (This happens 1 time during the initial loading)")))
</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>        ELSE
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_str("BackgroundImageArray found"), this, jgetf_INIT__cCommonStrings(this.f_commonStrings))
        END
        l_BackgroundAnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__anew(this, 1, 4, AllBinaryJ2SEImageRotationAnimationFactory__new_6__hOIIIOZ(l_BackgroundImageArray.a[0], jm_getWidth_0__h__cImage(l_BackgroundImageArray.a[0]), jm_getHeight_0__h__cImage(l_BackgroundImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement(this), IndexedAnimationBehaviorFactory__new_2__hII(1, 1000), TRUE)))
        l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_BACKGROUND_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_BackgroundAnimationInterfaceFactoryInterfaceArray))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_BACKGROUND_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray))
        l_BackgroundLayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), 1000, 600)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_BACKGROUND_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_BackgroundLayerInfo)
        l_rectangleArrayOfArrays := jr_newObjArray2(1, 360)
        l_autoScale := 1.0S0
        l_newX := ((((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cRectangle(l_BackgroundLayerInfo)))) * 1.44S0) - jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cRectangle(l_BackgroundLayerInfo)))))) / jr_d2f(jr_d(2.0S0)))
        l_newY := ((((jr_d2f(jr_d(jr_d2f(jm_getHeight_0__h__cRectangle(l_BackgroundLayerInfo)))) * 1.44S0) - jr_d2f(jr_d(jr_d2f(jm_getHeight_0__h__cRectangle(l_BackgroundLayerInfo)))))) / jr_d2f(jr_d(2.0S0)))
        l_BackgroundRotationCollisionMask := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, jr_d2i((((l_newX * jr_d2f(jr_d(3.0S0))) * l_autoScale))), jr_d2i((((l_newY * jr_d2f(jr_d(3.0S0))) * l_autoScale)))), jr_d2i(((jr_d2f(jr_d(jr_d2f((jm_getWidth_0__h__cRectangle(l_BackgroundLayerInfo) * 3)))) * l_autoScale))), jr_d2i(((jr_d2f(jr_d(jr_d2f((jm_getHeight_0__h__cRectangle(l_BackgroundLayerInfo) * 3)))) * l_autoScale))))
        l_index2 := 0
        WHILE (l_index2 &lt; 1) DO
            l_index := 0
        WHILE (l_index &lt; 360) DO
                l_rectangleArrayOfArrays.a[l_index2](JObjArray).a[l_index] := l_BackgroundRotationCollisionMask
            l_index := l_index + 1
            END
            l_index2 := l_index2 + 1
        END
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangleArrayOfArrays_2__hTAO2(this, jgetf_BACKGROUND_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_rectangleArrayOfArrays)
END m_addBackgroundSpriteAnimations_1__pO_rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addBulletSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addBulletSpriteAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_BulletImageArray: JObjArray
    l_BulletAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_BulletProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_BulletLayerInfo: Object
    l_rectangleArrayOfArrays: JObjArray
    l_hackScale: REAL
    l_Bullet1CollisionMask: Object
    l_index: INT32
    l_index2: INT32
BEGIN
        l_BulletImageArray := jr_toObjArray(jm_get_1__hT__cABHashtable(jm_getHashtableP_0__h__cImageCache(l_imageCache), jgetf_BULLET_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        IF (l_BulletImageArray = NIL) THEN
            jr_throw(Exception__new_1__hT(jr_str("BulletImageArray was null (This happens 1 time during the initial loading)")))
        ELSE
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_str("BulletImageArray found"), this, jgetf_INIT__cCommonStrings(this.f_commonStrings))
        END
        l_BulletAnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, LazyImageRotationAnimationFactory__new_3__hIIO(1, 5, AllBinaryJ2SEImageRotationAnimationFactory__new_6__hOIIIOZ(l_BulletImageArray.a[0], jm_getWidth_0__h__cImage(l_BulletImageArray.a[0]), jm_getHeight_0__h__cImage(l_BulletImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement(this), IndexedAnimationBehaviorFactory__new_2__hII(1, 1000), TRUE)))
        l_BulletProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_BULLET_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_BulletAnimationInterfaceFactoryInterfaceArray))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_BULLET_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_BulletProceduralAnimationInterfaceFactoryInterfaceArray))
        l_BulletLayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), jm_getHeight_0__h__cImage(l_BulletImageArray.a[0]), jm_getHeight_0__h__cImage(l_BulletImageArray.a[0]))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_BULLET_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_BulletLayerInfo)
        l_rectangleArrayOfArrays := jr_newObjArray2(1, 360)
        l_hackScale := this.f_scale
        l_Bullet1CollisionMask := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, jr_d2i(((jr_d2f(jr_d(0.0S0)) * l_hackScale))), jr_d2i(((jr_d2f(jr_d(0.0S0)) * l_hackScale)))), jr_d2i(((jr_d2f(jr_d(jr_d2f(((8 - 0))))) * l_hackScale))), jr_d2i(((jr_d2f(jr_d(jr_d2f(((8 - 0))))) * l_hackScale))))
        l_index2 := 0
        WHILE (l_index2 &lt; 1) DO
            l_index := 0
        WHILE (l_index &lt; 360) DO
                l_rectangleArrayOfArrays.a[l_index2](JObjArray).a[l_index] := l_Bullet1CollisionMask
            l_index := l_index + 1
            END
            l_index2 := l_index2 + 1
        END
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangleArrayOfArrays_2__hTAO2(this, jgetf_BULLET_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_rectangleArrayOfArrays)
END m_addBulletSpriteAnimations_1__pO_rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addLeftSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addLeftSpriteAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_LeftImageArray: JObjArray
    l_LeftAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_LeftProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_LeftLayerInfo: Object
    l_rectangleArrayOfArrays: JObjArray
    l_autoScale: REAL
    l_newX: REAL
    l_newY: REAL
    l_LeftRotationCollisionMask: Object
    l_index: INT32
    l_index2: INT32
BEGIN
        l_LeftImageArray := jr_toObjArray(jm_get_1__hT__cABHashtable(jm_getHashtableP_0__h__cImageCache(l_imageCache), jgetf_LEFT_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        IF (l_LeftImageArray = NIL) THEN
            jr_throw(Exception__new_1__hT(jr_str("LeftImageArray was null (This happens 1 time during the initial loading)")))
        ELSE
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_str("LeftImageArray found"), this, jgetf_INIT__cCommonStrings(this.f_commonStrings))
        END
        l_LeftAnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, LazyImageRotationAnimationFactory__new_3__hIIO(1, 6, AllBinaryJ2SEImageRotationAnimationFactory__new_6__hOIIIOZ(l_LeftImageArray.a[0], jm_getWidth_0__h__cImage(l_LeftImageArray.a[0]), jm_getHeight_0__h__cImage(l_LeftImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement(this), IndexedAnimationBehaviorFactory__new_2__hII(1, 1000), TRUE)))
        l_LeftProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_LEFT_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_LeftAnimationInterfaceFactoryInterfaceArray))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_LEFT_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_LeftProceduralAnimationInterfaceFactoryInterfaceArray))
        l_LeftLayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), 128, 128)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_LEFT_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_LeftLayerInfo)
        l_rectangleArrayOfArrays := jr_newObjArray2(1, 360)
        l_autoScale := 1.0S0
        l_newX := ((((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cRectangle(l_LeftLayerInfo)))) * 1.44S0) - jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cRectangle(l_LeftLayerInfo)))))) / jr_d2f(jr_d(2.0S0)))
        l_newY := ((((jr_d2f(jr_d(jr_d2f(jm_getHeight_0__h__cRectangle(l_LeftLayerInfo)))) * 1.44S0) - jr_d2f(jr_d(jr_d2f(jm_getHeight_0__h__cRectangle(l_LeftLayerInfo)))))) / jr_d2f(jr_d(2.0S0)))
        l_LeftRotationCollisionMask := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, jr_d2i((((l_newX * jr_d2f(jr_d(3.0S0))) * l_autoScale))), jr_d2i((((l_newY * jr_d2f(jr_d(3.0S0))) * l_autoScale)))), jr_d2i(((jr_d2f(jr_d(jr_d2f((jm_getWidth_0__h__cRectangle(l_LeftLayerInfo) * 3)))) * l_autoScale))), jr_d2i(((jr_d2f(jr_d(jr_d2f((jm_getHeight_0__h__cRectangle(l_LeftLayerInfo) * 3)))) * l_autoScale))))
        l_index2 := 0
        WHILE (l_index2 &lt; 1) DO
            l_index := 0
        WHILE (l_index &lt; 360) DO
</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>                l_rectangleArrayOfArrays.a[l_index2](JObjArray).a[l_index] := l_LeftRotationCollisionMask
            l_index := l_index + 1
            END
            l_index2 := l_index2 + 1
        END
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangleArrayOfArrays_2__hTAO2(this, jgetf_LEFT_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_rectangleArrayOfArrays)
END m_addLeftSpriteAnimations_1__pO_rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addRightSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addRightSpriteAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_RightImageArray: JObjArray
    l_RightAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_RightProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_RightLayerInfo: Object
    l_rectangleArrayOfArrays: JObjArray
    l_hackScale: REAL
    l_Right1CollisionMask: Object
    l_index: INT32
    l_index2: INT32
BEGIN
        l_RightImageArray := jr_toObjArray(jm_get_1__hT__cABHashtable(jm_getHashtableP_0__h__cImageCache(l_imageCache), jgetf_RIGHT_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        IF (l_RightImageArray = NIL) THEN
            jr_throw(Exception__new_1__hT(jr_str("RightImageArray was null (This happens 1 time during the initial loading)")))
        ELSE
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_str("RightImageArray found"), this, jgetf_INIT__cCommonStrings(this.f_commonStrings))
        END
        l_RightAnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, LazyImageRotationAnimationFactory__new_3__hIIO(1, 7, AllBinaryJ2SEImageRotationAnimationFactory__new_6__hOIIIOZ(l_RightImageArray.a[0], jm_getWidth_0__h__cImage(l_RightImageArray.a[0]), jm_getHeight_0__h__cImage(l_RightImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement(this), IndexedAnimationBehaviorFactory__new_2__hII(1, 1000), TRUE)))
        l_RightProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_RIGHT_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_RightAnimationInterfaceFactoryInterfaceArray))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_RIGHT_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_RightProceduralAnimationInterfaceFactoryInterfaceArray))
        l_RightLayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), 128, 128)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_RIGHT_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_RightLayerInfo)
        l_rectangleArrayOfArrays := jr_newObjArray2(1, 360)
        l_hackScale := this.f_scale
        l_Right1CollisionMask := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, jr_d2i(((jr_d2f(jr_d(0.0S0)) * l_hackScale))), jr_d2i(((jr_d2f(jr_d(0.0S0)) * l_hackScale)))), jr_d2i(((jr_d2f(jr_d(jr_d2f(((512 - 0))))) * l_hackScale))), jr_d2i(((jr_d2f(jr_d(jr_d2f(((512 - 0))))) * l_hackScale))))
        l_index2 := 0
        WHILE (l_index2 &lt; 1) DO
            l_index := 0
        WHILE (l_index &lt; 360) DO
                l_rectangleArrayOfArrays.a[l_index2](JObjArray).a[l_index] := l_Right1CollisionMask
            l_index := l_index + 1
            END
            l_index2 := l_index2 + 1
        END
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangleArrayOfArrays_2__hTAO2(this, jgetf_RIGHT_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_rectangleArrayOfArrays)
END m_addRightSpriteAnimations_1__pO_rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addFireSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addFireSpriteAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_FireImageArray: JObjArray
    l_FireAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_FireProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_FireLayerInfo: Object
    l_rectangleArrayOfArrays: JObjArray
    l_autoScale: REAL
    l_newX: REAL
    l_newY: REAL
    l_FireRotationCollisionMask: Object
    l_index: INT32
    l_index2: INT32
BEGIN
        l_FireImageArray := jr_toObjArray(jm_get_1__hT__cABHashtable(jm_getHashtableP_0__h__cImageCache(l_imageCache), jgetf_FIRE_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        IF (l_FireImageArray = NIL) THEN
            jr_throw(Exception__new_1__hT(jr_str("FireImageArray was null (This happens 1 time during the initial loading)")))
        ELSE
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_str("FireImageArray found"), this, jgetf_INIT__cCommonStrings(this.f_commonStrings))
        END
        l_FireAnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, LazyImageRotationAnimationFactory__new_3__hIIO(1, 8, AllBinaryJ2SEImageRotationAnimationFactory__new_6__hOIIIOZ(l_FireImageArray.a[0], jm_getWidth_0__h__cImage(l_FireImageArray.a[0]), jm_getHeight_0__h__cImage(l_FireImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement(this), IndexedAnimationBehaviorFactory__new_2__hII(1, 1000), TRUE)))
        l_FireProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_FIRE_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_FireAnimationInterfaceFactoryInterfaceArray))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_FIRE_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_FireProceduralAnimationInterfaceFactoryInterfaceArray))
        l_FireLayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), 128, 128)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_FIRE_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_FireLayerInfo)
        l_rectangleArrayOfArrays := jr_newObjArray2(1, 360)
        l_autoScale := 1.0S0
        l_newX := ((((jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cRectangle(l_FireLayerInfo)))) * 1.44S0) - jr_d2f(jr_d(jr_d2f(jm_getWidth_0__h__cRectangle(l_FireLayerInfo)))))) / jr_d2f(jr_d(2.0S0)))
        l_newY := ((((jr_d2f(jr_d(jr_d2f(jm_getHeight_0__h__cRectangle(l_FireLayerInfo)))) * 1.44S0) - jr_d2f(jr_d(jr_d2f(jm_getHeight_0__h__cRectangle(l_FireLayerInfo)))))) / jr_d2f(jr_d(2.0S0)))
        l_FireRotationCollisionMask := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, jr_d2i((((l_newX * jr_d2f(jr_d(3.0S0))) * l_autoScale))), jr_d2i((((l_newY * jr_d2f(jr_d(3.0S0))) * l_autoScale)))), jr_d2i(((jr_d2f(jr_d(jr_d2f((jm_getWidth_0__h__cRectangle(l_FireLayerInfo) * 3)))) * l_autoScale))), jr_d2i(((jr_d2f(jr_d(jr_d2f((jm_getHeight_0__h__cRectangle(l_FireLayerInfo) * 3)))) * l_autoScale))))
        l_index2 := 0
        WHILE (l_index2 &lt; 1) DO
            l_index := 0
        WHILE (l_index &lt; 360) DO
                l_rectangleArrayOfArrays.a[l_index2](JObjArray).a[l_index] := l_FireRotationCollisionMask
            l_index := l_index + 1
            END
            l_index2 := l_index2 + 1
        END
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangleArrayOfArrays_2__hTAO2(this, jgetf_FIRE_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_rectangleArrayOfArrays)
END m_addFireSpriteAnimations_1__pO_rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addScoreTEXTTextObjectAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addScoreTEXTTextObjectAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_ScoreTEXTTextAnimationSize: INT32
    l_ScoreTEXTAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_ScoreTEXTLayerInfo: Object
BEGIN
        l_ScoreTEXTTextAnimationSize := (jr_idiv((20 * 3), 2))
        l_ScoreTEXTAnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, CustomTextAnimationFactory__new_3__hTIO(jr_str("SCORE:"), l_ScoreTEXTTextAnimationSize, AnimationBehaviorFactory__s_getInstance_0__h()))
        l_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_SCORETEXT_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_ScoreTEXTAnimationInterfaceFactoryInterfaceArray))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_SCORETEXT_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_ScoreTEXTProceduralAnimationInterfaceFactoryInterfaceArray))
        l_ScoreTEXTLayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), (l_ScoreTEXTTextAnimationSize * ((12 - 1))), l_ScoreTEXTTextAnimationSize)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_SCORETEXT_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_ScoreTEXTLayerInfo)
END m_addScoreTEXTTextObjectAnimations_1__pO_rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addScoreNUMTextObjectAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addScoreNUMTextObjectAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_ScoreNUMTextAnimationSize: INT32
    l_ScoreNUMAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_ScoreNUMLayerInfo: Object
</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>BEGIN
        l_ScoreNUMTextAnimationSize := (jr_idiv((20 * 3), 2))
        l_ScoreNUMAnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, CustomTextAnimationFactory__new_3__hTIO(jr_str("00000"), l_ScoreNUMTextAnimationSize, AnimationBehaviorFactory__s_getInstance_0__h()))
        l_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_SCORENUM_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_ScoreNUMAnimationInterfaceFactoryInterfaceArray))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_SCORENUM_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_ScoreNUMProceduralAnimationInterfaceFactoryInterfaceArray))
        l_ScoreNUMLayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), (l_ScoreNUMTextAnimationSize * ((12 - 1))), l_ScoreNUMTextAnimationSize)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_SCORENUM_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_ScoreNUMLayerInfo)
END m_addScoreNUMTextObjectAnimations_1__pO_rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addUFOSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addUFOSpriteAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_UFOImageArray: JObjArray
    l_UFOAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_UFOProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_UFOLayerInfo: Object
    l_rectangleArrayOfArrays: JObjArray
    l_hackScale: REAL
    l_UFO1CollisionMask: Object
    l_index: INT32
    l_index2: INT32
BEGIN
        l_UFOImageArray := jr_toObjArray(jm_get_1__hT__cABHashtable(jm_getHashtableP_0__h__cImageCache(l_imageCache), jgetf_UFO_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        IF (l_UFOImageArray = NIL) THEN
            jr_throw(Exception__new_1__hT(jr_str("UFOImageArray was null (This happens 1 time during the initial loading)")))
        ELSE
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_str("UFOImageArray found"), this, jgetf_INIT__cCommonStrings(this.f_commonStrings))
        END
        l_UFOAnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, LazyImageRotationAnimationFactory__new_3__hIIO(1, 11, AllBinaryJ2SEImageRotationAnimationFactory__new_6__hOIIIOZ(l_UFOImageArray.a[0], jm_getWidth_0__h__cImage(l_UFOImageArray.a[0]), jm_getHeight_0__h__cImage(l_UFOImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement(this), IndexedAnimationBehaviorFactory__new_2__hII(1, 1000), TRUE)))
        l_UFOProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_UFO_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_UFOAnimationInterfaceFactoryInterfaceArray))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_UFO_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_UFOProceduralAnimationInterfaceFactoryInterfaceArray))
        l_UFOLayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), jm_getHeight_0__h__cImage(l_UFOImageArray.a[0]), jm_getHeight_0__h__cImage(l_UFOImageArray.a[0]))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_UFO_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_UFOLayerInfo)
        l_rectangleArrayOfArrays := jr_newObjArray2(1, 360)
        l_hackScale := this.f_scale
        l_UFO1CollisionMask := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, jr_d2i(((jr_d2f(jr_d(0.0S0)) * l_hackScale))), jr_d2i(((jr_d2f(jr_d(0.0S0)) * l_hackScale)))), jr_d2i(((jr_d2f(jr_d(jr_d2f(((64 - 0))))) * l_hackScale))), jr_d2i(((jr_d2f(jr_d(jr_d2f(((64 - 0))))) * l_hackScale))))
        l_index2 := 0
        WHILE (l_index2 &lt; 1) DO
            l_index := 0
        WHILE (l_index &lt; 360) DO
                l_rectangleArrayOfArrays.a[l_index2](JObjArray).a[l_index] := l_UFO1CollisionMask
            l_index := l_index + 1
            END
            l_index2 := l_index2 + 1
        END
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangleArrayOfArrays_2__hTAO2(this, jgetf_UFO_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_rectangleArrayOfArrays)
END m_addUFOSpriteAnimations_1__pO_rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addBombSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addBombSpriteAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_BombImageArray: JObjArray
    l_BombAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_BombProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_BombLayerInfo: Object
    l_rectangleArrayOfArrays: JObjArray
    l_hackScale: REAL
    l_Bomb1CollisionMask: Object
    l_index: INT32
    l_index2: INT32
BEGIN
        l_BombImageArray := jr_toObjArray(jm_get_1__hT__cABHashtable(jm_getHashtableP_0__h__cImageCache(l_imageCache), jgetf_BOMB_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        IF (l_BombImageArray = NIL) THEN
            jr_throw(Exception__new_1__hT(jr_str("BombImageArray was null (This happens 1 time during the initial loading)")))
        ELSE
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_str("BombImageArray found"), this, jgetf_INIT__cCommonStrings(this.f_commonStrings))
        END
        l_BombAnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, LazyImageRotationAnimationFactory__new_3__hIIO(1, 12, AllBinaryJ2SEImageRotationAnimationFactory__new_6__hOIIIOZ(l_BombImageArray.a[0], jm_getWidth_0__h__cImage(l_BombImageArray.a[0]), jm_getHeight_0__h__cImage(l_BombImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement(this), IndexedAnimationBehaviorFactory__new_2__hII(1, 1000), TRUE)))
        l_BombProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_BOMB_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_BombAnimationInterfaceFactoryInterfaceArray))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_BOMB_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_BombProceduralAnimationInterfaceFactoryInterfaceArray))
        l_BombLayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), jm_getHeight_0__h__cImage(l_BombImageArray.a[0]), jm_getHeight_0__h__cImage(l_BombImageArray.a[0]))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_BOMB_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_BombLayerInfo)
        l_rectangleArrayOfArrays := jr_newObjArray2(1, 360)
        l_hackScale := this.f_scale
        l_Bomb1CollisionMask := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, jr_d2i(((jr_d2f(jr_d(0.0S0)) * l_hackScale))), jr_d2i(((jr_d2f(jr_d(0.0S0)) * l_hackScale)))), jr_d2i(((jr_d2f(jr_d(jr_d2f(((16 - 0))))) * l_hackScale))), jr_d2i(((jr_d2f(jr_d(jr_d2f(((16 - 0))))) * l_hackScale))))
        l_index2 := 0
        WHILE (l_index2 &lt; 1) DO
            l_index := 0
        WHILE (l_index &lt; 360) DO
                l_rectangleArrayOfArrays.a[l_index2](JObjArray).a[l_index] := l_Bomb1CollisionMask
            l_index := l_index + 1
            END
            l_index2 := l_index2 + 1
        END
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangleArrayOfArrays_2__hTAO2(this, jgetf_BOMB_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_rectangleArrayOfArrays)
END m_addBombSpriteAnimations_1__pO_rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addCountTextObjectAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addCountTextObjectAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_CountTextAnimationSize: INT32
    l_CountAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_CountProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_CountLayerInfo: Object
BEGIN
        l_CountTextAnimationSize := (jr_idiv((20 * 3), 2))
        l_CountAnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, CustomTextAnimationFactory__new_3__hTIO(jr_str("24"), l_CountTextAnimationSize, AnimationBehaviorFactory__s_getInstance_0__h()))
        l_CountProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_COUNT_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_CountAnimationInterfaceFactoryInterfaceArray))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_COUNT_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_CountProceduralAnimationInterfaceFactoryInterfaceArray))
        l_CountLayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), (l_CountTextAnimationSize * ((12 - 1))), l_CountTextAnimationSize)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_COUNT_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_CountLayerInfo)
END m_addCountTextObjectAnimations_1__pO_rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addBombTextNUMTextObjectAnimations_1__pO_rV ImageCache*)
</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addBombTextNUMTextObjectAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_BombTextNUMTextAnimationSize: INT32
    l_BombTextNUMAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_BombTextNUMLayerInfo: Object
BEGIN
        l_BombTextNUMTextAnimationSize := (jr_idiv((20 * 3), 2))
        l_BombTextNUMAnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, CustomTextAnimationFactory__new_3__hTIO(jr_str("Text"), l_BombTextNUMTextAnimationSize, AnimationBehaviorFactory__s_getInstance_0__h()))
        l_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_BOMBTEXTNUM_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_BombTextNUMAnimationInterfaceFactoryInterfaceArray))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_BOMBTEXTNUM_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_BombTextNUMProceduralAnimationInterfaceFactoryInterfaceArray))
        l_BombTextNUMLayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), (l_BombTextNUMTextAnimationSize * ((12 - 1))), l_BombTextNUMTextAnimationSize)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_BOMBTEXTNUM_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_BombTextNUMLayerInfo)
END m_addBombTextNUMTextObjectAnimations_1__pO_rV;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addBaseSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addBaseSpriteAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_BaseImageArray: JObjArray
    l_BaseAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_BaseProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_BaseLayerInfo: Object
    l_rectangleArrayOfArrays: JObjArray
    l_hackScale: REAL
    l_Base1CollisionMask: Object
    l_index: INT32
    l_index2: INT32
BEGIN
        l_BaseImageArray := jr_toObjArray(jm_get_1__hT__cABHashtable(jm_getHashtableP_0__h__cImageCache(l_imageCache), jgetf_BASE_IMAGE_ARRAY_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources)))
        IF (l_BaseImageArray = NIL) THEN
            jr_throw(Exception__new_1__hT(jr_str("BaseImageArray was null (This happens 1 time during the initial loading)")))
        ELSE
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_str("BaseImageArray found"), this, jgetf_INIT__cCommonStrings(this.f_commonStrings))
        END
        l_BaseAnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, LazyImageRotationAnimationFactory__new_3__hIIO(1, 15, AllBinaryJ2SEImageRotationAnimationFactory__new_6__hOIIIOZ(l_BaseImageArray.a[0], jm_getWidth_0__h__cImage(l_BaseImageArray.a[0]), jm_getHeight_0__h__cImage(l_BaseImageArray.a[0]), GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement(this), IndexedAnimationBehaviorFactory__new_2__hII(1, 1000), TRUE)))
        l_BaseProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_BASE_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_BaseAnimationInterfaceFactoryInterfaceArray))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_BASE_PROCEDURAL_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_BaseProceduralAnimationInterfaceFactoryInterfaceArray))
        l_BaseLayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), jm_getHeight_0__h__cImage(l_BaseImageArray.a[0]), jm_getHeight_0__h__cImage(l_BaseImageArray.a[0]))
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_BASE_RECTANGLE_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_BaseLayerInfo)
        l_rectangleArrayOfArrays := jr_newObjArray2(1, 360)
        l_hackScale := this.f_scale
        l_Base1CollisionMask := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, jr_d2i(((jr_d2f(jr_d(0.0S0)) * l_hackScale))), jr_d2i(((jr_d2f(jr_d(0.0S0)) * l_hackScale)))), jr_d2i(((jr_d2f(jr_d(jr_d2f(((5 - 0))))) * l_hackScale))), jr_d2i(((jr_d2f(jr_d(jr_d2f(((8 - 0))))) * l_hackScale))))
        l_index2 := 0
        WHILE (l_index2 &lt; 1) DO
            l_index := 0
        WHILE (l_index &lt; 360) DO
                l_rectangleArrayOfArrays.a[l_index2](JObjArray).a[l_index] := l_Base1CollisionMask
            l_index := l_index + 1
            END
            l_index2 := l_index2 + 1
        END
        GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangleArrayOfArrays_2__hTAO2(this, jgetf_BASE_ANIMATION_NAME__cGD0SpecialAnimationResources(this.f_specialAnimationResources), l_rectangleArrayOfArrays)
END m_addBaseSpriteAnimations_1__pO_rV;
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_isLoadingLevel_1__pI_rZ*(l_level: INT32): BOOLEAN;
BEGIN
        IF (l_level = jm_getLevel_0__h__cResourceLoadingLevel(jgetf_LOAD_GAME__cResourceLoadingLevelFactory(ResourceLoadingLevelFactory__s_getInstance_0__h()))) THEN
            RETURN TRUE
        ELSE
            RETURN GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__super_isLoadingLevel_1__hI(this, l_level)
        END
    RETURN FALSE
END m_isLoadingLevel_1__pI_rZ;
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_isFeature_0__p_rZ*(): BOOLEAN;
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
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addRectangles_0__p_rV*();
BEGIN
END m_addRectangles_0__p_rV;

(*jclass GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 extends LazyImageRotationAnimationFactory*)
(*jouter GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory inner*)
TYPE
  GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1* = POINTER TO RECORD (LazyImageRotationAnimationFactory)
    f_jouter_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1*: Object
  END
VAR
  GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__sinit: BOOLEAN
PROCEDURE GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__clinit*(); BEGIN END GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__clinit;
PROCEDURE GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__initFields*(this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1);
BEGIN
END GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__initFields;
PROCEDURE GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__anew*(l_jouter: Object; a1: INT32; a2: INT32; a3: Object): Object;
  VAR this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1
BEGIN
    NEW(this)
    this.f_jouter_GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 := l_jouter
    LazyImageRotationAnimationFactory__init_3__hIIO(this, a1, a2, a3)
    GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__initFields(this)
    RETURN this
END GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__anew;
(*jparams GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__m_setInitialScale_1__pO_rV ScaleProperties*)
PROCEDURE (this: GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1) m_setInitialScale_1__pO_rV*(l_scaleProperties: Object);
  VAR
    l_scaleProperties1: Object
BEGIN
                l_scaleProperties1 := ScaleProperties__new_0__h()
                jgetf_shouldScale__cScaleProperties(l_scaleProperties1) := jgetf_shouldScale__cScaleProperties(l_scaleProperties)
                jgetf_scaleX__cScaleProperties(l_scaleProperties1) := ((jgetf_scaleX__cScaleProperties(l_scaleProperties) * jr_d2f(jr_d(116.0S0))) / jr_d2f(jr_d(100.0S0)))
                jgetf_scaleY__cScaleProperties(l_scaleProperties1) := ((jgetf_scaleY__cScaleProperties(l_scaleProperties) * jr_d2f(jr_d(116.0S0))) / jr_d2f(jr_d(100.0S0)))
                jgetf_scaleWidth__cScaleProperties(l_scaleProperties1) := jr_idiv((jgetf_scaleWidth__cScaleProperties(l_scaleProperties) * 116), 100)
                jgetf_scaleHeight__cScaleProperties(l_scaleProperties1) := jr_idiv((jgetf_scaleHeight__cScaleProperties(l_scaleProperties) * 116), 100)
                GD0GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__super_setInitialScale_1__hO(this, l_scaleProperties1)
END m_setInitialScale_1__pO_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.animation.image*)

(*jclass GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory extends BaseResourceAnimationInterfaceFactoryInterfaceFactory*)
TYPE
  GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory* = POINTER TO RECORD (BaseResourceAnimationInterfaceFactoryInterfaceFactory)
    f_stringUtil*: Object
    f_pointFactory*: Object
    f_specialAnimationResources*: Object
    f_scale*: REAL
    f_halfScale*: REAL
    f_scaleTouchButtons*: REAL
    f_animationScale*: INT32
    f_NaN*: INT32
    f_angleIncrement*: INT32
    f_sequenceArray*: JIntArray
  END
VAR
  GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit: BOOLEAN
PROCEDURE GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit*();
BEGIN
    IF GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit THEN RETURN END
    GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__sinit := TRUE
    BaseResourceAnimationInterfaceFactoryInterfaceFactory__clinit()
END GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit;
PROCEDURE GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields*(this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_pointFactory := PointFactory__s_getInstance_0__h()
    this.f_specialAnimationResources := GD1SpecialAnimationResources__s_getInstance_0__h()
    this.f_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
    this.f_halfScale := ((this.f_scale) / jr_d2f(jr_d(2.0S0)))
    this.f_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
    this.f_animationScale := 1
    this.f_NaN := 0
    this.f_angleIncrement := 1
    this.f_sequenceArray := jr_putInt(jr_newIntArray(1), 0, (-1))
END GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields;
PROCEDURE GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0__p*(this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory);
BEGIN
        BaseResourceAnimationInterfaceFactoryInterfaceFactory__init_4__hTOOO(this, jr_str("Game Image Animations"), jm_createHashtable_0__h__cStdUtil(StdUtil__s_getInstance_0__h()), jm_createHashtable_0__h__cStdUtil(StdUtil__s_getInstance_0__h()), jm_createHashtable_0__h__cStdUtil(StdUtil__s_getInstance_0__h()))
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__initFields(this)
END GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0__p;
PROCEDURE GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0__p*(): Object;
  VAR this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory
BEGIN
    GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__clinit()
    NEW(this)
    GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__init_0__p(this)
    RETURN this
END GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_0__p;
PROCEDURE (this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_init_1__pI_rV*(l_level: INT32);
BEGIN
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_init_2__hOI(this, ImageCacheFactory__s_getInstance_0__h(), l_level)
END m_init_1__pI_rV;
(*jparams GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_init_2__pOI_rV ImageCache,_*)
PROCEDURE (this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_init_2__pOI_rV*(l_imageCache: Object; l_level: INT32);
  VAR
    l_gameTickDisplayInfoSingleton: Object
    l_e: Object
    jres_N78300: JAny
    jexc_N78300: Object
    jtbrk_N78300: BOOLEAN
    jtcont_N78300: BOOLEAN
  PROCEDURE jtry_N78300();
  BEGIN
            l_gameTickDisplayInfoSingleton := GameTickDisplayInfoSingleton__s_getInstance_0__h()
            GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addBackgroundSpriteAnimations_1__hO(this, l_imageCache)
            GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addTitleTextObjectAnimations_1__hO(this, l_imageCache)
            GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addInstruction1TextObjectAnimations_1__hO(this, l_imageCache)
            GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addInstruction2TextObjectAnimations_1__hO(this, l_imageCache)
            GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addInstruction1bTextObjectAnimations_1__hO(this, l_imageCache)
            jm_init_1__hI__cGD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory(GD1GameTouchGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__new_3__hOOO(GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_getHashtable_0__h(this), GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_getRectangleHashtable_0__h(this), GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_getRectangleArrayOfArraysHashtable_0__h(this)), (-1))
  END jtry_N78300;
BEGIN
        IF GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_isInitialized_0__h(this) THEN
            RETURN
        END
        jtbrk_N78300 := FALSE; jtcont_N78300 := FALSE; jres_N78300 := NIL
        PCALL(jres_N78300, jtry_N78300)
        IF jres_N78300 # NIL THEN
            jexc_N78300 := jr_excObj(jres_N78300)
            IF jisa_Exception(jexc_N78300) THEN
                l_e := jexc_N78300
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N78300)
            END
        END
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__super_init_1__hI(this, l_level)
END m_init_2__pOI_rV;
(*jparams GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addBackgroundSpriteAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addBackgroundSpriteAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_BackgroundImageArray: JObjArray
    l_BackgroundAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_BackgroundLayerInfo: Object
    l_rectangleArrayOfArrays: JObjArray
    l_hackScale: REAL
    l_Background1CollisionMask: Object
    l_index: INT32
    l_index2: INT32
BEGIN
        l_BackgroundImageArray := jr_toObjArray(jm_get_1__hT__cABHashtable(jm_getHashtableP_0__h__cImageCache(l_imageCache), jgetf_BACKGROUND_IMAGE_ARRAY_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources)))
        IF (l_BackgroundImageArray = NIL) THEN
            jr_throw(Exception__new_1__hT(jr_str("BackgroundImageArray was null (This happens 1 time during the initial loading)")))
        ELSE
            jm_putF_3__hTOT__cLogUtil(this.f_logUtil, jr_str("BackgroundImageArray found"), this, jgetf_INIT__cCommonStrings(this.f_commonStrings))
        END
        l_BackgroundAnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__anew(this, 2, 0, AllBinaryJ2SEImageRotationAnimationFactory__new_6__hOIIIOZ(l_BackgroundImageArray.a[0], jm_getWidth_0__h__cImage(l_BackgroundImageArray.a[0]), jm_getHeight_0__h__cImage(l_BackgroundImageArray.a[0]), GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__uget_angleIncrement(this), IndexedAnimationBehaviorFactory__new_2__hII(1, 1000), TRUE)))
        l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_BACKGROUND_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_BackgroundAnimationInterfaceFactoryInterfaceArray))
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_BACKGROUND_PROCEDURAL_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_BackgroundProceduralAnimationInterfaceFactoryInterfaceArray))
        l_BackgroundLayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), 1077, 557)
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_BACKGROUND_RECTANGLE_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources), l_BackgroundLayerInfo)
        l_rectangleArrayOfArrays := jr_newObjArray2(1, 360)
        l_hackScale := this.f_scale
        l_Background1CollisionMask := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, jr_d2i(((jr_d2f(jr_d(0.0S0)) * l_hackScale))), jr_d2i(((jr_d2f(jr_d(0.0S0)) * l_hackScale)))), jr_d2i(((jr_d2f(jr_d(jr_d2f(((2250 - 0))))) * l_hackScale))), jr_d2i(((jr_d2f(jr_d(jr_d2f(((1500 - 0))))) * l_hackScale))))
        l_index2 := 0
        WHILE (l_index2 &lt; 1) DO
            l_index := 0
        WHILE (l_index &lt; 360) DO
                l_rectangleArrayOfArrays.a[l_index2](JObjArray).a[l_index] := l_Background1CollisionMask
            l_index := l_index + 1
            END
            l_index2 := l_index2 + 1
        END
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangleArrayOfArrays_2__hTAO2(this, jgetf_BACKGROUND_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources), l_rectangleArrayOfArrays)
END m_addBackgroundSpriteAnimations_1__pO_rV;
(*jparams GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addTitleTextObjectAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addTitleTextObjectAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_TitleTextAnimationSize: INT32
    l_TitleAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_TitleProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_TitleLayerInfo: Object
BEGIN
        l_TitleTextAnimationSize := (jr_idiv((34 * 3), 2))
        l_TitleAnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, CustomTextAnimationFactory__new_3__hTIO(jr_str("Mini Space Invaders"), l_TitleTextAnimationSize, AnimationBehaviorFactory__s_getInstance_0__h()))
        l_TitleProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_TITLE_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_TitleAnimationInterfaceFactoryInterfaceArray))
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_TITLE_PROCEDURAL_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_TitleProceduralAnimationInterfaceFactoryInterfaceArray))
        l_TitleLayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), (l_TitleTextAnimationSize * ((12 - 1))), l_TitleTextAnimationSize)
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_TITLE_RECTANGLE_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources), l_TitleLayerInfo)
END m_addTitleTextObjectAnimations_1__pO_rV;
(*jparams GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addInstruction1TextObjectAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addInstruction1TextObjectAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_Instruction1TextAnimationSize: INT32
    l_Instruction1AnimationInterfaceFactoryInterfaceArray: JObjArray
    l_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_Instruction1LayerInfo: Object
BEGIN
        l_Instruction1TextAnimationSize := (jr_idiv((20 * 3), 2))
        l_Instruction1AnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, CustomTextAnimationFactory__new_3__hTIO(jr_str("Desktop - Left, Right to move base, Ctrl or Space to Fire. "), l_Instruction1TextAnimationSize, AnimationBehaviorFactory__s_getInstance_0__h()))
        l_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_INSTRUCTION1_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_Instruction1AnimationInterfaceFactoryInterfaceArray))
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_INSTRUCTION1_PROCEDURAL_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_Instruction1ProceduralAnimationInterfaceFactoryInterfaceArray))
        l_Instruction1LayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), (l_Instruction1TextAnimationSize * ((12 - 1))), l_Instruction1TextAnimationSize)
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_INSTRUCTION1_RECTANGLE_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources), l_Instruction1LayerInfo)
END m_addInstruction1TextObjectAnimations_1__pO_rV;
(*jparams GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addInstruction2TextObjectAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addInstruction2TextObjectAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_Instruction2TextAnimationSize: INT32
    l_Instruction2AnimationInterfaceFactoryInterfaceArray: JObjArray
    l_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_Instruction2LayerInfo: Object
BEGIN
        l_Instruction2TextAnimationSize := (jr_idiv((28 * 3), 2))
        l_Instruction2AnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, CustomTextAnimationFactory__new_3__hTIO(jr_str("Touch or press any key to start."), l_Instruction2TextAnimationSize, AnimationBehaviorFactory__s_getInstance_0__h()))
        l_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_INSTRUCTION2_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_Instruction2AnimationInterfaceFactoryInterfaceArray))
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_INSTRUCTION2_PROCEDURAL_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_Instruction2ProceduralAnimationInterfaceFactoryInterfaceArray))
        l_Instruction2LayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), (l_Instruction2TextAnimationSize * ((12 - 1))), l_Instruction2TextAnimationSize)
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_INSTRUCTION2_RECTANGLE_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources), l_Instruction2LayerInfo)
END m_addInstruction2TextObjectAnimations_1__pO_rV;
(*jparams GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__m_addInstruction1bTextObjectAnimations_1__pO_rV ImageCache*)
PROCEDURE (this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addInstruction1bTextObjectAnimations_1__pO_rV*(l_imageCache: Object);
  VAR
    l_Instruction1bTextAnimationSize: INT32
    l_Instruction1bAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray: JObjArray
    l_Instruction1bLayerInfo: Object
BEGIN
        l_Instruction1bTextAnimationSize := (jr_idiv((20 * 3), 2))
        l_Instruction1bAnimationInterfaceFactoryInterfaceArray := jr_putObj(jr_newObjArray(1), 0, CustomTextAnimationFactory__new_3__hTIO(jr_str("Mobile - Use touch controls"), l_Instruction1bTextAnimationSize, AnimationBehaviorFactory__s_getInstance_0__h()))
        l_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray := jr_newObjArray(0)
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_INSTRUCTION1B_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources), AnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_Instruction1bAnimationInterfaceFactoryInterfaceArray))
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_add_2__hTO(this, jgetf_INSTRUCTION1B_PROCEDURAL_ANIMATION_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources), BaseAnimationInterfaceFactoryInterfaceComposite__new_1__hAO(l_Instruction1bProceduralAnimationInterfaceFactoryInterfaceArray))
        l_Instruction1bLayerInfo := Rectangle__new_3__hOII(jm_createXY_2__hII__cPointFactory(this.f_pointFactory, 0, 0), (l_Instruction1bTextAnimationSize * ((12 - 1))), l_Instruction1bTextAnimationSize)
        GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__u_addRectangle_2__hTO(this, jgetf_INSTRUCTION1B_RECTANGLE_NAME__cGD1SpecialAnimationResources(this.f_specialAnimationResources), l_Instruction1bLayerInfo)
END m_addInstruction1bTextObjectAnimations_1__pO_rV;
PROCEDURE (this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_isLoadingLevel_1__pI_rZ*(l_level: INT32): BOOLEAN;
BEGIN
        IF (l_level = jm_getLevel_0__h__cResourceLoadingLevel(jgetf_LOAD_GAME__cResourceLoadingLevelFactory(ResourceLoadingLevelFactory__s_getInstance_0__h()))) THEN
            RETURN TRUE
        ELSE
            RETURN GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory__super_isLoadingLevel_1__hI(this, l_level)
        END
    RETURN FALSE
END m_isLoadingLevel_1__pI_rZ;
PROCEDURE (this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_isFeature_0__p_rZ*(): BOOLEAN;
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
PROCEDURE (this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory) m_addRectangles_0__p_rV*();
BEGIN
END m_addRectangles_0__p_rV;

(*jclass GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 extends LazyImageRotationAnimationFactory*)
(*jouter GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory inner*)
TYPE
  GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1* = POINTER TO RECORD (LazyImageRotationAnimationFactory)
    f_jouter_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1*: Object
  END
VAR
  GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__sinit: BOOLEAN
PROCEDURE GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__clinit*(); BEGIN END GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__clinit;
PROCEDURE GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__initFields*(this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1);
BEGIN
END GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__initFields;
PROCEDURE GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__anew*(l_jouter: Object; a1: INT32; a2: INT32; a3: Object): Object;
  VAR this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1
BEGIN
    NEW(this)
    this.f_jouter_GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1 := l_jouter
    LazyImageRotationAnimationFactory__init_3__hIIO(this, a1, a2, a3)
    GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__initFields(this)
    RETURN this
END GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__anew;
(*jparams GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__m_setInitialScale_1__pO_rV ScaleProperties*)
PROCEDURE (this: GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1) m_setInitialScale_1__pO_rV*(l_scaleProperties: Object);
  VAR
    l_scaleProperties1: Object
BEGIN
                l_scaleProperties1 := ScaleProperties__new_0__h()
                jgetf_shouldScale__cScaleProperties(l_scaleProperties1) := jgetf_shouldScale__cScaleProperties(l_scaleProperties)
</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>                jgetf_scaleX__cScaleProperties(l_scaleProperties1) := ((jgetf_scaleX__cScaleProperties(l_scaleProperties) * jr_d2f(jr_d(116.0S0))) / jr_d2f(jr_d(100.0S0)))
                jgetf_scaleY__cScaleProperties(l_scaleProperties1) := ((jgetf_scaleY__cScaleProperties(l_scaleProperties) * jr_d2f(jr_d(116.0S0))) / jr_d2f(jr_d(100.0S0)))
                jgetf_scaleWidth__cScaleProperties(l_scaleProperties1) := jr_idiv((jgetf_scaleWidth__cScaleProperties(l_scaleProperties) * 116), 100)
                jgetf_scaleHeight__cScaleProperties(l_scaleProperties1) := jr_idiv((jgetf_scaleHeight__cScaleProperties(l_scaleProperties) * 116), 100)
                GD1GameGameResourcesImageBasedAnimationInterfaceFactoryInterfaceFactory_1__super_setInitialScale_1__hO(this, l_scaleProperties1)
END m_setInitialScale_1__pO_rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
