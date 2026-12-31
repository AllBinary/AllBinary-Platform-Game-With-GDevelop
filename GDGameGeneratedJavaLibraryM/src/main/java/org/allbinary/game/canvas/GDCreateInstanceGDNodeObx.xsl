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
<xsl:variable name="item" select="$scene/instances[position()=number($GD_CREATE_INSTANCE_INDEX)+1]"/>
<xsl:template match="/"><xsl:choose>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment0"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment1"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment2"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment3"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment4"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=5"><xsl:call-template name="fragment5"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=6"><xsl:call-template name="fragment6"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=7"><xsl:call-template name="fragment7"/></xsl:when>
<xsl:when test="$index=0 and $GD_CREATE_INSTANCE_INDEX=8"><xsl:call-template name="fragment8"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=0"><xsl:call-template name="fragment9"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=1"><xsl:call-template name="fragment10"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=2"><xsl:call-template name="fragment11"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=3"><xsl:call-template name="fragment12"/></xsl:when>
<xsl:when test="$index=1 and $GD_CREATE_INSTANCE_INDEX=4"><xsl:call-template name="fragment13"/></xsl:when>
<xsl:otherwise><xsl:message terminate="yes">Unsupported scene in GDCreateInstanceGDNode</xsl:message></xsl:otherwise></xsl:choose></xsl:template>

<xsl:template name="fragment0">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game0CreateInstance extends Object*)
TYPE
  GD0Game0CreateInstance* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
  END
VAR
  GD0Game0CreateInstance__sinit: BOOLEAN
  GD0Game0CreateInstance__sv_instance*: Object
PROCEDURE GD0Game0CreateInstance__sget_instance*(): Object; BEGIN GD0Game0CreateInstance__clinit(); RETURN GD0Game0CreateInstance__sv_instance END GD0Game0CreateInstance__sget_instance;
PROCEDURE GD0Game0CreateInstance__sset_instance*(v: Object): Object; BEGIN GD0Game0CreateInstance__clinit(); GD0Game0CreateInstance__sv_instance := v; RETURN v END GD0Game0CreateInstance__sset_instance;
PROCEDURE GD0Game0CreateInstance__clinit*();
BEGIN
    IF GD0Game0CreateInstance__sinit THEN RETURN END
    GD0Game0CreateInstance__sinit := TRUE
    Object__clinit()
    GD0Game0CreateInstance__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0Game0CreateInstance__clinit;
PROCEDURE GD0Game0CreateInstance__initFields*(this: GD0Game0CreateInstance);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD0GDObjectsFactory__s_getInstance_0__h()
END GD0Game0CreateInstance__initFields;
PROCEDURE GD0Game0CreateInstance__s_getInstance_0__p*(): Object;
BEGIN
    GD0Game0CreateInstance__clinit()
        IF (GD0Game0CreateInstance__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0Game0CreateInstance__sget_instance() := GD0Game0CreateInstance__new_0__h()
        END
        RETURN jcast_GD0Game0CreateInstance(GD0Game0CreateInstance__sget_instance())
    RETURN NIL
END GD0Game0CreateInstance__s_getInstance_0__p;
PROCEDURE GD0Game0CreateInstance__init_0__p*(this: GD0Game0CreateInstance);
BEGIN
    Object__init_0__h(this)
    GD0Game0CreateInstance__initFields(this)
END GD0Game0CreateInstance__init_0__p;
PROCEDURE GD0Game0CreateInstance__new_0__p*(): Object;
  VAR this: GD0Game0CreateInstance
BEGIN
    GD0Game0CreateInstance__clinit()
    NEW(this)
    GD0Game0CreateInstance__init_0__p(this)
    RETURN this
END GD0Game0CreateInstance__new_0__p;
(*jparams GD0Game0CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (this: GD0Game0CreateInstance) m_init_2__pOO_rV*(l_imageResources: Object; l_resources: Object);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_baseLayerScale: REAL
    l_abToGBUtil: Object
    l_allBinaryGameLayerManager: Object
    l_width: INT32
    l_height: INT32
    l_customScale: REAL
    l_tempX: REAL
    l_tempY: REAL
    l_ShipX: INT32
    l_ShipY: INT32
    l_Ship: Object
    l_index: INT32
    l_stringBuilder: Object
    l_ShipGDGameLayer: Object
    l_e: Object
    jres_N99945: JAny
    jexc_N99945: Object
    jtbrk_N99945: BOOLEAN
    jtcont_N99945: BOOLEAN
  PROCEDURE jtry_N99945();
  BEGIN
            l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := 1.0S0
            l_baseLayerScale := l_scale
            l_abToGBUtil := ABToGBUtil__s_getInstance_0__h()
            l_allBinaryGameLayerManager := jgetf_allBinaryGameLayerManager__cABToGBUtil(l_abToGBUtil)
            IF TRUE THEN
                l_width := jm_getWidth_0__h__cRectangle(jgetf_ShipRectangle__cGD0SpecialAnimationImageResources(l_imageResources))
                l_height := jm_getHeight_0__h__cRectangle(jgetf_ShipRectangle__cGD0SpecialAnimationImageResources(l_imageResources))
                l_customScale := 1.0S0
                l_tempX := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_tempY := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_ShipX := jr_d2i(l_tempX)
                l_ShipY := jr_d2i(l_tempY)
                IF (jgetf_objectArray__cBasicArrayList(jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) = jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                    jm_ensureCapacity_1__hI__cBasicArrayList(jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), 1)
                END
                l_Ship := jcast_Ship(jm_get_3__hIIT__cGDObjectFactory(jgetf_ShipGDObjectFactory__cGD0GDObjectsFactory(this.f_gdObjectsFactory), l_width, l_height, jgetf_SHIP_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)))
                jm_set_4__hTIII__cShip(l_Ship, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()), l_ShipX, l_ShipY, 201)
                jgetf_customScale__cShip(l_Ship) := l_customScale
                l_index := jm_size_0__h__cBasicArrayList(jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                l_stringBuilder := StringMaker__new_0__h()
                l_ShipGDGameLayer := jm_create_6__hITOFFO__cGDGameLayerFactory(jgetf_ShipGDGameLayerFactory__cGD0SpecialAnimationGDResources(l_resources), 0, jm_toString_0__h__cStringMaker(jm_appendint_1__hI__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(l_stringBuilder, jgetf_SHIP_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)), jgetf_UNDERSCORE__cCommonSeps(CommonSeps__s_getInstance_0__h())), l_index)), l_Ship, l_scale, l_scale, GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
                jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_ShipGDGameLayer, l_allBinaryGameLayerManager)
                jm_add_1__hO__cBasicArrayList(jgetf_ShipGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_ShipGDGameLayer)
                jm_add_1__hO__cBasicArrayList(jgetf_ShipGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_ShipGDGameLayer)
                jm_updateGDObject_1__hJ__cGDGameLayer(l_ShipGDGameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_ShipGDGameLayer)
            END
  END jtry_N99945;
BEGIN
        jtbrk_N99945 := FALSE; jtcont_N99945 := FALSE; jres_N99945 := NIL
        PCALL(jres_N99945, jtry_N99945)
        IF jres_N99945 # NIL THEN
            jexc_N99945 := jr_excObj(jres_N99945)
            IF jisa_Exception(jexc_N99945) THEN
                l_e := jexc_N99945
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N99945)
            END
        END
END m_init_2__pOO_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment1">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game1CreateInstance extends Object*)
TYPE
  GD0Game1CreateInstance* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
  END
VAR
  GD0Game1CreateInstance__sinit: BOOLEAN
  GD0Game1CreateInstance__sv_instance*: Object
PROCEDURE GD0Game1CreateInstance__sget_instance*(): Object; BEGIN GD0Game1CreateInstance__clinit(); RETURN GD0Game1CreateInstance__sv_instance END GD0Game1CreateInstance__sget_instance;
PROCEDURE GD0Game1CreateInstance__sset_instance*(v: Object): Object; BEGIN GD0Game1CreateInstance__clinit(); GD0Game1CreateInstance__sv_instance := v; RETURN v END GD0Game1CreateInstance__sset_instance;
PROCEDURE GD0Game1CreateInstance__clinit*();
BEGIN
    IF GD0Game1CreateInstance__sinit THEN RETURN END
    GD0Game1CreateInstance__sinit := TRUE
    Object__clinit()
    GD0Game1CreateInstance__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0Game1CreateInstance__clinit;
PROCEDURE GD0Game1CreateInstance__initFields*(this: GD0Game1CreateInstance);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD0GDObjectsFactory__s_getInstance_0__h()
END GD0Game1CreateInstance__initFields;
PROCEDURE GD0Game1CreateInstance__s_getInstance_0__p*(): Object;
BEGIN
    GD0Game1CreateInstance__clinit()
        IF (GD0Game1CreateInstance__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0Game1CreateInstance__sget_instance() := GD0Game1CreateInstance__new_0__h()
        END
        RETURN jcast_GD0Game1CreateInstance(GD0Game1CreateInstance__sget_instance())
    RETURN NIL
END GD0Game1CreateInstance__s_getInstance_0__p;
PROCEDURE GD0Game1CreateInstance__init_0__p*(this: GD0Game1CreateInstance);
BEGIN
    Object__init_0__h(this)
    GD0Game1CreateInstance__initFields(this)
END GD0Game1CreateInstance__init_0__p;
PROCEDURE GD0Game1CreateInstance__new_0__p*(): Object;
  VAR this: GD0Game1CreateInstance
BEGIN
    GD0Game1CreateInstance__clinit()
    NEW(this)
    GD0Game1CreateInstance__init_0__p(this)
    RETURN this
END GD0Game1CreateInstance__new_0__p;
(*jparams GD0Game1CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (this: GD0Game1CreateInstance) m_init_2__pOO_rV*(l_imageResources: Object; l_resources: Object);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_baseLayerScale: REAL
    l_abToGBUtil: Object
    l_allBinaryGameLayerManager: Object
    l_width: INT32
    l_height: INT32
    l_customScale: REAL
    l_tempX: REAL
    l_tempY: REAL
    l_LeftX: INT32
    l_LeftY: INT32
    l_Left: Object
    l_index: INT32
    l_stringBuilder: Object
    l_LeftGDGameLayer: Object
    l_e: Object
    jres_N99945: JAny
    jexc_N99945: Object
    jtbrk_N99945: BOOLEAN
    jtcont_N99945: BOOLEAN
  PROCEDURE jtry_N99945();
  BEGIN
            l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := 1.0S0
            l_baseLayerScale := l_scale
            l_abToGBUtil := ABToGBUtil__s_getInstance_0__h()
            l_allBinaryGameLayerManager := jgetf_allBinaryGameLayerManager__cABToGBUtil(l_abToGBUtil)
            IF TRUE THEN
                l_width := 128
                l_height := 128
                l_customScale := 1.0S0
                l_tempX := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_tempY := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_LeftX := jr_d2i(l_tempX)
                l_LeftY := jr_d2i(l_tempY)
                IF (jgetf_objectArray__cBasicArrayList(jgetf_LeftGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) = jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                    jm_ensureCapacity_1__hI__cBasicArrayList(jgetf_LeftGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), 1)
                END
                l_Left := jcast_Left(jm_get_3__hIIT__cGDObjectFactory(jgetf_LeftGDObjectFactory__cGD0GDObjectsFactory(this.f_gdObjectsFactory), l_width, l_height, jgetf_LEFT_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)))
                jm_set_4__hTIII__cLeft(l_Left, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()), l_LeftX, l_LeftY, 604)
                jgetf_customScale__cLeft(l_Left) := l_customScale
                l_index := jm_size_0__h__cBasicArrayList(jgetf_LeftGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                l_stringBuilder := StringMaker__new_0__h()
                l_LeftGDGameLayer := jm_create_6__hITOFFO__cGDGameLayerFactory(jgetf_LeftGDGameLayerFactory__cGD0SpecialAnimationGDResources(l_resources), 0, jm_toString_0__h__cStringMaker(jm_appendint_1__hI__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(l_stringBuilder, jgetf_LEFT_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)), jgetf_UNDERSCORE__cCommonSeps(CommonSeps__s_getInstance_0__h())), l_index)), l_Left, l_scale, l_scale, GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
                jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_LeftGDGameLayer, l_allBinaryGameLayerManager)
                jm_add_1__hO__cBasicArrayList(jgetf_LeftGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_LeftGDGameLayer)
                jm_add_1__hO__cBasicArrayList(jgetf_LeftGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_LeftGDGameLayer)
                jm_updateGDObject_1__hJ__cGDGameLayer(l_LeftGDGameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_LeftGDGameLayer)
            END
  END jtry_N99945;
BEGIN
        jtbrk_N99945 := FALSE; jtcont_N99945 := FALSE; jres_N99945 := NIL
        PCALL(jres_N99945, jtry_N99945)
        IF jres_N99945 # NIL THEN
            jexc_N99945 := jr_excObj(jres_N99945)
            IF jisa_Exception(jexc_N99945) THEN
                l_e := jexc_N99945
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N99945)
            END
        END
END m_init_2__pOO_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment2">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game2CreateInstance extends Object*)
TYPE
  GD0Game2CreateInstance* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
  END
VAR
  GD0Game2CreateInstance__sinit: BOOLEAN
  GD0Game2CreateInstance__sv_instance*: Object
PROCEDURE GD0Game2CreateInstance__sget_instance*(): Object; BEGIN GD0Game2CreateInstance__clinit(); RETURN GD0Game2CreateInstance__sv_instance END GD0Game2CreateInstance__sget_instance;
PROCEDURE GD0Game2CreateInstance__sset_instance*(v: Object): Object; BEGIN GD0Game2CreateInstance__clinit(); GD0Game2CreateInstance__sv_instance := v; RETURN v END GD0Game2CreateInstance__sset_instance;
PROCEDURE GD0Game2CreateInstance__clinit*();
BEGIN
    IF GD0Game2CreateInstance__sinit THEN RETURN END
    GD0Game2CreateInstance__sinit := TRUE
    Object__clinit()
    GD0Game2CreateInstance__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0Game2CreateInstance__clinit;
PROCEDURE GD0Game2CreateInstance__initFields*(this: GD0Game2CreateInstance);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD0GDObjectsFactory__s_getInstance_0__h()
END GD0Game2CreateInstance__initFields;
PROCEDURE GD0Game2CreateInstance__s_getInstance_0__p*(): Object;
BEGIN
    GD0Game2CreateInstance__clinit()
        IF (GD0Game2CreateInstance__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0Game2CreateInstance__sget_instance() := GD0Game2CreateInstance__new_0__h()
        END
        RETURN jcast_GD0Game2CreateInstance(GD0Game2CreateInstance__sget_instance())
    RETURN NIL
END GD0Game2CreateInstance__s_getInstance_0__p;
PROCEDURE GD0Game2CreateInstance__init_0__p*(this: GD0Game2CreateInstance);
BEGIN
    Object__init_0__h(this)
    GD0Game2CreateInstance__initFields(this)
END GD0Game2CreateInstance__init_0__p;
PROCEDURE GD0Game2CreateInstance__new_0__p*(): Object;
  VAR this: GD0Game2CreateInstance
BEGIN
    GD0Game2CreateInstance__clinit()
    NEW(this)
    GD0Game2CreateInstance__init_0__p(this)
    RETURN this
END GD0Game2CreateInstance__new_0__p;
(*jparams GD0Game2CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (this: GD0Game2CreateInstance) m_init_2__pOO_rV*(l_imageResources: Object; l_resources: Object);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_baseLayerScale: REAL
    l_abToGBUtil: Object
    l_allBinaryGameLayerManager: Object
    l_width: INT32
    l_height: INT32
    l_customScale: REAL
    l_tempX: REAL
    l_tempY: REAL
    l_RightX: INT32
    l_RightY: INT32
    l_Right: Object
    l_index: INT32
    l_stringBuilder: Object
    l_RightGDGameLayer: Object
    l_e: Object
    jres_N99945: JAny
    jexc_N99945: Object
    jtbrk_N99945: BOOLEAN
    jtcont_N99945: BOOLEAN
  PROCEDURE jtry_N99945();
  BEGIN
            l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := 1.0S0
            l_baseLayerScale := l_scale
            l_abToGBUtil := ABToGBUtil__s_getInstance_0__h()
            l_allBinaryGameLayerManager := jgetf_allBinaryGameLayerManager__cABToGBUtil(l_abToGBUtil)
            IF TRUE THEN
                l_width := 128
                l_height := 128
                l_customScale := 1.0S0
                l_tempX := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_tempY := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_RightX := jr_d2i(l_tempX)
                l_RightY := jr_d2i(l_tempY)
                IF (jgetf_objectArray__cBasicArrayList(jgetf_RightGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) = jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                    jm_ensureCapacity_1__hI__cBasicArrayList(jgetf_RightGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), 1)
                END
                l_Right := jcast_Right(jm_get_3__hIIT__cGDObjectFactory(jgetf_RightGDObjectFactory__cGD0GDObjectsFactory(this.f_gdObjectsFactory), l_width, l_height, jgetf_RIGHT_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)))
                jm_set_4__hTIII__cRight(l_Right, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()), l_RightX, l_RightY, 604)
                jgetf_customScale__cRight(l_Right) := l_customScale
                l_index := jm_size_0__h__cBasicArrayList(jgetf_RightGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                l_stringBuilder := StringMaker__new_0__h()
                l_RightGDGameLayer := jm_create_6__hITOFFO__cGDGameLayerFactory(jgetf_RightGDGameLayerFactory__cGD0SpecialAnimationGDResources(l_resources), 0, jm_toString_0__h__cStringMaker(jm_appendint_1__hI__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(l_stringBuilder, jgetf_RIGHT_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)), jgetf_UNDERSCORE__cCommonSeps(CommonSeps__s_getInstance_0__h())), l_index)), l_Right, l_scale, l_scale, GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
                jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_RightGDGameLayer, l_allBinaryGameLayerManager)
                jm_add_1__hO__cBasicArrayList(jgetf_RightGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_RightGDGameLayer)
                jm_add_1__hO__cBasicArrayList(jgetf_RightGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_RightGDGameLayer)
                jm_updateGDObject_1__hJ__cGDGameLayer(l_RightGDGameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_RightGDGameLayer)
            END
  END jtry_N99945;
BEGIN
        jtbrk_N99945 := FALSE; jtcont_N99945 := FALSE; jres_N99945 := NIL
        PCALL(jres_N99945, jtry_N99945)
        IF jres_N99945 # NIL THEN
            jexc_N99945 := jr_excObj(jres_N99945)
            IF jisa_Exception(jexc_N99945) THEN
                l_e := jexc_N99945
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N99945)
            END
        END
END m_init_2__pOO_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment3">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game3CreateInstance extends Object*)
TYPE
  GD0Game3CreateInstance* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
  END
VAR
  GD0Game3CreateInstance__sinit: BOOLEAN
  GD0Game3CreateInstance__sv_instance*: Object
PROCEDURE GD0Game3CreateInstance__sget_instance*(): Object; BEGIN GD0Game3CreateInstance__clinit(); RETURN GD0Game3CreateInstance__sv_instance END GD0Game3CreateInstance__sget_instance;
PROCEDURE GD0Game3CreateInstance__sset_instance*(v: Object): Object; BEGIN GD0Game3CreateInstance__clinit(); GD0Game3CreateInstance__sv_instance := v; RETURN v END GD0Game3CreateInstance__sset_instance;
PROCEDURE GD0Game3CreateInstance__clinit*();
BEGIN
    IF GD0Game3CreateInstance__sinit THEN RETURN END
    GD0Game3CreateInstance__sinit := TRUE
    Object__clinit()
    GD0Game3CreateInstance__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0Game3CreateInstance__clinit;
PROCEDURE GD0Game3CreateInstance__initFields*(this: GD0Game3CreateInstance);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD0GDObjectsFactory__s_getInstance_0__h()
END GD0Game3CreateInstance__initFields;
PROCEDURE GD0Game3CreateInstance__s_getInstance_0__p*(): Object;
BEGIN
    GD0Game3CreateInstance__clinit()
        IF (GD0Game3CreateInstance__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0Game3CreateInstance__sget_instance() := GD0Game3CreateInstance__new_0__h()
        END
        RETURN jcast_GD0Game3CreateInstance(GD0Game3CreateInstance__sget_instance())
    RETURN NIL
END GD0Game3CreateInstance__s_getInstance_0__p;
PROCEDURE GD0Game3CreateInstance__init_0__p*(this: GD0Game3CreateInstance);
BEGIN
    Object__init_0__h(this)
    GD0Game3CreateInstance__initFields(this)
END GD0Game3CreateInstance__init_0__p;
PROCEDURE GD0Game3CreateInstance__new_0__p*(): Object;
  VAR this: GD0Game3CreateInstance
BEGIN
    GD0Game3CreateInstance__clinit()
    NEW(this)
    GD0Game3CreateInstance__init_0__p(this)
    RETURN this
END GD0Game3CreateInstance__new_0__p;
(*jparams GD0Game3CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (this: GD0Game3CreateInstance) m_init_2__pOO_rV*(l_imageResources: Object; l_resources: Object);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_baseLayerScale: REAL
    l_abToGBUtil: Object
    l_allBinaryGameLayerManager: Object
    l_width: INT32
    l_height: INT32
    l_customScale: REAL
    l_tempX: REAL
    l_tempY: REAL
    l_FireX: INT32
    l_FireY: INT32
    l_Fire: Object
    l_index: INT32
    l_stringBuilder: Object
    l_FireGDGameLayer: Object
    l_e: Object
    jres_N99945: JAny
    jexc_N99945: Object
    jtbrk_N99945: BOOLEAN
    jtcont_N99945: BOOLEAN
  PROCEDURE jtry_N99945();
  BEGIN
            l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := 1.0S0
            l_baseLayerScale := l_scale
            l_abToGBUtil := ABToGBUtil__s_getInstance_0__h()
            l_allBinaryGameLayerManager := jgetf_allBinaryGameLayerManager__cABToGBUtil(l_abToGBUtil)
            IF TRUE THEN
                l_width := 128
                l_height := 128
                l_customScale := 1.0S0
                l_tempX := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_tempY := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_FireX := jr_d2i(l_tempX)
                l_FireY := jr_d2i(l_tempY)
                IF (jgetf_objectArray__cBasicArrayList(jgetf_FireGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) = jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                    jm_ensureCapacity_1__hI__cBasicArrayList(jgetf_FireGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), 1)
                END
                l_Fire := jcast_Fire(jm_get_3__hIIT__cGDObjectFactory(jgetf_FireGDObjectFactory__cGD0GDObjectsFactory(this.f_gdObjectsFactory), l_width, l_height, jgetf_FIRE_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)))
                jm_set_4__hTIII__cFire(l_Fire, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()), l_FireX, l_FireY, 604)
                jgetf_customScale__cFire(l_Fire) := l_customScale
                l_index := jm_size_0__h__cBasicArrayList(jgetf_FireGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                l_stringBuilder := StringMaker__new_0__h()
                l_FireGDGameLayer := jm_create_6__hITOFFO__cGDGameLayerFactory(jgetf_FireGDGameLayerFactory__cGD0SpecialAnimationGDResources(l_resources), 0, jm_toString_0__h__cStringMaker(jm_appendint_1__hI__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(l_stringBuilder, jgetf_FIRE_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)), jgetf_UNDERSCORE__cCommonSeps(CommonSeps__s_getInstance_0__h())), l_index)), l_Fire, l_scale, l_scale, GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
                jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_FireGDGameLayer, l_allBinaryGameLayerManager)
                jm_add_1__hO__cBasicArrayList(jgetf_FireGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_FireGDGameLayer)
                jm_add_1__hO__cBasicArrayList(jgetf_FireGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_FireGDGameLayer)
                jm_updateGDObject_1__hJ__cGDGameLayer(l_FireGDGameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_FireGDGameLayer)
            END
  END jtry_N99945;
BEGIN
        jtbrk_N99945 := FALSE; jtcont_N99945 := FALSE; jres_N99945 := NIL
        PCALL(jres_N99945, jtry_N99945)
        IF jres_N99945 # NIL THEN
            jexc_N99945 := jr_excObj(jres_N99945)
            IF jisa_Exception(jexc_N99945) THEN
                l_e := jexc_N99945
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N99945)
            END
        END
END m_init_2__pOO_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment4">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game4CreateInstance extends Object*)
TYPE
  GD0Game4CreateInstance* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
  END
VAR
  GD0Game4CreateInstance__sinit: BOOLEAN
  GD0Game4CreateInstance__sv_instance*: Object
PROCEDURE GD0Game4CreateInstance__sget_instance*(): Object; BEGIN GD0Game4CreateInstance__clinit(); RETURN GD0Game4CreateInstance__sv_instance END GD0Game4CreateInstance__sget_instance;
PROCEDURE GD0Game4CreateInstance__sset_instance*(v: Object): Object; BEGIN GD0Game4CreateInstance__clinit(); GD0Game4CreateInstance__sv_instance := v; RETURN v END GD0Game4CreateInstance__sset_instance;
PROCEDURE GD0Game4CreateInstance__clinit*();
BEGIN
    IF GD0Game4CreateInstance__sinit THEN RETURN END
    GD0Game4CreateInstance__sinit := TRUE
    Object__clinit()
    GD0Game4CreateInstance__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0Game4CreateInstance__clinit;
PROCEDURE GD0Game4CreateInstance__initFields*(this: GD0Game4CreateInstance);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD0GDObjectsFactory__s_getInstance_0__h()
END GD0Game4CreateInstance__initFields;
PROCEDURE GD0Game4CreateInstance__s_getInstance_0__p*(): Object;
BEGIN
    GD0Game4CreateInstance__clinit()
        IF (GD0Game4CreateInstance__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0Game4CreateInstance__sget_instance() := GD0Game4CreateInstance__new_0__h()
        END
        RETURN jcast_GD0Game4CreateInstance(GD0Game4CreateInstance__sget_instance())
    RETURN NIL
END GD0Game4CreateInstance__s_getInstance_0__p;
PROCEDURE GD0Game4CreateInstance__init_0__p*(this: GD0Game4CreateInstance);
BEGIN
    Object__init_0__h(this)
    GD0Game4CreateInstance__initFields(this)
END GD0Game4CreateInstance__init_0__p;
PROCEDURE GD0Game4CreateInstance__new_0__p*(): Object;
  VAR this: GD0Game4CreateInstance
BEGIN
    GD0Game4CreateInstance__clinit()
    NEW(this)
    GD0Game4CreateInstance__init_0__p(this)
    RETURN this
END GD0Game4CreateInstance__new_0__p;
(*jparams GD0Game4CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (this: GD0Game4CreateInstance) m_init_2__pOO_rV*(l_imageResources: Object; l_resources: Object);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_baseLayerScale: REAL
    l_abToGBUtil: Object
    l_allBinaryGameLayerManager: Object
    l_width: INT32
    l_height: INT32
    l_customScale: REAL
    l_tempX: REAL
    l_tempY: REAL
    l_CountX: INT32
    l_CountY: INT32
    l_Count: Object
    l_index: INT32
    l_stringBuilder: Object
    l_CountGDGameLayer: Object
    l_e: Object
    jres_N99922: JAny
    jexc_N99922: Object
    jtbrk_N99922: BOOLEAN
    jtcont_N99922: BOOLEAN
  PROCEDURE jtry_N99922();
  BEGIN
            l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := 1.0S0
            l_baseLayerScale := l_scale
            l_abToGBUtil := ABToGBUtil__s_getInstance_0__h()
            l_allBinaryGameLayerManager := jgetf_allBinaryGameLayerManager__cABToGBUtil(l_abToGBUtil)
            IF TRUE THEN
                l_width := jm_getWidth_0__h__cRectangle(jgetf_CountRectangle__cGD0SpecialAnimationImageResources(l_imageResources))
                l_height := jm_getHeight_0__h__cRectangle(jgetf_CountRectangle__cGD0SpecialAnimationImageResources(l_imageResources))
                l_customScale := 1.0S0
                l_tempX := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_tempY := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_CountX := jr_d2i(l_tempX)
                l_CountY := jr_d2i(l_tempY)
                IF (jgetf_objectArray__cBasicArrayList(jgetf_CountGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) = jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                    jm_ensureCapacity_1__hI__cBasicArrayList(jgetf_CountGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), 1)
                END
                l_Count := jcast_Count(jm_get_3__hIIT__cGDObjectFactory(jgetf_CountGDObjectFactory__cGD0GDObjectsFactory(this.f_gdObjectsFactory), l_width, l_height, jgetf_COUNT_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)))
                jm_set_4__hTIII__cCount(l_Count, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()), l_CountX, l_CountY, 202)
                jgetf_customScale__cCount(l_Count) := l_customScale
                l_index := jm_size_0__h__cBasicArrayList(jgetf_CountGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                l_stringBuilder := StringMaker__new_0__h()
                l_CountGDGameLayer := jm_create_6__hITOFFO__cGDGameLayerFactory(jgetf_CountGDGameLayerFactory__cGD0SpecialAnimationGDResources(l_resources), 0, jm_toString_0__h__cStringMaker(jm_appendint_1__hI__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(l_stringBuilder, jgetf_COUNT_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)), jgetf_UNDERSCORE__cCommonSeps(CommonSeps__s_getInstance_0__h())), l_index)), l_Count, l_scale, l_scale, GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
                jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_CountGDGameLayer, l_allBinaryGameLayerManager)
                jm_add_1__hO__cBasicArrayList(jgetf_CountGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_CountGDGameLayer)
                jm_add_1__hO__cBasicArrayList(jgetf_CountGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_CountGDGameLayer)
                jm_updateGDObject_1__hJ__cGDGameLayer(l_CountGDGameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_CountGDGameLayer)
            END
  END jtry_N99922;
BEGIN
        jtbrk_N99922 := FALSE; jtcont_N99922 := FALSE; jres_N99922 := NIL
        PCALL(jres_N99922, jtry_N99922)
        IF jres_N99922 # NIL THEN
            jexc_N99922 := jr_excObj(jres_N99922)
            IF jisa_Exception(jexc_N99922) THEN
                l_e := jexc_N99922
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N99922)
            END
        END
END m_init_2__pOO_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment5">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game5CreateInstance extends Object*)
TYPE
  GD0Game5CreateInstance* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
  END
VAR
  GD0Game5CreateInstance__sinit: BOOLEAN
  GD0Game5CreateInstance__sv_instance*: Object
PROCEDURE GD0Game5CreateInstance__sget_instance*(): Object; BEGIN GD0Game5CreateInstance__clinit(); RETURN GD0Game5CreateInstance__sv_instance END GD0Game5CreateInstance__sget_instance;
PROCEDURE GD0Game5CreateInstance__sset_instance*(v: Object): Object; BEGIN GD0Game5CreateInstance__clinit(); GD0Game5CreateInstance__sv_instance := v; RETURN v END GD0Game5CreateInstance__sset_instance;
PROCEDURE GD0Game5CreateInstance__clinit*();
BEGIN
    IF GD0Game5CreateInstance__sinit THEN RETURN END
    GD0Game5CreateInstance__sinit := TRUE
    Object__clinit()
    GD0Game5CreateInstance__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0Game5CreateInstance__clinit;
PROCEDURE GD0Game5CreateInstance__initFields*(this: GD0Game5CreateInstance);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD0GDObjectsFactory__s_getInstance_0__h()
END GD0Game5CreateInstance__initFields;
PROCEDURE GD0Game5CreateInstance__s_getInstance_0__p*(): Object;
BEGIN
    GD0Game5CreateInstance__clinit()
        IF (GD0Game5CreateInstance__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0Game5CreateInstance__sget_instance() := GD0Game5CreateInstance__new_0__h()
        END
        RETURN jcast_GD0Game5CreateInstance(GD0Game5CreateInstance__sget_instance())
    RETURN NIL
END GD0Game5CreateInstance__s_getInstance_0__p;
PROCEDURE GD0Game5CreateInstance__init_0__p*(this: GD0Game5CreateInstance);
BEGIN
    Object__init_0__h(this)
    GD0Game5CreateInstance__initFields(this)
END GD0Game5CreateInstance__init_0__p;
PROCEDURE GD0Game5CreateInstance__new_0__p*(): Object;
  VAR this: GD0Game5CreateInstance
BEGIN
    GD0Game5CreateInstance__clinit()
    NEW(this)
    GD0Game5CreateInstance__init_0__p(this)
    RETURN this
END GD0Game5CreateInstance__new_0__p;
(*jparams GD0Game5CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (this: GD0Game5CreateInstance) m_init_2__pOO_rV*(l_imageResources: Object; l_resources: Object);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_baseLayerScale: REAL
    l_abToGBUtil: Object
    l_allBinaryGameLayerManager: Object
    l_width: INT32
    l_height: INT32
    l_customScale: REAL
    l_tempX: REAL
    l_tempY: REAL
    l_ScoreNUMX: INT32
    l_ScoreNUMY: INT32
    l_ScoreNUM: Object
    l_index: INT32
    l_stringBuilder: Object
    l_ScoreNUMGDGameLayer: Object
    l_e: Object
    jres_N99922: JAny
    jexc_N99922: Object
    jtbrk_N99922: BOOLEAN
    jtcont_N99922: BOOLEAN
  PROCEDURE jtry_N99922();
  BEGIN
            l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := 1.0S0
            l_baseLayerScale := l_scale
            l_abToGBUtil := ABToGBUtil__s_getInstance_0__h()
            l_allBinaryGameLayerManager := jgetf_allBinaryGameLayerManager__cABToGBUtil(l_abToGBUtil)
            IF TRUE THEN
                l_width := 89
                l_height := 20
                l_customScale := 1.0S0
                l_tempX := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_tempY := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_ScoreNUMX := jr_d2i(l_tempX)
                l_ScoreNUMY := jr_d2i(l_tempY)
                IF (jgetf_objectArray__cBasicArrayList(jgetf_ScoreNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) = jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                    jm_ensureCapacity_1__hI__cBasicArrayList(jgetf_ScoreNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), 1)
                END
                l_ScoreNUM := jcast_ScoreNUM(jm_get_3__hIIT__cGDObjectFactory(jgetf_ScoreNUMGDObjectFactory__cGD0GDObjectsFactory(this.f_gdObjectsFactory), l_width, l_height, jgetf_SCORENUM_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)))
                jm_set_4__hTIII__cScoreNUM(l_ScoreNUM, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()), l_ScoreNUMX, l_ScoreNUMY, 202)
                jgetf_customScale__cScoreNUM(l_ScoreNUM) := l_customScale
                l_index := jm_size_0__h__cBasicArrayList(jgetf_ScoreNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                l_stringBuilder := StringMaker__new_0__h()
                l_ScoreNUMGDGameLayer := jm_create_6__hITOFFO__cGDGameLayerFactory(jgetf_ScoreNUMGDGameLayerFactory__cGD0SpecialAnimationGDResources(l_resources), 0, jm_toString_0__h__cStringMaker(jm_appendint_1__hI__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(l_stringBuilder, jgetf_SCORENUM_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)), jgetf_UNDERSCORE__cCommonSeps(CommonSeps__s_getInstance_0__h())), l_index)), l_ScoreNUM, l_scale, l_scale, GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
                jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_ScoreNUMGDGameLayer, l_allBinaryGameLayerManager)
                jm_add_1__hO__cBasicArrayList(jgetf_ScoreNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_ScoreNUMGDGameLayer)
                jm_add_1__hO__cBasicArrayList(jgetf_ScoreNUMGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_ScoreNUMGDGameLayer)
                jm_updateGDObject_1__hJ__cGDGameLayer(l_ScoreNUMGDGameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_ScoreNUMGDGameLayer)
            END
  END jtry_N99922;
BEGIN
        jtbrk_N99922 := FALSE; jtcont_N99922 := FALSE; jres_N99922 := NIL
        PCALL(jres_N99922, jtry_N99922)
        IF jres_N99922 # NIL THEN
            jexc_N99922 := jr_excObj(jres_N99922)
            IF jisa_Exception(jexc_N99922) THEN
                l_e := jexc_N99922
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N99922)
            END
        END
END m_init_2__pOO_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment6">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game6CreateInstance extends Object*)
TYPE
  GD0Game6CreateInstance* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
  END
VAR
  GD0Game6CreateInstance__sinit: BOOLEAN
  GD0Game6CreateInstance__sv_instance*: Object
PROCEDURE GD0Game6CreateInstance__sget_instance*(): Object; BEGIN GD0Game6CreateInstance__clinit(); RETURN GD0Game6CreateInstance__sv_instance END GD0Game6CreateInstance__sget_instance;
PROCEDURE GD0Game6CreateInstance__sset_instance*(v: Object): Object; BEGIN GD0Game6CreateInstance__clinit(); GD0Game6CreateInstance__sv_instance := v; RETURN v END GD0Game6CreateInstance__sset_instance;
PROCEDURE GD0Game6CreateInstance__clinit*();
BEGIN
    IF GD0Game6CreateInstance__sinit THEN RETURN END
    GD0Game6CreateInstance__sinit := TRUE
    Object__clinit()
    GD0Game6CreateInstance__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0Game6CreateInstance__clinit;
PROCEDURE GD0Game6CreateInstance__initFields*(this: GD0Game6CreateInstance);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD0GDObjectsFactory__s_getInstance_0__h()
END GD0Game6CreateInstance__initFields;
PROCEDURE GD0Game6CreateInstance__s_getInstance_0__p*(): Object;
BEGIN
    GD0Game6CreateInstance__clinit()
        IF (GD0Game6CreateInstance__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0Game6CreateInstance__sget_instance() := GD0Game6CreateInstance__new_0__h()
        END
        RETURN jcast_GD0Game6CreateInstance(GD0Game6CreateInstance__sget_instance())
    RETURN NIL
END GD0Game6CreateInstance__s_getInstance_0__p;
PROCEDURE GD0Game6CreateInstance__init_0__p*(this: GD0Game6CreateInstance);
BEGIN
    Object__init_0__h(this)
    GD0Game6CreateInstance__initFields(this)
END GD0Game6CreateInstance__init_0__p;
PROCEDURE GD0Game6CreateInstance__new_0__p*(): Object;
  VAR this: GD0Game6CreateInstance
BEGIN
    GD0Game6CreateInstance__clinit()
    NEW(this)
    GD0Game6CreateInstance__init_0__p(this)
    RETURN this
END GD0Game6CreateInstance__new_0__p;
(*jparams GD0Game6CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (this: GD0Game6CreateInstance) m_init_2__pOO_rV*(l_imageResources: Object; l_resources: Object);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_baseLayerScale: REAL
    l_abToGBUtil: Object
    l_allBinaryGameLayerManager: Object
    l_width: INT32
    l_height: INT32
    l_customScale: REAL
    l_tempX: REAL
    l_tempY: REAL
    l_ScoreTEXTX: INT32
    l_ScoreTEXTY: INT32
    l_ScoreTEXT: Object
    l_index: INT32
    l_stringBuilder: Object
    l_ScoreTEXTGDGameLayer: Object
    l_e: Object
    jres_N99922: JAny
    jexc_N99922: Object
    jtbrk_N99922: BOOLEAN
    jtcont_N99922: BOOLEAN
  PROCEDURE jtry_N99922();
  BEGIN
            l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := 1.0S0
            l_baseLayerScale := l_scale
            l_abToGBUtil := ABToGBUtil__s_getInstance_0__h()
            l_allBinaryGameLayerManager := jgetf_allBinaryGameLayerManager__cABToGBUtil(l_abToGBUtil)
            IF TRUE THEN
                l_width := jm_getWidth_0__h__cRectangle(jgetf_ScoreTEXTRectangle__cGD0SpecialAnimationImageResources(l_imageResources))
                l_height := jm_getHeight_0__h__cRectangle(jgetf_ScoreTEXTRectangle__cGD0SpecialAnimationImageResources(l_imageResources))
                l_customScale := 1.0S0
                l_tempX := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_tempY := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_ScoreTEXTX := jr_d2i(l_tempX)
                l_ScoreTEXTY := jr_d2i(l_tempY)
                IF (jgetf_objectArray__cBasicArrayList(jgetf_ScoreTEXTGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) = jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                    jm_ensureCapacity_1__hI__cBasicArrayList(jgetf_ScoreTEXTGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), 1)
                END
                l_ScoreTEXT := jcast_ScoreTEXT(jm_get_3__hIIT__cGDObjectFactory(jgetf_ScoreTEXTGDObjectFactory__cGD0GDObjectsFactory(this.f_gdObjectsFactory), l_width, l_height, jgetf_SCORETEXT_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)))
                jm_set_4__hTIII__cScoreTEXT(l_ScoreTEXT, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()), l_ScoreTEXTX, l_ScoreTEXTY, 202)
                jgetf_customScale__cScoreTEXT(l_ScoreTEXT) := l_customScale
                l_index := jm_size_0__h__cBasicArrayList(jgetf_ScoreTEXTGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                l_stringBuilder := StringMaker__new_0__h()
                l_ScoreTEXTGDGameLayer := jm_create_6__hITOFFO__cGDGameLayerFactory(jgetf_ScoreTEXTGDGameLayerFactory__cGD0SpecialAnimationGDResources(l_resources), 0, jm_toString_0__h__cStringMaker(jm_appendint_1__hI__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(l_stringBuilder, jgetf_SCORETEXT_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)), jgetf_UNDERSCORE__cCommonSeps(CommonSeps__s_getInstance_0__h())), l_index)), l_ScoreTEXT, l_scale, l_scale, GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
                jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_ScoreTEXTGDGameLayer, l_allBinaryGameLayerManager)
                jm_add_1__hO__cBasicArrayList(jgetf_ScoreTEXTGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_ScoreTEXTGDGameLayer)
                jm_add_1__hO__cBasicArrayList(jgetf_ScoreTEXTGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_ScoreTEXTGDGameLayer)
                jm_updateGDObject_1__hJ__cGDGameLayer(l_ScoreTEXTGDGameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_ScoreTEXTGDGameLayer)
            END
  END jtry_N99922;
BEGIN
        jtbrk_N99922 := FALSE; jtcont_N99922 := FALSE; jres_N99922 := NIL
        PCALL(jres_N99922, jtry_N99922)
        IF jres_N99922 # NIL THEN
            jexc_N99922 := jr_excObj(jres_N99922)
            IF jisa_Exception(jexc_N99922) THEN
                l_e := jexc_N99922
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N99922)
            END
        END
END m_init_2__pOO_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment7">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game7CreateInstance extends Object*)
TYPE
  GD0Game7CreateInstance* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
  END
VAR
  GD0Game7CreateInstance__sinit: BOOLEAN
  GD0Game7CreateInstance__sv_instance*: Object
PROCEDURE GD0Game7CreateInstance__sget_instance*(): Object; BEGIN GD0Game7CreateInstance__clinit(); RETURN GD0Game7CreateInstance__sv_instance END GD0Game7CreateInstance__sget_instance;
PROCEDURE GD0Game7CreateInstance__sset_instance*(v: Object): Object; BEGIN GD0Game7CreateInstance__clinit(); GD0Game7CreateInstance__sv_instance := v; RETURN v END GD0Game7CreateInstance__sset_instance;
PROCEDURE GD0Game7CreateInstance__clinit*();
BEGIN
    IF GD0Game7CreateInstance__sinit THEN RETURN END
    GD0Game7CreateInstance__sinit := TRUE
    Object__clinit()
    GD0Game7CreateInstance__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0Game7CreateInstance__clinit;
PROCEDURE GD0Game7CreateInstance__initFields*(this: GD0Game7CreateInstance);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD0GDObjectsFactory__s_getInstance_0__h()
END GD0Game7CreateInstance__initFields;
PROCEDURE GD0Game7CreateInstance__s_getInstance_0__p*(): Object;
BEGIN
    GD0Game7CreateInstance__clinit()
        IF (GD0Game7CreateInstance__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0Game7CreateInstance__sget_instance() := GD0Game7CreateInstance__new_0__h()
        END
        RETURN jcast_GD0Game7CreateInstance(GD0Game7CreateInstance__sget_instance())
    RETURN NIL
END GD0Game7CreateInstance__s_getInstance_0__p;
PROCEDURE GD0Game7CreateInstance__init_0__p*(this: GD0Game7CreateInstance);
BEGIN
    Object__init_0__h(this)
    GD0Game7CreateInstance__initFields(this)
END GD0Game7CreateInstance__init_0__p;
PROCEDURE GD0Game7CreateInstance__new_0__p*(): Object;
  VAR this: GD0Game7CreateInstance
BEGIN
    GD0Game7CreateInstance__clinit()
    NEW(this)
    GD0Game7CreateInstance__init_0__p(this)
    RETURN this
END GD0Game7CreateInstance__new_0__p;
(*jparams GD0Game7CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (this: GD0Game7CreateInstance) m_init_2__pOO_rV*(l_imageResources: Object; l_resources: Object);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_baseLayerScale: REAL
    l_abToGBUtil: Object
    l_allBinaryGameLayerManager: Object
    l_width: INT32
    l_height: INT32
    l_customScale: REAL
    l_tempX: REAL
    l_tempY: REAL
    l_BombTextNUMX: INT32
    l_BombTextNUMY: INT32
    l_BombTextNUM: Object
    l_index: INT32
    l_stringBuilder: Object
    l_BombTextNUMGDGameLayer: Object
    l_e: Object
    jres_N99922: JAny
    jexc_N99922: Object
    jtbrk_N99922: BOOLEAN
    jtcont_N99922: BOOLEAN
  PROCEDURE jtry_N99922();
  BEGIN
            l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := 1.0S0
            l_baseLayerScale := l_scale
            l_abToGBUtil := ABToGBUtil__s_getInstance_0__h()
            l_allBinaryGameLayerManager := jgetf_allBinaryGameLayerManager__cABToGBUtil(l_abToGBUtil)
            IF TRUE THEN
                l_width := jm_getWidth_0__h__cRectangle(jgetf_BombTextNUMRectangle__cGD0SpecialAnimationImageResources(l_imageResources))
                l_height := jm_getHeight_0__h__cRectangle(jgetf_BombTextNUMRectangle__cGD0SpecialAnimationImageResources(l_imageResources))
                l_customScale := 1.0S0
                l_tempX := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_tempY := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_BombTextNUMX := jr_d2i(l_tempX)
                l_BombTextNUMY := jr_d2i(l_tempY)
                IF (jgetf_objectArray__cBasicArrayList(jgetf_BombTextNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) = jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                    jm_ensureCapacity_1__hI__cBasicArrayList(jgetf_BombTextNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), 1)
                END
                l_BombTextNUM := jcast_BombTextNUM(jm_get_3__hIIT__cGDObjectFactory(jgetf_BombTextNUMGDObjectFactory__cGD0GDObjectsFactory(this.f_gdObjectsFactory), l_width, l_height, jgetf_BOMBTEXTNUM_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)))
                jm_set_4__hTIII__cBombTextNUM(l_BombTextNUM, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()), l_BombTextNUMX, l_BombTextNUMY, 202)
                jgetf_customScale__cBombTextNUM(l_BombTextNUM) := l_customScale
                l_index := jm_size_0__h__cBasicArrayList(jgetf_BombTextNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                l_stringBuilder := StringMaker__new_0__h()
                l_BombTextNUMGDGameLayer := jm_create_6__hITOFFO__cGDGameLayerFactory(jgetf_BombTextNUMGDGameLayerFactory__cGD0SpecialAnimationGDResources(l_resources), 0, jm_toString_0__h__cStringMaker(jm_appendint_1__hI__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(l_stringBuilder, jgetf_BOMBTEXTNUM_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)), jgetf_UNDERSCORE__cCommonSeps(CommonSeps__s_getInstance_0__h())), l_index)), l_BombTextNUM, l_scale, l_scale, GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
                jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_BombTextNUMGDGameLayer, l_allBinaryGameLayerManager)
                jm_add_1__hO__cBasicArrayList(jgetf_BombTextNUMGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_BombTextNUMGDGameLayer)
                jm_add_1__hO__cBasicArrayList(jgetf_BombTextNUMGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_BombTextNUMGDGameLayer)
                jm_updateGDObject_1__hJ__cGDGameLayer(l_BombTextNUMGDGameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_BombTextNUMGDGameLayer)
            END
  END jtry_N99922;
BEGIN
        jtbrk_N99922 := FALSE; jtcont_N99922 := FALSE; jres_N99922 := NIL
        PCALL(jres_N99922, jtry_N99922)
        IF jres_N99922 # NIL THEN
            jexc_N99922 := jr_excObj(jres_N99922)
            IF jisa_Exception(jexc_N99922) THEN
                l_e := jexc_N99922
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N99922)
            END
        END
END m_init_2__pOO_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment8">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD0Game8CreateInstance extends Object*)
TYPE
  GD0Game8CreateInstance* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
  END
VAR
  GD0Game8CreateInstance__sinit: BOOLEAN
  GD0Game8CreateInstance__sv_instance*: Object
PROCEDURE GD0Game8CreateInstance__sget_instance*(): Object; BEGIN GD0Game8CreateInstance__clinit(); RETURN GD0Game8CreateInstance__sv_instance END GD0Game8CreateInstance__sget_instance;
PROCEDURE GD0Game8CreateInstance__sset_instance*(v: Object): Object; BEGIN GD0Game8CreateInstance__clinit(); GD0Game8CreateInstance__sv_instance := v; RETURN v END GD0Game8CreateInstance__sset_instance;
PROCEDURE GD0Game8CreateInstance__clinit*();
BEGIN
    IF GD0Game8CreateInstance__sinit THEN RETURN END
    GD0Game8CreateInstance__sinit := TRUE
    Object__clinit()
    GD0Game8CreateInstance__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD0Game8CreateInstance__clinit;
PROCEDURE GD0Game8CreateInstance__initFields*(this: GD0Game8CreateInstance);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD0SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD0GDObjectsFactory__s_getInstance_0__h()
END GD0Game8CreateInstance__initFields;
PROCEDURE GD0Game8CreateInstance__s_getInstance_0__p*(): Object;
BEGIN
    GD0Game8CreateInstance__clinit()
        IF (GD0Game8CreateInstance__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD0Game8CreateInstance__sget_instance() := GD0Game8CreateInstance__new_0__h()
        END
        RETURN jcast_GD0Game8CreateInstance(GD0Game8CreateInstance__sget_instance())
    RETURN NIL
END GD0Game8CreateInstance__s_getInstance_0__p;
PROCEDURE GD0Game8CreateInstance__init_0__p*(this: GD0Game8CreateInstance);
BEGIN
    Object__init_0__h(this)
    GD0Game8CreateInstance__initFields(this)
END GD0Game8CreateInstance__init_0__p;
PROCEDURE GD0Game8CreateInstance__new_0__p*(): Object;
  VAR this: GD0Game8CreateInstance
BEGIN
    GD0Game8CreateInstance__clinit()
    NEW(this)
    GD0Game8CreateInstance__init_0__p(this)
    RETURN this
END GD0Game8CreateInstance__new_0__p;
(*jparams GD0Game8CreateInstance__m_init_2__pOO_rV GD0SpecialAnimationImageResources,GD0SpecialAnimationGDResources*)
PROCEDURE (this: GD0Game8CreateInstance) m_init_2__pOO_rV*(l_imageResources: Object; l_resources: Object);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_baseLayerScale: REAL
    l_abToGBUtil: Object
    l_allBinaryGameLayerManager: Object
    l_width: INT32
    l_height: INT32
    l_customScale: REAL
    l_tempX: REAL
    l_tempY: REAL
    l_BackgroundX: INT32
    l_BackgroundY: INT32
    l_Background: Object
    l_index: INT32
    l_stringBuilder: Object
    l_BackgroundGDGameLayer: Object
    l_e: Object
    jres_N99945: JAny
    jexc_N99945: Object
    jtbrk_N99945: BOOLEAN
    jtcont_N99945: BOOLEAN
  PROCEDURE jtry_N99945();
  BEGIN
            l_scale := jgetf_scale__cGD0LayoutUtil(GD0LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := 1.0S0
            l_baseLayerScale := l_scale
            l_abToGBUtil := ABToGBUtil__s_getInstance_0__h()
            l_allBinaryGameLayerManager := jgetf_allBinaryGameLayerManager__cABToGBUtil(l_abToGBUtil)
            IF TRUE THEN
                l_width := 1000
                l_height := 600
                l_customScale := 1.0S0
                l_tempX := (jr_d2f(jr_d(jr_d2f((-35)))) * l_baseLayerScale)
                l_tempY := (jr_d2f(jr_d(jr_d2f((-32)))) * l_baseLayerScale)
                l_BackgroundX := jr_d2i(l_tempX)
                l_BackgroundY := jr_d2i(l_tempY)
                IF (jgetf_objectArray__cBasicArrayList(jgetf_BackgroundGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals)) = jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                    jm_ensureCapacity_1__hI__cBasicArrayList(jgetf_BackgroundGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), 1)
                END
                l_Background := jcast_GD0GDObjectsFactory_Background(jm_get_3__hIIT__cGDObjectFactory(jgetf_BackgroundGDObjectFactory__cGD0GDObjectsFactory(this.f_gdObjectsFactory), l_width, l_height, jgetf_BACKGROUND_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)))
                jm_set_4__hTIII__cGD0GDObjectsFactory_Background(l_Background, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()), l_BackgroundX, l_BackgroundY, 0)
                jgetf_customScale__cGD0GDObjectsFactory_Background(l_Background) := l_customScale
                l_index := jm_size_0__h__cBasicArrayList(jgetf_BackgroundGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals))
                l_stringBuilder := StringMaker__new_0__h()
                l_BackgroundGDGameLayer := jm_create_6__hITOFFO__cGDGameLayerFactory(jgetf_BackgroundGDGameLayerFactory__cGD0SpecialAnimationGDResources(l_resources), 0, jm_toString_0__h__cStringMaker(jm_appendint_1__hI__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(l_stringBuilder, jgetf_BACKGROUND_OBJECT_NAME__cGD0SpecialAnimationGlobals(this.f_globals)), jgetf_UNDERSCORE__cCommonSeps(CommonSeps__s_getInstance_0__h())), l_index)), l_Background, l_scale, l_scale, GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
                jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_BackgroundGDGameLayer, l_allBinaryGameLayerManager)
                jm_add_1__hO__cBasicArrayList(jgetf_BackgroundGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_BackgroundGDGameLayer)
                jm_add_1__hO__cBasicArrayList(jgetf_BackgroundGDInstanceGDGameLayerList__cGD0SpecialAnimationGlobals(this.f_globals), l_BackgroundGDGameLayer)
                jm_updateGDObject_1__hJ__cGDGameLayer(l_BackgroundGDGameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_BackgroundGDGameLayer)
            END
  END jtry_N99945;
BEGIN
        jtbrk_N99945 := FALSE; jtcont_N99945 := FALSE; jres_N99945 := NIL
        PCALL(jres_N99945, jtry_N99945)
        IF jres_N99945 # NIL THEN
            jexc_N99945 := jr_excObj(jres_N99945)
            IF jisa_Exception(jexc_N99945) THEN
                l_e := jexc_N99945
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N99945)
            END
        END
END m_init_2__pOO_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment9">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1Game0CreateInstance extends Object*)
TYPE
  GD1Game0CreateInstance* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
  END
VAR
  GD1Game0CreateInstance__sinit: BOOLEAN
  GD1Game0CreateInstance__sv_instance*: Object
PROCEDURE GD1Game0CreateInstance__sget_instance*(): Object; BEGIN GD1Game0CreateInstance__clinit(); RETURN GD1Game0CreateInstance__sv_instance END GD1Game0CreateInstance__sget_instance;
PROCEDURE GD1Game0CreateInstance__sset_instance*(v: Object): Object; BEGIN GD1Game0CreateInstance__clinit(); GD1Game0CreateInstance__sv_instance := v; RETURN v END GD1Game0CreateInstance__sset_instance;
PROCEDURE GD1Game0CreateInstance__clinit*();
BEGIN
    IF GD1Game0CreateInstance__sinit THEN RETURN END
    GD1Game0CreateInstance__sinit := TRUE
    Object__clinit()
    GD1Game0CreateInstance__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1Game0CreateInstance__clinit;
PROCEDURE GD1Game0CreateInstance__initFields*(this: GD1Game0CreateInstance);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD1GDObjectsFactory__s_getInstance_0__h()
END GD1Game0CreateInstance__initFields;
PROCEDURE GD1Game0CreateInstance__s_getInstance_0__p*(): Object;
BEGIN
    GD1Game0CreateInstance__clinit()
        IF (GD1Game0CreateInstance__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1Game0CreateInstance__sget_instance() := GD1Game0CreateInstance__new_0__h()
        END
        RETURN jcast_GD1Game0CreateInstance(GD1Game0CreateInstance__sget_instance())
    RETURN NIL
END GD1Game0CreateInstance__s_getInstance_0__p;
PROCEDURE GD1Game0CreateInstance__init_0__p*(this: GD1Game0CreateInstance);
BEGIN
    Object__init_0__h(this)
    GD1Game0CreateInstance__initFields(this)
END GD1Game0CreateInstance__init_0__p;
PROCEDURE GD1Game0CreateInstance__new_0__p*(): Object;
  VAR this: GD1Game0CreateInstance
BEGIN
    GD1Game0CreateInstance__clinit()
    NEW(this)
    GD1Game0CreateInstance__init_0__p(this)
    RETURN this
END GD1Game0CreateInstance__new_0__p;
(*jparams GD1Game0CreateInstance__m_init_2__pOO_rV GD1SpecialAnimationImageResources,GD1SpecialAnimationGDResources*)
PROCEDURE (this: GD1Game0CreateInstance) m_init_2__pOO_rV*(l_imageResources: Object; l_resources: Object);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_baseLayerScale: REAL
    l_abToGBUtil: Object
    l_allBinaryGameLayerManager: Object
    l_width: INT32
    l_height: INT32
    l_customScale: REAL
    l_tempX: REAL
    l_tempY: REAL
    l_TitleX: INT32
    l_TitleY: INT32
    l_Title: Object
    l_index: INT32
    l_stringBuilder: Object
    l_TitleGDGameLayer: Object
    l_e: Object
    jres_N98313: JAny
    jexc_N98313: Object
    jtbrk_N98313: BOOLEAN
    jtcont_N98313: BOOLEAN
  PROCEDURE jtry_N98313();
  BEGIN
            l_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
            l_baseLayerScale := l_scale
            l_abToGBUtil := ABToGBUtil__s_getInstance_0__h()
            l_allBinaryGameLayerManager := jgetf_allBinaryGameLayerManager__cABToGBUtil(l_abToGBUtil)
            IF TRUE THEN
                l_width := 339
                l_height := 40
                l_customScale := 1.0S0
                l_tempX := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_tempY := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_TitleX := jr_d2i(l_tempX)
                l_TitleY := jr_d2i(l_tempY)
                IF (jgetf_objectArray__cBasicArrayList(jgetf_TitleGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals)) = jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                    jm_ensureCapacity_1__hI__cBasicArrayList(jgetf_TitleGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), 1)
                END
                l_Title := jcast_Title(jm_get_3__hIIT__cGDObjectFactory(jgetf_TitleGDObjectFactory__cGD1GDObjectsFactory(this.f_gdObjectsFactory), l_width, l_height, jgetf_TITLE_OBJECT_NAME__cGD1SpecialAnimationGlobals(this.f_globals)))
                jm_set_4__hTIII__cTitle(l_Title, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()), l_TitleX, l_TitleY, 201)
                jgetf_customScale__cTitle(l_Title) := l_customScale
                l_index := jm_size_0__h__cBasicArrayList(jgetf_TitleGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
                l_stringBuilder := StringMaker__new_0__h()
                l_TitleGDGameLayer := jm_create_6__hITOFFO__cGDGameLayerFactory(jgetf_TitleGDGameLayerFactory__cGD1SpecialAnimationGDResources(l_resources), 1, jm_toString_0__h__cStringMaker(jm_appendint_1__hI__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(l_stringBuilder, jgetf_TITLE_OBJECT_NAME__cGD1SpecialAnimationGlobals(this.f_globals)), jgetf_UNDERSCORE__cCommonSeps(CommonSeps__s_getInstance_0__h())), l_index)), l_Title, l_scale, l_scale, GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
                jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_TitleGDGameLayer, l_allBinaryGameLayerManager)
                jm_add_1__hO__cBasicArrayList(jgetf_TitleGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_TitleGDGameLayer)
                jm_add_1__hO__cBasicArrayList(jgetf_TitleGDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_TitleGDGameLayer)
                jm_updateGDObject_1__hJ__cGDGameLayer(l_TitleGDGameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_TitleGDGameLayer)
            END
  END jtry_N98313;
BEGIN
        jtbrk_N98313 := FALSE; jtcont_N98313 := FALSE; jres_N98313 := NIL
        PCALL(jres_N98313, jtry_N98313)
        IF jres_N98313 # NIL THEN
            jexc_N98313 := jr_excObj(jres_N98313)
            IF jisa_Exception(jexc_N98313) THEN
                l_e := jexc_N98313
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N98313)
            END
        END
END m_init_2__pOO_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment10">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1Game1CreateInstance extends Object*)
TYPE
  GD1Game1CreateInstance* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
  END
VAR
  GD1Game1CreateInstance__sinit: BOOLEAN
  GD1Game1CreateInstance__sv_instance*: Object
PROCEDURE GD1Game1CreateInstance__sget_instance*(): Object; BEGIN GD1Game1CreateInstance__clinit(); RETURN GD1Game1CreateInstance__sv_instance END GD1Game1CreateInstance__sget_instance;
PROCEDURE GD1Game1CreateInstance__sset_instance*(v: Object): Object; BEGIN GD1Game1CreateInstance__clinit(); GD1Game1CreateInstance__sv_instance := v; RETURN v END GD1Game1CreateInstance__sset_instance;
PROCEDURE GD1Game1CreateInstance__clinit*();
BEGIN
    IF GD1Game1CreateInstance__sinit THEN RETURN END
    GD1Game1CreateInstance__sinit := TRUE
    Object__clinit()
    GD1Game1CreateInstance__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1Game1CreateInstance__clinit;
PROCEDURE GD1Game1CreateInstance__initFields*(this: GD1Game1CreateInstance);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD1GDObjectsFactory__s_getInstance_0__h()
END GD1Game1CreateInstance__initFields;
PROCEDURE GD1Game1CreateInstance__s_getInstance_0__p*(): Object;
BEGIN
    GD1Game1CreateInstance__clinit()
        IF (GD1Game1CreateInstance__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1Game1CreateInstance__sget_instance() := GD1Game1CreateInstance__new_0__h()
        END
        RETURN jcast_GD1Game1CreateInstance(GD1Game1CreateInstance__sget_instance())
    RETURN NIL
END GD1Game1CreateInstance__s_getInstance_0__p;
PROCEDURE GD1Game1CreateInstance__init_0__p*(this: GD1Game1CreateInstance);
BEGIN
    Object__init_0__h(this)
    GD1Game1CreateInstance__initFields(this)
END GD1Game1CreateInstance__init_0__p;
PROCEDURE GD1Game1CreateInstance__new_0__p*(): Object;
  VAR this: GD1Game1CreateInstance
BEGIN
    GD1Game1CreateInstance__clinit()
    NEW(this)
    GD1Game1CreateInstance__init_0__p(this)
    RETURN this
END GD1Game1CreateInstance__new_0__p;
(*jparams GD1Game1CreateInstance__m_init_2__pOO_rV GD1SpecialAnimationImageResources,GD1SpecialAnimationGDResources*)
PROCEDURE (this: GD1Game1CreateInstance) m_init_2__pOO_rV*(l_imageResources: Object; l_resources: Object);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_baseLayerScale: REAL
    l_abToGBUtil: Object
    l_allBinaryGameLayerManager: Object
    l_width: INT32
    l_height: INT32
    l_customScale: REAL
    l_tempX: REAL
    l_tempY: REAL
    l_Instruction2X: INT32
    l_Instruction2Y: INT32
    l_Instruction2: Object
    l_index: INT32
    l_stringBuilder: Object
    l_Instruction2GDGameLayer: Object
    l_e: Object
    jres_N98313: JAny
    jexc_N98313: Object
    jtbrk_N98313: BOOLEAN
    jtcont_N98313: BOOLEAN
  PROCEDURE jtry_N98313();
  BEGIN
            l_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
            l_baseLayerScale := l_scale
            l_abToGBUtil := ABToGBUtil__s_getInstance_0__h()
            l_allBinaryGameLayerManager := jgetf_allBinaryGameLayerManager__cABToGBUtil(l_abToGBUtil)
            IF TRUE THEN
                l_width := jm_getWidth_0__h__cRectangle(jgetf_Instruction2Rectangle__cGD1SpecialAnimationImageResources(l_imageResources))
                l_height := jm_getHeight_0__h__cRectangle(jgetf_Instruction2Rectangle__cGD1SpecialAnimationImageResources(l_imageResources))
                l_customScale := 1.0S0
                l_tempX := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_tempY := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_Instruction2X := jr_d2i(l_tempX)
                l_Instruction2Y := jr_d2i(l_tempY)
                IF (jgetf_objectArray__cBasicArrayList(jgetf_Instruction2GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals)) = jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                    jm_ensureCapacity_1__hI__cBasicArrayList(jgetf_Instruction2GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), 1)
                END
                l_Instruction2 := jcast_Instruction2(jm_get_3__hIIT__cGDObjectFactory(jgetf_Instruction2GDObjectFactory__cGD1GDObjectsFactory(this.f_gdObjectsFactory), l_width, l_height, jgetf_INSTRUCTION2_OBJECT_NAME__cGD1SpecialAnimationGlobals(this.f_globals)))
                jm_set_4__hTIII__cInstruction2(l_Instruction2, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()), l_Instruction2X, l_Instruction2Y, 202)
                jgetf_customScale__cInstruction2(l_Instruction2) := l_customScale
                l_index := jm_size_0__h__cBasicArrayList(jgetf_Instruction2GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
                l_stringBuilder := StringMaker__new_0__h()
                l_Instruction2GDGameLayer := jm_create_6__hITOFFO__cGDGameLayerFactory(jgetf_Instruction2GDGameLayerFactory__cGD1SpecialAnimationGDResources(l_resources), 1, jm_toString_0__h__cStringMaker(jm_appendint_1__hI__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(l_stringBuilder, jgetf_INSTRUCTION2_OBJECT_NAME__cGD1SpecialAnimationGlobals(this.f_globals)), jgetf_UNDERSCORE__cCommonSeps(CommonSeps__s_getInstance_0__h())), l_index)), l_Instruction2, l_scale, l_scale, GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
                jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_Instruction2GDGameLayer, l_allBinaryGameLayerManager)
                jm_add_1__hO__cBasicArrayList(jgetf_Instruction2GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_Instruction2GDGameLayer)
                jm_add_1__hO__cBasicArrayList(jgetf_Instruction2GDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_Instruction2GDGameLayer)
                jm_updateGDObject_1__hJ__cGDGameLayer(l_Instruction2GDGameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_Instruction2GDGameLayer)
            END
  END jtry_N98313;
BEGIN
        jtbrk_N98313 := FALSE; jtcont_N98313 := FALSE; jres_N98313 := NIL
        PCALL(jres_N98313, jtry_N98313)
        IF jres_N98313 # NIL THEN
            jexc_N98313 := jr_excObj(jres_N98313)
            IF jisa_Exception(jexc_N98313) THEN
                l_e := jexc_N98313
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N98313)
            END
        END
END m_init_2__pOO_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment11">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1Game2CreateInstance extends Object*)
TYPE
  GD1Game2CreateInstance* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
  END
VAR
  GD1Game2CreateInstance__sinit: BOOLEAN
  GD1Game2CreateInstance__sv_instance*: Object
PROCEDURE GD1Game2CreateInstance__sget_instance*(): Object; BEGIN GD1Game2CreateInstance__clinit(); RETURN GD1Game2CreateInstance__sv_instance END GD1Game2CreateInstance__sget_instance;
PROCEDURE GD1Game2CreateInstance__sset_instance*(v: Object): Object; BEGIN GD1Game2CreateInstance__clinit(); GD1Game2CreateInstance__sv_instance := v; RETURN v END GD1Game2CreateInstance__sset_instance;
PROCEDURE GD1Game2CreateInstance__clinit*();
BEGIN
    IF GD1Game2CreateInstance__sinit THEN RETURN END
    GD1Game2CreateInstance__sinit := TRUE
    Object__clinit()
    GD1Game2CreateInstance__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1Game2CreateInstance__clinit;
PROCEDURE GD1Game2CreateInstance__initFields*(this: GD1Game2CreateInstance);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD1GDObjectsFactory__s_getInstance_0__h()
END GD1Game2CreateInstance__initFields;
PROCEDURE GD1Game2CreateInstance__s_getInstance_0__p*(): Object;
BEGIN
    GD1Game2CreateInstance__clinit()
        IF (GD1Game2CreateInstance__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1Game2CreateInstance__sget_instance() := GD1Game2CreateInstance__new_0__h()
        END
        RETURN jcast_GD1Game2CreateInstance(GD1Game2CreateInstance__sget_instance())
    RETURN NIL
END GD1Game2CreateInstance__s_getInstance_0__p;
PROCEDURE GD1Game2CreateInstance__init_0__p*(this: GD1Game2CreateInstance);
BEGIN
    Object__init_0__h(this)
    GD1Game2CreateInstance__initFields(this)
END GD1Game2CreateInstance__init_0__p;
PROCEDURE GD1Game2CreateInstance__new_0__p*(): Object;
  VAR this: GD1Game2CreateInstance
BEGIN
    GD1Game2CreateInstance__clinit()
    NEW(this)
    GD1Game2CreateInstance__init_0__p(this)
    RETURN this
END GD1Game2CreateInstance__new_0__p;
(*jparams GD1Game2CreateInstance__m_init_2__pOO_rV GD1SpecialAnimationImageResources,GD1SpecialAnimationGDResources*)
PROCEDURE (this: GD1Game2CreateInstance) m_init_2__pOO_rV*(l_imageResources: Object; l_resources: Object);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_baseLayerScale: REAL
    l_abToGBUtil: Object
    l_allBinaryGameLayerManager: Object
    l_width: INT32
    l_height: INT32
    l_customScale: REAL
    l_tempX: REAL
    l_tempY: REAL
    l_BackgroundX: INT32
    l_BackgroundY: INT32
    l_Background: Object
    l_index: INT32
    l_stringBuilder: Object
    l_BackgroundGDGameLayer: Object
    l_e: Object
    jres_N99271: JAny
    jexc_N99271: Object
    jtbrk_N99271: BOOLEAN
    jtcont_N99271: BOOLEAN
  PROCEDURE jtry_N99271();
  BEGIN
            l_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
            l_baseLayerScale := l_scale
            l_abToGBUtil := ABToGBUtil__s_getInstance_0__h()
            l_allBinaryGameLayerManager := jgetf_allBinaryGameLayerManager__cABToGBUtil(l_abToGBUtil)
            IF TRUE THEN
                l_width := 1077
                l_height := 557
                l_customScale := 1.0S0
                l_tempX := (jr_d2f(jr_d(jr_d2f((-15)))) * l_baseLayerScale)
                l_tempY := (jr_d2f(jr_d(jr_d2f((-14)))) * l_baseLayerScale)
                l_BackgroundX := jr_d2i(l_tempX)
                l_BackgroundY := jr_d2i(l_tempY)
                IF (jgetf_objectArray__cBasicArrayList(jgetf_BackgroundGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals)) = jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                    jm_ensureCapacity_1__hI__cBasicArrayList(jgetf_BackgroundGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), 1)
                END
                l_Background := jcast_GD1GDObjectsFactory_Background(jm_get_3__hIIT__cGDObjectFactory(jgetf_BackgroundGDObjectFactory__cGD1GDObjectsFactory(this.f_gdObjectsFactory), l_width, l_height, jgetf_BACKGROUND_OBJECT_NAME__cGD1SpecialAnimationGlobals(this.f_globals)))
                jm_set_4__hTIII__cGD1GDObjectsFactory_Background(l_Background, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()), l_BackgroundX, l_BackgroundY, 197)
                jgetf_customScale__cGD1GDObjectsFactory_Background(l_Background) := l_customScale
                l_index := jm_size_0__h__cBasicArrayList(jgetf_BackgroundGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
                l_stringBuilder := StringMaker__new_0__h()
                l_BackgroundGDGameLayer := jm_create_6__hITOFFO__cGDGameLayerFactory(jgetf_BackgroundGDGameLayerFactory__cGD1SpecialAnimationGDResources(l_resources), 1, jm_toString_0__h__cStringMaker(jm_appendint_1__hI__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(l_stringBuilder, jgetf_BACKGROUND_OBJECT_NAME__cGD1SpecialAnimationGlobals(this.f_globals)), jgetf_UNDERSCORE__cCommonSeps(CommonSeps__s_getInstance_0__h())), l_index)), l_Background, l_scale, l_scale, GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
                jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_BackgroundGDGameLayer, l_allBinaryGameLayerManager)
                jm_add_1__hO__cBasicArrayList(jgetf_BackgroundGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_BackgroundGDGameLayer)
                jm_add_1__hO__cBasicArrayList(jgetf_BackgroundGDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_BackgroundGDGameLayer)
                jm_updateGDObject_1__hJ__cGDGameLayer(l_BackgroundGDGameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_BackgroundGDGameLayer)
            END
  END jtry_N99271;
BEGIN
        jtbrk_N99271 := FALSE; jtcont_N99271 := FALSE; jres_N99271 := NIL
        PCALL(jres_N99271, jtry_N99271)
        IF jres_N99271 # NIL THEN
            jexc_N99271 := jr_excObj(jres_N99271)
            IF jisa_Exception(jexc_N99271) THEN
                l_e := jexc_N99271
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N99271)
            END
        END
END m_init_2__pOO_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment12">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1Game3CreateInstance extends Object*)
TYPE
  GD1Game3CreateInstance* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
  END
VAR
  GD1Game3CreateInstance__sinit: BOOLEAN
  GD1Game3CreateInstance__sv_instance*: Object
PROCEDURE GD1Game3CreateInstance__sget_instance*(): Object; BEGIN GD1Game3CreateInstance__clinit(); RETURN GD1Game3CreateInstance__sv_instance END GD1Game3CreateInstance__sget_instance;
PROCEDURE GD1Game3CreateInstance__sset_instance*(v: Object): Object; BEGIN GD1Game3CreateInstance__clinit(); GD1Game3CreateInstance__sv_instance := v; RETURN v END GD1Game3CreateInstance__sset_instance;
PROCEDURE GD1Game3CreateInstance__clinit*();
BEGIN
    IF GD1Game3CreateInstance__sinit THEN RETURN END
    GD1Game3CreateInstance__sinit := TRUE
    Object__clinit()
    GD1Game3CreateInstance__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1Game3CreateInstance__clinit;
PROCEDURE GD1Game3CreateInstance__initFields*(this: GD1Game3CreateInstance);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD1GDObjectsFactory__s_getInstance_0__h()
END GD1Game3CreateInstance__initFields;
PROCEDURE GD1Game3CreateInstance__s_getInstance_0__p*(): Object;
BEGIN
    GD1Game3CreateInstance__clinit()
        IF (GD1Game3CreateInstance__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1Game3CreateInstance__sget_instance() := GD1Game3CreateInstance__new_0__h()
        END
        RETURN jcast_GD1Game3CreateInstance(GD1Game3CreateInstance__sget_instance())
    RETURN NIL
END GD1Game3CreateInstance__s_getInstance_0__p;
PROCEDURE GD1Game3CreateInstance__init_0__p*(this: GD1Game3CreateInstance);
BEGIN
    Object__init_0__h(this)
    GD1Game3CreateInstance__initFields(this)
END GD1Game3CreateInstance__init_0__p;
PROCEDURE GD1Game3CreateInstance__new_0__p*(): Object;
  VAR this: GD1Game3CreateInstance
BEGIN
    GD1Game3CreateInstance__clinit()
    NEW(this)
    GD1Game3CreateInstance__init_0__p(this)
    RETURN this
END GD1Game3CreateInstance__new_0__p;
(*jparams GD1Game3CreateInstance__m_init_2__pOO_rV GD1SpecialAnimationImageResources,GD1SpecialAnimationGDResources*)
PROCEDURE (this: GD1Game3CreateInstance) m_init_2__pOO_rV*(l_imageResources: Object; l_resources: Object);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_baseLayerScale: REAL
    l_abToGBUtil: Object
    l_allBinaryGameLayerManager: Object
    l_width: INT32
    l_height: INT32
    l_customScale: REAL
    l_tempX: REAL
    l_tempY: REAL
    l_Instruction1X: INT32
    l_Instruction1Y: INT32
    l_Instruction1: Object
    l_index: INT32
    l_stringBuilder: Object
    l_Instruction1GDGameLayer: Object
    l_e: Object
    jres_N98313: JAny
    jexc_N98313: Object
    jtbrk_N98313: BOOLEAN
    jtcont_N98313: BOOLEAN
  PROCEDURE jtry_N98313();
  BEGIN
            l_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
            l_baseLayerScale := l_scale
            l_abToGBUtil := ABToGBUtil__s_getInstance_0__h()
            l_allBinaryGameLayerManager := jgetf_allBinaryGameLayerManager__cABToGBUtil(l_abToGBUtil)
            IF TRUE THEN
                l_width := jm_getWidth_0__h__cRectangle(jgetf_Instruction1Rectangle__cGD1SpecialAnimationImageResources(l_imageResources))
                l_height := jm_getHeight_0__h__cRectangle(jgetf_Instruction1Rectangle__cGD1SpecialAnimationImageResources(l_imageResources))
                l_customScale := 1.0S0
                l_tempX := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_tempY := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_Instruction1X := jr_d2i(l_tempX)
                l_Instruction1Y := jr_d2i(l_tempY)
                IF (jgetf_objectArray__cBasicArrayList(jgetf_Instruction1GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals)) = jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                    jm_ensureCapacity_1__hI__cBasicArrayList(jgetf_Instruction1GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), 1)
                END
                l_Instruction1 := jcast_Instruction1(jm_get_3__hIIT__cGDObjectFactory(jgetf_Instruction1GDObjectFactory__cGD1GDObjectsFactory(this.f_gdObjectsFactory), l_width, l_height, jgetf_INSTRUCTION1_OBJECT_NAME__cGD1SpecialAnimationGlobals(this.f_globals)))
                jm_set_4__hTIII__cInstruction1(l_Instruction1, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()), l_Instruction1X, l_Instruction1Y, 204)
                jgetf_customScale__cInstruction1(l_Instruction1) := l_customScale
                l_index := jm_size_0__h__cBasicArrayList(jgetf_Instruction1GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
                l_stringBuilder := StringMaker__new_0__h()
                l_Instruction1GDGameLayer := jm_create_6__hITOFFO__cGDGameLayerFactory(jgetf_Instruction1GDGameLayerFactory__cGD1SpecialAnimationGDResources(l_resources), 1, jm_toString_0__h__cStringMaker(jm_appendint_1__hI__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(l_stringBuilder, jgetf_INSTRUCTION1_OBJECT_NAME__cGD1SpecialAnimationGlobals(this.f_globals)), jgetf_UNDERSCORE__cCommonSeps(CommonSeps__s_getInstance_0__h())), l_index)), l_Instruction1, l_scale, l_scale, GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
                jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_Instruction1GDGameLayer, l_allBinaryGameLayerManager)
                jm_add_1__hO__cBasicArrayList(jgetf_Instruction1GDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_Instruction1GDGameLayer)
                jm_add_1__hO__cBasicArrayList(jgetf_Instruction1GDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_Instruction1GDGameLayer)
                jm_updateGDObject_1__hJ__cGDGameLayer(l_Instruction1GDGameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_Instruction1GDGameLayer)
            END
  END jtry_N98313;
BEGIN
        jtbrk_N98313 := FALSE; jtcont_N98313 := FALSE; jres_N98313 := NIL
        PCALL(jres_N98313, jtry_N98313)
        IF jres_N98313 # NIL THEN
            jexc_N98313 := jr_excObj(jres_N98313)
            IF jisa_Exception(jexc_N98313) THEN
                l_e := jexc_N98313
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N98313)
            END
        END
END m_init_2__pOO_rV;

</xsl:text>
</xsl:template>

<xsl:template name="fragment13">
<xsl:text>(* Generated Code Do Not Modify *)
(*jpackage org.allbinary.game.canvas*)

(*jclass GD1Game4CreateInstance extends Object*)
TYPE
  GD1Game4CreateInstance* = POINTER TO RECORD (Object)
    f_logUtil*: Object
    f_commonStrings*: Object
    f_stringUtil*: Object
    f_nullUtil*: Object
    f_arrayUtil*: Object
    f_gdUtil*: Object
    f_gameGlobals*: Object
    f_globals*: Object
    f_gdObjectsFactory*: Object
  END
VAR
  GD1Game4CreateInstance__sinit: BOOLEAN
  GD1Game4CreateInstance__sv_instance*: Object
PROCEDURE GD1Game4CreateInstance__sget_instance*(): Object; BEGIN GD1Game4CreateInstance__clinit(); RETURN GD1Game4CreateInstance__sv_instance END GD1Game4CreateInstance__sget_instance;
PROCEDURE GD1Game4CreateInstance__sset_instance*(v: Object): Object; BEGIN GD1Game4CreateInstance__clinit(); GD1Game4CreateInstance__sv_instance := v; RETURN v END GD1Game4CreateInstance__sset_instance;
PROCEDURE GD1Game4CreateInstance__clinit*();
BEGIN
    IF GD1Game4CreateInstance__sinit THEN RETURN END
    GD1Game4CreateInstance__sinit := TRUE
    Object__clinit()
    GD1Game4CreateInstance__sv_instance := jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())
END GD1Game4CreateInstance__clinit;
PROCEDURE GD1Game4CreateInstance__initFields*(this: GD1Game4CreateInstance);
BEGIN
    this.f_logUtil := LogUtil__s_getInstance_0__h()
    this.f_commonStrings := CommonStrings__s_getInstance_0__h()
    this.f_stringUtil := StringUtil__s_getInstance_0__h()
    this.f_nullUtil := NullUtil__s_getInstance_0__h()
    this.f_arrayUtil := ArrayUtil__s_getInstance_0__h()
    this.f_gdUtil := GDUtil__s_getInstance_0__h()
    this.f_gameGlobals := GDGameGlobals__s_getInstance_0__h()
    this.f_globals := GD1SpecialAnimationGlobals__s_getInstance_0__h()
    this.f_gdObjectsFactory := GD1GDObjectsFactory__s_getInstance_0__h()
END GD1Game4CreateInstance__initFields;
PROCEDURE GD1Game4CreateInstance__s_getInstance_0__p*(): Object;
BEGIN
    GD1Game4CreateInstance__clinit()
        IF (GD1Game4CreateInstance__sget_instance() = jgetf_NULL_OBJECT__cNullUtil(NullUtil__s_getInstance_0__h())) THEN
            GD1Game4CreateInstance__sget_instance() := GD1Game4CreateInstance__new_0__h()
        END
        RETURN jcast_GD1Game4CreateInstance(GD1Game4CreateInstance__sget_instance())
    RETURN NIL
END GD1Game4CreateInstance__s_getInstance_0__p;
PROCEDURE GD1Game4CreateInstance__init_0__p*(this: GD1Game4CreateInstance);
BEGIN
    Object__init_0__h(this)
    GD1Game4CreateInstance__initFields(this)
END GD1Game4CreateInstance__init_0__p;
PROCEDURE GD1Game4CreateInstance__new_0__p*(): Object;
  VAR this: GD1Game4CreateInstance
BEGIN
    GD1Game4CreateInstance__clinit()
    NEW(this)
    GD1Game4CreateInstance__init_0__p(this)
    RETURN this
END GD1Game4CreateInstance__new_0__p;
(*jparams GD1Game4CreateInstance__m_init_2__pOO_rV GD1SpecialAnimationImageResources,GD1SpecialAnimationGDResources*)
PROCEDURE (this: GD1Game4CreateInstance) m_init_2__pOO_rV*(l_imageResources: Object; l_resources: Object);
  VAR
    l_scale: REAL
    l_scaleLayout: INT32
    l_scaleTouchButtons: REAL
    l_baseLayerScale: REAL
    l_abToGBUtil: Object
    l_allBinaryGameLayerManager: Object
    l_width: INT32
    l_height: INT32
    l_customScale: REAL
    l_tempX: REAL
    l_tempY: REAL
    l_Instruction1bX: INT32
    l_Instruction1bY: INT32
    l_Instruction1b: Object
    l_index: INT32
    l_stringBuilder: Object
    l_Instruction1bGDGameLayer: Object
    l_e: Object
    jres_N98313: JAny
    jexc_N98313: Object
    jtbrk_N98313: BOOLEAN
    jtcont_N98313: BOOLEAN
  PROCEDURE jtry_N98313();
  BEGIN
            l_scale := jgetf_scale__cGD1LayoutUtil(GD1LayoutUtil__s_getInstance_0__h())
            l_scaleLayout := 1
            l_scaleTouchButtons := jm_getGameScale_3__hFFF__cGDConfig(GDConfig__s_getInstance_0__h(), 1.0S0, 1.0S0, 1.0S0)
            l_baseLayerScale := l_scale
            l_abToGBUtil := ABToGBUtil__s_getInstance_0__h()
            l_allBinaryGameLayerManager := jgetf_allBinaryGameLayerManager__cABToGBUtil(l_abToGBUtil)
            IF TRUE THEN
                l_width := jm_getWidth_0__h__cRectangle(jgetf_Instruction1bRectangle__cGD1SpecialAnimationImageResources(l_imageResources))
                l_height := jm_getHeight_0__h__cRectangle(jgetf_Instruction1bRectangle__cGD1SpecialAnimationImageResources(l_imageResources))
                l_customScale := 1.0S0
                l_tempX := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/x, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_tempY := (jr_d2f(jr_d(</xsl:text><xsl:value-of select="format-number($item/y, '0.0########')"/><xsl:text>S0)) * l_baseLayerScale)
                l_Instruction1bX := jr_d2i(l_tempX)
                l_Instruction1bY := jr_d2i(l_tempY)
                IF (jgetf_objectArray__cBasicArrayList(jgetf_Instruction1bGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals)) = jgetf_NULL_OBJECT_ARRAY__cNullUtil(this.f_nullUtil)) THEN
                    jm_ensureCapacity_1__hI__cBasicArrayList(jgetf_Instruction1bGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), 1)
                END
                l_Instruction1b := jcast_Instruction1b(jm_get_3__hIIT__cGDObjectFactory(jgetf_Instruction1bGDObjectFactory__cGD1GDObjectsFactory(this.f_gdObjectsFactory), l_width, l_height, jgetf_INSTRUCTION1B_OBJECT_NAME__cGD1SpecialAnimationGlobals(this.f_globals)))
                jm_set_4__hTIII__cInstruction1b(l_Instruction1b, jgetf_EMPTY_STRING__cStringUtil(StringUtil__s_getInstance_0__h()), l_Instruction1bX, l_Instruction1bY, 205)
                jgetf_customScale__cInstruction1b(l_Instruction1b) := l_customScale
                l_index := jm_size_0__h__cBasicArrayList(jgetf_Instruction1bGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals))
                l_stringBuilder := StringMaker__new_0__h()
                l_Instruction1bGDGameLayer := jm_create_6__hITOFFO__cGDGameLayerFactory(jgetf_Instruction1bGDGameLayerFactory__cGD1SpecialAnimationGDResources(l_resources), 1, jm_toString_0__h__cStringMaker(jm_appendint_1__hI__cStringMaker(jm_append_1__hT__cStringMaker(jm_append_1__hT__cStringMaker(l_stringBuilder, jgetf_INSTRUCTION1B_OBJECT_NAME__cGD1SpecialAnimationGlobals(this.f_globals)), jgetf_UNDERSCORE__cCommonSeps(CommonSeps__s_getInstance_0__h())), l_index)), l_Instruction1b, l_scale, l_scale, GDConditionWithGroupActions__sget_NULL_GD_CONDITION_WITH_GROUP_ACTIONS())
                jm_setAllBinaryGameLayerManager_1__hO__cGDGameLayer(l_Instruction1bGDGameLayer, l_allBinaryGameLayerManager)
                jm_add_1__hO__cBasicArrayList(jgetf_Instruction1bGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_Instruction1bGDGameLayer)
                jm_add_1__hO__cBasicArrayList(jgetf_Instruction1bGDInstanceGDGameLayerList__cGD1SpecialAnimationGlobals(this.f_globals), l_Instruction1bGDGameLayer)
                jm_updateGDObject_1__hJ__cGDGameLayer(l_Instruction1bGDGameLayer, jgetf_timeDelta__cGameTickTimeDelayHelper(jgetf_globalsGameTickTimeDelayHelper__cGDUtil(this.f_gdUtil)))
                jm_insert_1__hO__cAllBinaryGameLayerManager(l_allBinaryGameLayerManager, l_Instruction1bGDGameLayer)
            END
  END jtry_N98313;
BEGIN
        jtbrk_N98313 := FALSE; jtcont_N98313 := FALSE; jres_N98313 := NIL
        PCALL(jres_N98313, jtry_N98313)
        IF jres_N98313 # NIL THEN
            jexc_N98313 := jr_excObj(jres_N98313)
            IF jisa_Exception(jexc_N98313) THEN
                l_e := jexc_N98313
            jm_put_4__hTOTU__cLogUtil(this.f_logUtil, jgetf_EXCEPTION__cCommonStrings(this.f_commonStrings), this, jgetf_CONSTRUCTOR__cCommonStrings(this.f_commonStrings), l_e)
            ELSE
                RAISE(jres_N98313)
            END
        END
END m_init_2__pOO_rV;

</xsl:text>
</xsl:template>
</xsl:stylesheet>
